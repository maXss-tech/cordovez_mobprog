import 'package:flutter/material.dart';

// BINAGO KO: Stateless -> Stateful, para gumana yung Like button dito din
class DetailScreen extends StatefulWidget {
  final String userName;
  final String postContent;
  final String date;
  final String avatarPath;
  final String postImagePath;
  final int numOfLikes; // BINAGO KO: Dinagdag ko to, ito yung kulang sa code mo

  const DetailScreen({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    required this.avatarPath,
    required this.postImagePath,
    required this.numOfLikes, // BINAGO KO: Ayos na to, hindi na "required int numOfLikes" lang
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

// BINAGO KO: Dinagdag ko to - dito naka-save yung Like count sa Detail
class _DetailScreenState extends State<DetailScreen> {
  late int _likeCount;
  bool _isLiked = false;

  @override
  void initState() {
    super.initState();
    _likeCount = widget.numOfLikes; // Kunin mo yung Like count na pinasa galing Newsfeed
  }

  // BINAGO KO: Dinagdag ko to - pag pinindot mo yung Like dito
  void _toggleLike() {
    setState(() {
      if (_isLiked) {
        _likeCount--;
        _isLiked = false;
      } else {
        _likeCount++;
        _isLiked = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFFF3EEF5),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(
          widget.userName,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: double.infinity,
              child: widget.postImagePath.startsWith('http')
                  ? Image.network(widget.postImagePath, fit: BoxFit.cover)
                  : Image.asset(
                      widget.postImagePath,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(height: 300, color: Colors.grey[300]),
                    ),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundImage: widget.avatarPath.isEmpty ? null : AssetImage(widget.avatarPath) as ImageProvider,
                    child: widget.avatarPath.isEmpty ? const Icon(Icons.person) : null,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(widget.userName, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        Row(
                          children: [
                            Text(widget.date, style: const TextStyle(fontSize: 13, color: Colors.grey)),
                            const SizedBox(width: 4),
                            const Icon(Icons.public, size: 13, color: Colors.grey),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.more_horiz, size: 20),
                ],
              ),
            ),
            const SizedBox(height: 8),
            if (widget.postContent.isNotEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Text(widget.postContent, style: const TextStyle(fontSize: 14)),
              ),
            const SizedBox(height: 16),
            const Divider(height: 1),
            // BINAGO KO: Hindi na const, kasi nagbabago yung Like count
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  // BINAGO KO: Binalot ko ng GestureDetector, para gumana yung Like dito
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
                        Text('$_likeCount'), // BINAGO KO: Dati "Like" lang, ngayon may number na
                      ],
                    ),
                  ),
                  const Row(children: [Icon(Icons.mode_comment, size: 20, color: Color(0xFF1A2A6C)), SizedBox(width: 5), Text('Comment')]),
                  const Row(children: [Icon(Icons.share, size: 20, color: Color(0xFF1A2A6C)), SizedBox(width: 5), Text('Share')]),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}