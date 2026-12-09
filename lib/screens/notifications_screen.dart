import 'package:flutter/material.dart';

import '../widgets/custom_info.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  static const _notifications = <Map<String, Object>>[
    {
      'name': 'Gabriela Marie Marcelo',
      'text': 'liked your post.',
      'time': '2m',
      'icon': Icons.thumb_up,
      'unread': true,
    },
    {
      'name': 'Ronñeil Sularte',
      'text': 'commented: “Great work!”',
      'time': '5m',
      'icon': Icons.comment,
      'unread': true,
    },
    {
      'name': 'Leiana',
      'text': 'sent you a friend request.',
      'time': '12m',
      'icon': Icons.person_add,
      'unread': true,
    },
    {
      'name': 'Ian Manalo',
      'text': 'shared your photo.',
      'time': '18m',
      'icon': Icons.share,
      'unread': false,
    },
    {
      'name': 'Mark Justin Elizarde',
      'text': 'reacted to your story.',
      'time': '25m',
      'icon': Icons.favorite,
      'unread': true,
    },
    {
      'name': 'Ez Jey',
      'text': 'mentioned you in a comment.',
      'time': '32m',
      'icon': Icons.alternate_email,
      'unread': false,
    },
    {
      'name': 'Bianca Garces',
      'text': 'posted a new update.',
      'time': '45m',
      'icon': Icons.article,
      'unread': false,
    },
    {
      'name': 'Miguel Tan',
      'text': 'liked 3 of your photos.',
      'time': '1h',
      'icon': Icons.thumb_up,
      'unread': false,
    },
    {
      'name': 'Lia Ramos',
      'text': 'invited you to an event.',
      'time': '1h',
      'icon': Icons.event,
      'unread': true,
    },
    {
      'name': 'David Lim',
      'text': 'started following you.',
      'time': '2h',
      'icon': Icons.person_add,
      'unread': false,
    },
    {
      'name': 'Ella Cruz',
      'text': 'commented on a photo you are tagged in.',
      'time': '2h',
      'icon': Icons.comment,
      'unread': false,
    },
    {
      'name': 'Enzo Dela Cruz',
      'text': 'liked your comment.',
      'time': '3h',
      'icon': Icons.thumb_up,
      'unread': false,
    },
    {
      'name': 'Ava Garcia',
      'text': 'shared an article with you.',
      'time': '4h',
      'icon': Icons.share,
      'unread': true,
    },
    {
      'name': 'Leo Navarro',
      'text': 'replied to your comment.',
      'time': '5h',
      'icon': Icons.reply,
      'unread': false,
    },
    {
      'name': 'Chloe Santos',
      'text': 'celebrated a work anniversary.',
      'time': '6h',
      'icon': Icons.cake,
      'unread': false,
    },
    {
      'name': 'Marco Villanueva',
      'text': 'accepted your friend request.',
      'time': '8h',
      'icon': Icons.person,
      'unread': false,
    },
    {
      'name': 'Rina Morales',
      'text': 'mentioned you in a post.',
      'time': '10h',
      'icon': Icons.alternate_email,
      'unread': true,
    },
    {
      'name': 'Josh Bautista',
      'text': 'reacted to your cover photo.',
      'time': '12h',
      'icon': Icons.favorite,
      'unread': false,
    },
    {
      'name': 'Kara Domingo',
      'text': 'added a photo to an album.',
      'time': '1d',
      'icon': Icons.photo,
      'unread': false,
    },
    {
      'name': 'Paolo Reyes',
      'text': 'invited you to join a group.',
      'time': '1d',
      'icon': Icons.group_add,
      'unread': true,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _notifications.length,
      itemBuilder: (context, index) {
        final notification = _notifications[index];
        final unread = notification['unread'] as bool;

        return CustomInformation(
          name: notification['name'] as String,
          text: notification['text'] as String,
          time: notification['time'] as String,
          icon: notification['icon'] as IconData,
          unread: unread,
          imageUrl: 'assets/images/images.png',
        );
      },
    );
  }
}
