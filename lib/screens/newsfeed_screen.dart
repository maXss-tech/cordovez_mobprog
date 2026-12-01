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
          avatarPath: 'assets/images/captain_avatar.jpg',
        ),
        PostCard(
          userName: 'Tony Stark',
          postContent: 'I am 【entity-Iron Man¦canonical_name=Iron Man】. #GeniusBillionairePlayboyPhilanthropist',
          date: 'December 1, 2023',
          numOfLikes: 3000,
          hasImage: true,
          avatarPath: 'assets/images/ironman_avatar.jpg',
          postImagePath: 'assets/images/iron_man.jpg',
        ),
        PostCard(
          userName: 'jabibi',
          postContent: 'I am 【entity-Iron Man¦canonical_name=Iron Man】. #GeniusBillionairePlayboyPhilanthropist',
          date: 'December 1, 2023',
          numOfLikes: 3000,
          hasImage: true,
          avatarPath: 'assets/images/ironman_avatar.jpg',
          postImagePath: 'assets/images/iron_man.jpg',
        ),
        PostCard(
          userName: 'tender hotdog',
          postContent: 'I am 【entity-Iron Man¦canonical_name=Iron Man】. #GeniusBillionairePlayboyPhilanthropist',
          date: 'December 1, 2023',
          numOfLikes: 3000,
          hasImage: true,
          avatarPath: 'assets/images/ironman_avatar.jpg',
          postImagePath: 'assets/images/iron_man.jpg',
        ),
        PostCard(
          userName: 'boiled egg',
          postContent: 'I am 【entity-Iron Man¦canonical_name=Iron Man】. #GeniusBillionairePlayboyPhilanthropist',
          date: 'December 1, 2023',
          numOfLikes: 3000,
          hasImage: true,
          avatarPath: 'assets/images/ironman_avatar.jpg',
          postImagePath: 'assets/images/iron_man.jpg',
        ),
        PostCard(
          userName: 'boiled potato',
          postContent: 'I am 【entity-Iron Man¦canonical_name=Iron Man】. #GeniusBillionairePlayboyPhilanthropist',
          date: 'December 1, 2023',
          numOfLikes: 3000,
          hasImage: true,
          avatarPath: 'assets/images/ironman_avatar.jpg',
          postImagePath: 'assets/images/iron_man.jpg',
        ),
        PostCard(
          userName: 'adobo chicken',
          postContent: 'I am 【entity-Iron Man¦canonical_name=Iron Man】. #GeniusBillionairePlayboyPhilanthropist',
          date: 'December 1, 2023',
          numOfLikes: 3000,
          hasImage: true,
          avatarPath: 'assets/images/ironman_avatar.jpg',
          postImagePath: 'assets/images/iron_man.jpg',
        ),
        PostCard(
          userName: 'rica mi',
          postContent: 'I am 【entity-Iron Man¦canonical_name=Iron Man】. #GeniusBillionairePlayboyPhilanthropist',
          date: 'December 1, 2023',
          numOfLikes: 3000,
          hasImage: true,
          avatarPath: 'assets/images/ironman_avatar.jpg',
          postImagePath: 'assets/images/iron_man.jpg',
        ),
        PostCard(
          userName: 'june marshmallow',
          postContent: 'I am 【entity-Iron Man¦canonical_name=Iron Man】. #GeniusBillionairePlayboyPhilanthropist',
          date: 'December 1, 2023',
          numOfLikes: 3000,
          hasImage: true,
          avatarPath: 'assets/images/ironman_avatar.jpg',
          postImagePath: 'assets/images/iron_man.jpg',
        ),
        PostCard(
          userName: 'bok lang',
          postContent: 'I am 【entity-Iron Man¦canonical_name=Iron Man】. #GeniusBillionairePlayboyPhilanthropist',
          date: 'December 1, 2023',
          numOfLikes: 3000,
          hasImage: true,
          avatarPath: 'assets/images/ironman_avatar.jpg',
          postImagePath: 'assets/images/iron_man.jpg',
        ),
        PostCard(
          userName: 'clairo',
          postContent: 'I am 【entity-Iron Man¦canonical_name=Iron Man】. #GeniusBillionairePlayboyPhilanthropist',
          date: 'December 1, 2023',
          numOfLikes: 3000,
          hasImage: true,
          avatarPath: 'assets/images/ironman_avatar.jpg',
          postImagePath: 'assets/images/iron_man.jpg',
        ),
        PostCard(
          userName: 'bok vi',
          postContent: 'I am 【entity-Iron Man¦canonical_name=Iron Man】. #GeniusBillionairePlayboyPhilanthropist',
          date: 'December 1, 2023',
          numOfLikes: 3000,
          hasImage: true,
          avatarPath: 'assets/images/ironman_avatar.jpg',
          postImagePath: 'assets/images/iron_man.jpg',
        ),
      ],
    );
  }
}