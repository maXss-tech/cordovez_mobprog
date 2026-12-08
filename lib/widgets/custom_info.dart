import 'package:flutter/material.dart';

class CustomInfo extends StatelessWidget {
  final String name;
  final String post;
  final String description;
  final String imagePath;

  const CustomInfo({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundImage: AssetImage(imagePath),
        onBackgroundImageError: (_, __) {},
        child: const Icon(Icons.person),
      ),
      title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text('$post - $description'),
    );
  }
}