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
        appBar: AppBar(
          backgroundColor: const Color(0xFFF3EEF5),
          elevation: 0,
          title: const Text(
            'FaceNiBok',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF1877F2)),
          ),
        ),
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
                        Text('15M', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                        SizedBox(width: 6),
                        Text('followers', style: TextStyle(fontSize: 14, color: Colors.grey)),
                        SizedBox(width: 4),
                        Icon(Icons.circle, size: 3, color: Colors.grey),
                        SizedBox(width: 4),
                        Text('15K', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                        SizedBox(width: 6),
                        Text('following', style: TextStyle(fontSize: 14, color: Colors.grey)),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Color(0xFF1877F2),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
                            ),
                            child: const Text('Follow', style: TextStyle(color: Colors.white)),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () {},
                            style: OutlinedButton.styleFrom(
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
                            ),
                            child: const Text('Message', style: TextStyle(color: Colors.black)),
                          ),
                        ),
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
                    // POSTS - EXACT SA SCREENSHOT MO
                    SingleChildScrollView(
                      child: Container(
                        color: const Color(0xFFFDF3F6),
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const CircleAvatar(
                                  radius: 18,
                                  backgroundColor: Colors.grey,
                                  child: Icon(Icons.person, color: Colors.black),
                                ),
                                const SizedBox(width: 10),
                                const Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text('Test', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                                      Row(
                                        children: [
                                          Text('Test', style: TextStyle(fontSize: 12, color: Colors.grey)),
                                          SizedBox(width: 4),
                                          Icon(Icons.public, size: 12, color: Colors.grey),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                Icon(Icons.more_horiz, size: 20),
                              ],
                            ),
                            const SizedBox(height: 10),
                            const Text('Test', style: TextStyle(fontSize: 14)),
                            const SizedBox(height: 12),
                            const Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                Row(children: [Icon(Icons.thumb_up, size: 20, color: Color(0xFF1A2A6C)), SizedBox(width: 5), Text('0')]),
                                Row(children: [Icon(Icons.mode_comment, size: 20, color: Color(0xFF1A2A6C)), SizedBox(width: 5), Text('Comment')]),
                                Row(children: [Icon(Icons.share, size: 20, color: Color(0xFF1A2A6C)), SizedBox(width: 5), Text('Share')]),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                const CircleAvatar(radius: 14, child: Icon(Icons.person, size: 14)),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
                                    child: const Text('Write a comment...', style: TextStyle(color: Colors.grey, fontSize: 13)),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            const Text('View comments', style: TextStyle(fontSize: 13)),
                          ],
                        ),
                      ),
                    ),
                    const Center(child: Text('About Section')),
                    const Center(child: Text('Photos Section')),
                  ],
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: 2,
          selectedItemColor: const Color(0xFF1877F2),
          unselectedItemColor: Colors.grey,
          onTap: (_) {},
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: ''),
            BottomNavigationBarItem(icon: Icon(Icons.notifications), label: ''),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: ''),
          ],
        ),
      ),
    );
  }
}