import 'package:flutter/material.dart';

class CustomInformation extends StatelessWidget {
  final String name;
  final String text;
  final String time;
  final IconData icon;
  final bool unread;
  final String? imageUrl;

  const CustomInformation({
    super.key,
    required this.name,
    required this.text,
    required this.time,
    required this.icon,
    this.unread = false,
    this.imageUrl,
  });

  Widget _buildAvatar() {
    if (imageUrl == null || imageUrl!.trim().isEmpty) {
      return _fallbackAvatar();
    }

    final image = imageUrl!.startsWith('http')
        ? Image.network(
            imageUrl!,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => _fallbackIcon(),
          )
        : Image.asset(
            imageUrl!,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => _fallbackIcon(),
          );
    return CircleAvatar(
      radius: 24,
      backgroundColor: Colors.grey[300],
      child: ClipOval(child: SizedBox.expand(child: image)),
    );
  }

  Widget _fallbackAvatar() {
    return CircleAvatar(
      radius: 24,
      backgroundColor: Colors.grey[300],
      child: _fallbackIcon(),
    );
  }

  Widget _fallbackIcon() {
    return Icon(Icons.person, color: Colors.grey[700]);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: unread ? const Color(0xFFEAF3FF) : Colors.white,
      child: ListTile(
        leading: Stack(
          clipBehavior: Clip.none,
          children: [
            _buildAvatar(),
            Positioned(
              right: -2,
              bottom: -2,
              child: CircleAvatar(
                radius: 10,
                backgroundColor: Colors.blue,
                child: Icon(icon, size: 11, color: Colors.white),
              ),
            ),
          ],
        ),
        title: RichText(
          text: TextSpan(
            style: const TextStyle(color: Colors.black, fontSize: 13),
            children: [
              TextSpan(
                text: '$name ',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              TextSpan(text: text),
            ],
          ),
        ),
        subtitle: Text(
          time,
          style: TextStyle(
            color: unread ? Colors.blue : Colors.grey,
            fontWeight: unread ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}
