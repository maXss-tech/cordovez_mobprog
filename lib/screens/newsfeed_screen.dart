import 'package:cordovez_mobprog/widgets/post_card.dart';
import 'package:flutter/material.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        PostCard(
          userName: '【entity-Steve Rogers¦canonical_name=Steve Rogers】',
          postContent: 'I can do this all day! #AvengersAssemble',
          date: '2 hours ago',
          numOfLikes: 10,
          avatarPath: 'assets/images/COCO.jpg',
          hasImage: true,
          postImagePath: 'assets/images/DOG.jpg',  
        ),
        PostCard(
          userName: 'Tony Stark',
          postContent: 'I am 【entity-Iron Man¦canonical_name=Iron Man】.',
          date: 'December 1, 2023',
          numOfLikes: 3000,
          avatarPath: 'assets/images/ironman_avatar.jpg',
          hasImage: true,
          postImagePath: 'assets/images/iron_man.jpg',
        ),
      ],
    );
  }
}