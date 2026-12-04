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
        radius: 20,
        backgroundImage: imagePath.isEmpty
            ? null
            : imagePath.startsWith('http')
                ? NetworkImage(imagePath)
                : AssetImage(imagePath) as ImageProvider,
        child: imagePath.isEmpty
            ? const Icon(Icons.person, size: 20)
            : null,
      ),
      title: Text(
        name,
        style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(post, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
          if (description.isNotEmpty)
            Text(description, style: const TextStyle(fontSize: 13)),
        ],
      ),
    );
  }
}