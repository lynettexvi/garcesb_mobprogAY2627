import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../constants.dart';
import '../models/profile_model.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text.dart';
import '../widgets/post_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  static const _photos = <String>[
    'assets/images/DSC00006.jpeg',
    'assets/images/6c93e601-9929-4afc-bb75-15562fd417e9.jpeg',
    'assets/images/IMG_0005.JPG',
    'assets/images/632234287_122234109092331861_4150822439032322997_n.jpg',
    'assets/images/608857043_1633360754318737_5978868880730156711_n.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          SliverToBoxAdapter(
            child: Column(
              children: [
                _buildCoverAndAvatar(context),
                _buildProfileActions(context),
                const Divider(height: 1),
              ],
            ),
          ),
          const SliverPersistentHeader(
            pinned: true,
            delegate: _ProfileTabBarDelegate(),
          ),
        ],
        body: const TabBarView(
          children: [_PostsTab(), _AboutTab(), _PhotosTab()],
        ),
      ),
    );
  }

  Widget _buildCoverAndAvatar(BuildContext context) {
    return Consumer<ProfileModel>(
      builder: (context, profile, _) {
        return Column(
          children: [
            Container(
              height: 150,
              width: double.infinity,
              color: Colors.grey[300],
              child: Image.asset(
                'assets/images/632234287_122234109092331861_4150822439032322997_n.jpg',
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => const ColoredBox(
                  color: Color(0xFFCCD6E0),
                  child: Icon(Icons.landscape, size: 50),
                ),
              ),
            ),
            Transform.translate(
              offset: const Offset(0, -40),
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 48,
                    backgroundColor: Colors.white,
                    child: CircleAvatar(
                      radius: 44,
                      backgroundImage: AssetImage('assets/images/4-up on 1-15-26 at 7.44 PM #9 (compiled).jpg'),
                    ),
                  ),
                  const SizedBox(height: 8),
                  CustomFont(
                    text: profile.profileName,
                    fontSize: ScreenUtil().setSp(20),
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomFont(
                        text: '${profile.followers} followers',
                        fontSize: ScreenUtil().setSp(13),
                        color: Colors.grey[700]!,
                      ),
                      const SizedBox(width: 16),
                      CustomFont(
                        text: '${profile.following} following',
                        fontSize: ScreenUtil().setSp(13),
                        color: Colors.grey[700]!,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildProfileActions(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        ScreenUtil().setWidth(12),
        0,
        ScreenUtil().setWidth(12),
        ScreenUtil().setHeight(10),
      ),
      child: Row(
        children: [
          CustomButton(
            label: 'Follow',
            icon: Icons.person_add,
            onPressed: () {},
          ),
          SizedBox(width: ScreenUtil().setWidth(8)),
          CustomButton(
            label: 'Message',
            icon: Icons.message_outlined,
            onPressed: () {},
            outlined: true,
          ),
        ],
      ),
    );
  }
}

class _ProfileTabBarDelegate extends SliverPersistentHeaderDelegate {
  const _ProfileTabBarDelegate();

  @override
  double get minExtent => 48;

  @override
  double get maxExtent => 48;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(
      color: Colors.white,
      child: const TabBar(
        labelColor: FB_PRIMARY,
        unselectedLabelColor: Colors.grey,
        indicatorColor: FB_PRIMARY,
        tabs: [
          Tab(text: 'Posts'),
          Tab(text: 'About'),
          Tab(text: 'Photos'),
        ],
      ),
    );
  }

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) {
    return false;
  }
}

class _PostsTab extends StatelessWidget {
  const _PostsTab();

  @override
  Widget build(BuildContext context) {
    return Consumer<ProfileModel>(
      builder: (context, profile, _) {
        return ListView(
          padding: const EdgeInsets.only(top: 4),
          children: [
            PostCard(
              userName: profile.profileName,
              postContent: 'A new chapter !',
              date: 'Semptember 16',
              numOfLikes: 286,
              numOfComments: 35,
              numOfShares: 12,
              hasImage: true,
              postImage: 'assets/images/608857043_1633360754318737_5978868880730156711_n.jpg',
              profileImage: 'assets/images/4-up on 1-15-26 at 7.44 PM #9 (compiled).jpg',
            ),
            PostCard(
              userName: profile.profileName,
              postContent: 'Coffee, coding, and creating.',
              date: 'November 28',
              numOfLikes: 144,
              numOfComments: 18,
              numOfShares: 6,
              profileImage: 'assets/images/4-up on 1-15-26 at 7.44 PM #9 (compiled).jpg',
            ),
          ],
        );
      },
    );
  }
}

class _AboutTab extends StatelessWidget {
  const _AboutTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: const [
        ListTile(
          leading: Icon(Icons.school),
          title: Text('National University'),
          subtitle: Text('Bachelor of Science in Information Technology'),
        ),
        ListTile(
          leading: Icon(Icons.location_on),
          title: Text('Lives in Manila, Philippines'),
        ),
        ListTile(
          leading: Icon(Icons.favorite),
          title: Text('Interested in photography, travel, and technology'),
        ),
        ListTile(
          leading: Icon(Icons.code),
          title: Text('Mobile development and UI/UX design'),
        ),
      ],
    );
  }
}

class _PhotosTab extends StatelessWidget {
  const _PhotosTab();

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(8),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 6,
        mainAxisSpacing: 6,
      ),
      itemCount: ProfileScreen._photos.length,
      itemBuilder: (context, index) {
        final photo = ProfileScreen._photos[index];
        return ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: Image.asset(
            photo,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => Container(
              color: Colors.grey[200],
              alignment: Alignment.center,
              child: const Icon(Icons.image_not_supported),
            ),
          ),
        );
      },
    );
  }
}
