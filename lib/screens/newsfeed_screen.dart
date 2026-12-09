import 'package:flutter/material.dart';

import '../widgets/post_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        PostCard(
          userName: 'Bianca Lynette Garces',
          postContent: 'hello world nyahaha',
          numOfLikes: 100,
          numOfComments: 12,
          numOfShares: 2,
          date: 'November 21',
          profileImage: 'assets/images/4-up on 1-15-26 at 7.44 PM #9 (compiled).jpg',
        ),
        PostCard(
          userName: 'lynette',
          postContent: 'cotie baby',
          numOfLikes: 200,
          numOfComments: 42,
          numOfShares: 5,
          hasImage: true,
          postImage: 'assets/images/DSC00006.jpeg',
          profileImage: 'assets/images/images.png',
          date: 'November 22',
        ),
        PostCard(
          userName: 'Ariana Grande',
          postContent: 'i luv u.',
          numOfLikes: 86,
          numOfComments: 8,
          numOfShares: 3,
          date: 'November 23',
          profileImage: 'assets/images/avatar.png',
        ),
        PostCard(
          userName: 'Lynette',
          postContent:
              '123 play multo',
          numOfLikes: 324,
          numOfComments: 28,
          numOfShares: 14,
          hasImage: true,
          postImage: 'assets/images/931660539_1028885490282747_7136897755419060070_n.png.jpeg',
          profileImage: 'assets/images/avatar.png',
          date: 'November 24',
        ),
        PostCard(
          userName: 'Ronñeil Sularte',
          postContent: 'bantot',
          numOfLikes: 71,
          numOfComments: 6,
          numOfShares: 1,
          date: 'November 24',
          profileImage: 'assets/images/images.png'
        ),
        PostCard(
          userName: 'Justin Calulang',
          postContent: '3-peat champs ! lets go bulldogss',
          numOfLikes: 158,
          numOfComments: 19,
          numOfShares: 7,
          date: 'November 25',
          profileImage: 'assets/images/913533153_1184764093975005_3501535778853319529_n.jpg',
        ),
        PostCard(
          userName: 'Mark Justin Elizarde',
          postContent: 'it might be you',
          numOfLikes: 245,
          numOfComments: 31,
          numOfShares: 9,
          hasImage: true,
          postImage: 'assets/images/IMG_0005.JPG',
          profileImage: 'assets/images/Unknown.jpeg',
          date: 'November 25',
        ),
        PostCard(
          userName: 'Jonathan Cruz',
          postContent:
              'Project presentation complete. Thank you to the whole team!',
          numOfLikes: 412,
          numOfComments: 44,
          numOfShares: 18,
          date: 'November 26',
          profileImage: 'assets/images/282139177_3091099317886183_1430549544047735906_n.jpg',
        ),
        PostCard(
          userName: 'Bia',
          postContent: 'i luv lillies',
          numOfLikes: 97,
          numOfComments: 11,
          numOfShares: 4,
          hasImage: true,
          postImage: 'assets/images/632234287_122234109092331861_4150822439032322997_n.jpg',
          profileImage: 'assets/images/avatar.png',
          date: 'November 27',
        ),
        PostCard(
          userName: 'Bianca Lynette Garces',
          postContent:
              'Grateful for the people who make ordinary days special.',
          numOfLikes: 286,
          numOfComments: 35,
          numOfShares: 12,
          date: 'November 28',
          profileImage: 'assets/images/avatar.png',
        ),
      ],
    );
  }
}
