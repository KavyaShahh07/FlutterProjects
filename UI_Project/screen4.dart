import 'package:flutter/material.dart';

class MyFoodList extends StatelessWidget {
  const MyFoodList({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> items = [
      {
        "image":
            "https://media.istockphoto.com/id/2162552399/photo/veg-grilled-sandwich-served-with-ketchup-isolated-over-a-rustic-wooden-background-selective.jpg?s=612x612&w=0&k=20&c=gv4gsBharRweHfstvR8RBKqvzj1cU7Ua5XOM7Y84CXg=",
        "title": "Sandwich with boiled egg"
      },
      {
        "image":
            "https://cdn.pixabay.com/photo/2022/05/10/18/50/ramen-7187810_1280.jpg",
        "title": "Simple instant ramen noodle with egg"
      },
      {
        "image":
            "https://cdn.pixabay.com/photo/2020/09/30/11/31/minced-meat-5615391_640.jpg",
        "title": "Delicious minced meat with egg"
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF2A1B14),
      body: SafeArea(
        child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: items.length,
          itemBuilder: (context, index) {
            return _buildFoodCard(
              image: items[index]['image']!,
              title: items[index]['title']!,
            );
          },
        ),
      ),
    );
  }

  Widget _buildFoodCard({required String image, required String title}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      height: 250,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        color: Colors.brown[900],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(30),
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.network(
                image,
                fit: BoxFit.cover,
              ),
            ),

            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.black.withOpacity(0.4),
                      Colors.transparent
                    ],
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                  ),
                ),
              ),
            ),

            Positioned(
              left: 16,
              bottom: 16,
              child: Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            Positioned(
              right: 16,
              top: 16,
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.black45,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.bookmark_border,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
