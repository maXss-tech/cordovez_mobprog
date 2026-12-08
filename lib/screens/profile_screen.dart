import 'package:cordovez_mobprog/widgets/custom_button.dart';
import 'package:cordovez_mobprog/widgets/custom_info.dart';
import 'package:cordovez_mobprog/widgets/post_card.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  SizedBox(
                    height: 180,
                    width: double.infinity,
                    child: Image.asset(
                      'assets/images/COCO.jpg',
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(color: Colors.grey[300]),
                    ),
                  ),
                  Positioned(
                    bottom: -45,
                    left: 16,
                    child: Stack(
                      children: [
                        const CircleAvatar(
                          radius: 48,
                          backgroundColor: Colors.white,
                          child: CircleAvatar(
                            radius: 44,
                            backgroundImage: AssetImage('assets/images/DOG.jpg'),
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            radius: 13,
                            backgroundColor: Colors.grey[300],
                            child: const Icon(Icons.camera_alt, size: 13, color: Colors.black),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 52),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('BOK', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 6),
                    const Row(
                      children: [
                        Text('1M', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                        SizedBox(width: 6),
                        Text('followers', style: TextStyle(fontSize: 14, color: Colors.grey)),
                        SizedBox(width: 4),
                        Icon(Icons.circle, size: 3, color: Colors.grey),
                        SizedBox(width: 4),
                        Text('1', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                        SizedBox(width: 6),
                        Text('following', style: TextStyle(fontSize: 14, color: Colors.grey)),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        CustomButton(buttonName: "Follow", onPressed: () {}),
                        const SizedBox(width: 10),
                        CustomButton(buttonName: "Message", onPressed: () {}, buttonType: 'outlined'),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const TabBar(
                      labelColor: Colors.black,
                      unselectedLabelColor: Colors.grey,
                      indicatorColor: Colors.black,
                      tabs: [Tab(text: 'Posts'), Tab(text: 'About'), Tab(text: 'Photos')],
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 500,
                child: TabBarView(
                  children: [
                    SingleChildScrollView(
                      child: PostCard(
                        userName: 'Test',
                        postContent: 'Test',
                        date: 'Test',
                        numOfLikes: 0,
                        avatarPath: '',
                        hasImage: false,
                      ),
                    ),
                    const SingleChildScrollView(
                      child: CustomInfo(
                        name: 'BOK',
                        post: 'About',
                        description: 'Web Developer',
                        imagePath: 'assets/images/DOG.jpg',
                      ),
                    ),
                    const Center(child: Text('Photos Section')),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}