import 'package:cordovez_mobprog/widgets/custom_info.dart';
import 'package:cordovez_mobprog/widgets/post_card.dart'; // Dito galing yung appNotifications
import 'package:flutter/material.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<List<AppNotification>>(
      valueListenable: appNotifications,
      builder: (context, list, _) {
        if (list.isEmpty) {
          return const Center(child: Text('No notifications yet'));
        }
        return ListView.builder(
          itemCount: list.length,
          itemBuilder: (context, index) {
            final n = list[index];
            return CustomInfo(
              name: n.name,
              post: n.message,
              description: n.time,
              imagePath: n.imagePath,
            );
          },
        );
      },
    );
  }
}