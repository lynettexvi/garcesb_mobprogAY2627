import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../screens/detail_screen.dart';
import 'custom_text.dart';

class PostCard extends StatelessWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final int numOfComments;
  final int numOfShares;
  final bool hasImage;
  final String? postImage;
  final String? profileImage;

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.numOfComments = 0,
    this.numOfShares = 0,
    this.hasImage = false,
    this.postImage,
    this.profileImage,
  });

  Widget _buildProfileImage() {
    if (profileImage == null || profileImage!.trim().isEmpty) {
      return CircleAvatar(
        radius: ScreenUtil().setSp(18),
        backgroundColor: Colors.grey[300],
        child: Icon(Icons.person, color: Colors.grey[700]),
      );
    }
    if (profileImage!.startsWith('http')) {
      return CircleAvatar(
        radius: ScreenUtil().setSp(18),
        backgroundColor: Colors.grey[300],
        backgroundImage: NetworkImage(profileImage!),
        onBackgroundImageError: (_, _) {},
      );
    }
    return CircleAvatar(
      radius: ScreenUtil().setSp(18),
      backgroundColor: Colors.grey[300],
      backgroundImage: AssetImage(profileImage!),
      onBackgroundImageError: (_, _) {},
    );
  }

  Widget _buildPostImage() {
    if (!hasImage || postImage == null || postImage!.trim().isEmpty) {
      return const SizedBox.shrink();
    }
    final image = postImage!.startsWith('http')
        ? Image.network(
            postImage!,
            width: double.infinity,
            height: ScreenUtil().setHeight(200),
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => _imageFallback(),
          )
        : Image.asset(
            postImage!,
            width: double.infinity,
            height: ScreenUtil().setHeight(200),
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => _imageFallback(),
          );
    return ClipRRect(
      borderRadius: BorderRadius.circular(ScreenUtil().setSp(8)),
      child: image,
    );
  }

  Widget _imageFallback() {
    return Container(
      width: double.infinity,
      height: ScreenUtil().setHeight(200),
      color: Colors.grey[200],
      alignment: Alignment.center,
      child: const Icon(Icons.image_not_supported_outlined, size: 40),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(ScreenUtil().setSp(10)),
      child: InkWell(
        borderRadius: BorderRadius.circular(ScreenUtil().setSp(4)),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute<void>(
              builder: (context) => DetailScreen(
                userName: userName,
                postContent: postContent,
                date: date,
                numOfLikes: numOfLikes,
                numOfComments: numOfComments,
                numOfShares: numOfShares,
                hasImage: hasImage,
                postImage: postImage,
                profileImage: profileImage,
              ),
            ),
          );
        },
        child: Padding(
          padding: EdgeInsets.all(ScreenUtil().setSp(10)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  _buildProfileImage(),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomFont(
                          text: userName,
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        Row(
                          children: [
                            CustomFont(
                              text: date,
                              fontSize: ScreenUtil().setSp(12),
                              color: Colors.grey,
                            ),
                            SizedBox(width: ScreenUtil().setWidth(3)),
                            Icon(
                              Icons.public,
                              color: Colors.grey,
                              size: ScreenUtil().setSp(15),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.more_horiz),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(8)),
              CustomFont(
                text: postContent,
                fontSize: ScreenUtil().setSp(12),
                color: Colors.black,
              ),
              SizedBox(height: ScreenUtil().setHeight(8)),
              _buildPostImage(),
              SizedBox(height: ScreenUtil().setHeight(10)),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.thumb_up,
                        size: ScreenUtil().setSp(14),
                        color: FB_PRIMARY,
                      ),
                      SizedBox(width: ScreenUtil().setWidth(4)),
                      CustomFont(
                        text: numOfLikes.toString(),
                        fontSize: ScreenUtil().setSp(12),
                        color: Colors.grey[700]!,
                      ),
                    ],
                  ),
                  CustomFont(
                    text: '$numOfComments Comments  $numOfShares Shares',
                    fontSize: ScreenUtil().setSp(12),
                    color: Colors.grey[700]!,
                  ),
                ],
              ),
              const Divider(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildActionButton(
                    Icons.thumb_up_alt_outlined,
                    'Like',
                    () {},
                  ),
                  _buildActionButton(Icons.comment_outlined, 'Comment', () {}),
                  _buildActionButton(Icons.redo_outlined, 'Share', () {}),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionButton(IconData icon, String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: ScreenUtil().setHeight(6),
          horizontal: ScreenUtil().setWidth(10),
        ),
        child: Row(
          children: [
            Icon(icon, size: ScreenUtil().setSp(18), color: FB_DARK_PRIMARY),
            SizedBox(width: ScreenUtil().setWidth(6)),
            CustomFont(
              text: label,
              fontSize: ScreenUtil().setSp(12),
              color: FB_DARK_PRIMARY,
              fontWeight: FontWeight.w600,
            ),
          ],
        ),
      ),
    );
  }
}
