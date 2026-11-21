import 'package:flutter/material.dart';

import '../widgets/newsfeed_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        NewsFeedCard(
          userName: 'Bianca Lynette Garces',
          postContent: 'Hey!',
          numOfLikes: 100,
          numOfComments: 12,
          numOfShares: 2,
          date: 'November 21',
          profileImage: 'assets/images/avatar.png',
        ),
        NewsFeedCard(
          userName: 'lynette',
          postContent: 'wow wow wow',
          numOfLikes: 200,
          numOfComments: 42,
          numOfShares: 5,
          hasImage: true,
          postImage: 'assets/images/sample_post.jpg',
          profileImage: 'assets/images/avatar.png',
          date: 'November 22',
        ),
        NewsFeedCard(
          userName: 'Bianca Lynette Garces',
          postContent: 'A quiet morning and a fresh cup of coffee.',
          numOfLikes: 86,
          numOfComments: 8,
          numOfShares: 3,
          date: 'November 23',
          profileImage: 'assets/images/avatar.png',
        ),
        NewsFeedCard(
          userName: 'Mia Santos',
          postContent:
              'Finally reached the top! The view was worth every step.',
          numOfLikes: 324,
          numOfComments: 28,
          numOfShares: 14,
          hasImage: true,
          postImage: 'assets/images/DSC00006.jpeg',
          profileImage: 'assets/images/avatar.png',
          date: 'November 24',
        ),
        NewsFeedCard(
          userName: 'Carlo Mendoza',
          postContent: 'Small wins today deserve a big celebration.',
          numOfLikes: 71,
          numOfComments: 6,
          numOfShares: 1,
          date: 'November 24',
          profileImage: 'assets/images/avatar.png',
        ),
        NewsFeedCard(
          userName: 'Alex Rivera',
          postContent: 'Late-night coding session. One feature closer!',
          numOfLikes: 158,
          numOfComments: 19,
          numOfShares: 7,
          date: 'November 25',
          profileImage: 'assets/images/avatar.png',
        ),
        NewsFeedCard(
          userName: 'Sofia Reyes',
          postContent: 'A beautiful day for an afternoon walk.',
          numOfLikes: 245,
          numOfComments: 31,
          numOfShares: 9,
          hasImage: true,
          postImage: 'assets/images/IMG_4356.jpg',
          profileImage: 'assets/images/avatar.png',
          date: 'November 25',
        ),
        NewsFeedCard(
          userName: 'Jasper Cruz',
          postContent:
              'Project presentation complete. Thank you to the whole team!',
          numOfLikes: 412,
          numOfComments: 44,
          numOfShares: 18,
          date: 'November 26',
          profileImage: 'assets/images/avatar.png',
        ),
        NewsFeedCard(
          userName: 'Nina Flores',
          postContent: 'Found the perfect spot to read and unwind.',
          numOfLikes: 97,
          numOfComments: 11,
          numOfShares: 4,
          hasImage: true,
          postImage: 'assets/images/IMG_0005.JPG',
          profileImage: 'assets/images/avatar.png',
          date: 'November 27',
        ),
        NewsFeedCard(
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
