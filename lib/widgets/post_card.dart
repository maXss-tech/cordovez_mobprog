import 'package:flutter/material.dart';

class PostCard extends StatelessWidget {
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
  Widget build(BuildContext context) {
    return Container(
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
                backgroundImage: avatarPath.isEmpty
                    ? null
                    : avatarPath.startsWith('http')
                        ? NetworkImage(avatarPath)
                        : AssetImage(avatarPath) as ImageProvider,
                child: avatarPath.isEmpty
                    ? const Icon(Icons.person, size: 20, color: Colors.black)
                    : null,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      userName,
                      style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                    ),
                    Row(
                      children: [
                        Text(date, style: const TextStyle(fontSize: 12, color: Colors.grey)),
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
          Text(postContent, style: const TextStyle(fontSize: 14)),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Row(
                children: [
                  const Icon(Icons.thumb_up, size: 20, color: Color(0xFF1A2A6C)),
                  const SizedBox(width: 5),
                  Text('$numOfLikes', style: const TextStyle(fontSize: 14)),
                ],
              ),
              const Row(
                children: [
                  // EXACT ICON NILA - mode_comment, hindi comment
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
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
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
    );
  }
}