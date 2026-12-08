import 'package:cordovez_mobprog/screens/detail_screen.dart';
import 'package:flutter/material.dart';

// BINAGO KO: Dito ko nilagay yung Notification, HINDI sa bagong file
class AppNotification {
  final String name;
  final String message;
  final String time;
  final String imagePath;
  AppNotification({required this.name, required this.message, required this.time, required this.imagePath});
}

// BINAGO KO: Ito yung listahan na babasahin ng Notification screen mo
ValueNotifier<List<AppNotification>> appNotifications = ValueNotifier([]);

// BINAGO KO: Stateless -> Stateful, para gumana yung Like button
class PostCard extends StatefulWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final bool hasImage;
  final String avatarPath;
  final String postImagePath;

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    this.hasImage = false,
    required this.avatarPath,
    this.postImagePath = '',
  });

  @override
  State<PostCard> createState() => _PostCardState();
}

// BINAGO KO: Dinagdag ko to - dito naka-save kung naka-like ka na at ilan yung Like
class _PostCardState extends State<PostCard> {
  late int _likeCount;
  bool _isLiked = false;

  @override
  void initState() {
    super.initState();
    _likeCount = widget.numOfLikes;
  }

  // BINAGO KO: Dinagdag ko to - pag pinindot mo yung Like
  void _toggleLike() {
    setState(() {
      if (_isLiked) {
        _likeCount--;
        _isLiked = false;
      } else {
        _likeCount++;
        _isLiked = true;

        // BINAGO KO: Pag nag-like ka, ilagay mo sa Notification list
        appNotifications.value = [
          AppNotification(
            name: 'BOK',
            message: 'liked your post',
            time: 'Just now',
            imagePath: widget.avatarPath,
          ),
          ...appNotifications.value,
        ];
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // DINAGDAG KO - GestureDetector para pag pinindot, lilipat sa Detail
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => DetailScreen(
              userName: widget.userName,
              postContent: widget.postContent,
              date: widget.date,
              avatarPath: widget.avatarPath,
              postImagePath: widget.postImagePath,
              numOfLikes: _likeCount,
            ),
          ),
        );
      },
      child: Container(
        color: const Color(0xFFFDF3F6),
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 18,
                  backgroundColor: Colors.grey[300],
                  backgroundImage: widget.avatarPath.isEmpty
                      ? null
                      : widget.avatarPath.startsWith('http')
                      ? NetworkImage(widget.avatarPath)
                      : AssetImage(widget.avatarPath) as ImageProvider,
                  child: widget.avatarPath.isEmpty
                      ? const Icon(Icons.person, size: 20, color: Colors.black)
                      : null,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.userName,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Row(
                        children: [
                          Text(
                            widget.date,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),
                          const SizedBox(width: 4),
                          const Icon(Icons.public, size: 12, color: Colors.grey),
                        ],
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.more_horiz, size: 20),
              ],
            ),
            const SizedBox(height: 8),

            Text(widget.postContent, style: const TextStyle(fontSize: 14)),

            if (widget.hasImage && widget.postImagePath.isNotEmpty) ...[
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: widget.postImagePath.startsWith('http')
                    ? Image.network(
                        widget.postImagePath,
                        width: double.infinity,
                        height: 220,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) =>
                            Container(height: 220, color: Colors.grey[300]),
                      )
                    : Image.asset(
                        widget.postImagePath,
                        width: double.infinity,
                        height: 220,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) =>
                            Container(height: 220, color: Colors.grey[300]),
                      ),
              ),
            ],
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                GestureDetector(
                  onTap: _toggleLike,
                  child: Row(
                    children: [
                      Icon(
                        Icons.thumb_up,
                        size: 20,
                        color: _isLiked ? const Color(0xFF1877F2) : const Color(0xFF1A2A6C),
                      ),
                      const SizedBox(width: 5),
                      Text('$_likeCount', style: const TextStyle(fontSize: 14)),
                    ],
                  ),
                ),
                const Row(
                  children: [
                    Icon(Icons.mode_comment, size: 20, color: Color(0xFF1A2A6C)),
                    SizedBox(width: 5),
                    Text('Comment', style: TextStyle(fontSize: 13)),
                  ],
                ),
                const Row(
                  children: [
                    Icon(Icons.share, size: 20, color: Color(0xFF1A2A6C)),
                    SizedBox(width: 5),
                    Text('Share', style: TextStyle(fontSize: 13)),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                CircleAvatar(
                  radius: 14,
                  backgroundColor: Colors.grey[300],
                  child: const Icon(Icons.person, size: 16, color: Colors.black),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'Write a comment...',
                      style: TextStyle(color: Colors.grey, fontSize: 13),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            const Text(
              'View comments',
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
}