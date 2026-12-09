import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../widgets/custom_text.dart';

class DetailScreen extends StatefulWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final int numOfComments;
  final int numOfShares;
  final bool hasImage;
  final String? postImage;
  final String? profileImage;

  const DetailScreen({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    required this.numOfComments,
    required this.numOfShares,
    required this.hasImage,
    required this.postImage,
    required this.profileImage,
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late int _likes;

  @override
  void initState() {
    super.initState();
    _likes = widget.numOfLikes;
  }

  Widget _buildProfileImage() {
    final imagePath = widget.profileImage;
    if (imagePath == null || imagePath.trim().isEmpty) {
      return const CircleAvatar(
        backgroundColor: Color(0xFFE0E0E0),
        child: Icon(Icons.person, color: Colors.grey),
      );
    }

    final image = imagePath.startsWith('http')
        ? Image.network(
            imagePath,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) =>
                const Icon(Icons.person, color: Colors.grey),
          )
        : Image.asset(
            imagePath,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) =>
                const Icon(Icons.person, color: Colors.grey),
          );
    return CircleAvatar(
      backgroundColor: const Color(0xFFE0E0E0),
      child: ClipOval(child: SizedBox.expand(child: image)),
    );
  }

  Widget _buildPostImage() {
    final imagePath = widget.postImage;
    if (!widget.hasImage || imagePath == null || imagePath.trim().isEmpty) {
      return const SizedBox.shrink();
    }

    final image = imagePath.startsWith('http')
        ? Image.network(
            imagePath,
            width: double.infinity,
            height: ScreenUtil().setHeight(260),
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => _imageFallback(),
          )
        : Image.asset(
            imagePath,
            width: double.infinity,
            height: ScreenUtil().setHeight(260),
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
      height: ScreenUtil().setHeight(260),
      color: Colors.grey[200],
      alignment: Alignment.center,
      child: const Icon(Icons.image_not_supported_outlined, size: 40),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Post')),
      body: ListView(
        padding: EdgeInsets.all(ScreenUtil().setSp(12)),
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
                      text: widget.userName,
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    Text(
                      '${widget.date} · Public',
                      style: TextStyle(
                        fontSize: ScreenUtil().setSp(12),
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.more_horiz),
            ],
          ),
          SizedBox(height: ScreenUtil().setHeight(12)),
          Text(
            widget.postContent,
            style: TextStyle(fontSize: ScreenUtil().setSp(16)),
          ),
          SizedBox(height: ScreenUtil().setHeight(12)),
          _buildPostImage(),
          SizedBox(height: ScreenUtil().setHeight(12)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('$_likes likes'),
              Text(
                '${widget.numOfComments} comments · ${widget.numOfShares} shares',
              ),
            ],
          ),
          const Divider(height: 24),
          OutlinedButton.icon(
            onPressed: () => setState(() => _likes++),
            icon: const Icon(Icons.thumb_up_alt_outlined),
            label: const Text('Like'),
            style: OutlinedButton.styleFrom(foregroundColor: FB_DARK_PRIMARY),
          ),
        ],
      ),
    );
  }
}
