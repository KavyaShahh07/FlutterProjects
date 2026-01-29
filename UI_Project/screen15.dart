import 'package:flutter/material.dart';

class GalleryDiscussionScreen extends StatelessWidget {
  const GalleryDiscussionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> galleryImages = [
      "https://cdn.pixabay.com/photo/2024/01/30/13/15/ai-generated-8541996_1280.jpg",
      "https://cdn.pixabay.com/photo/2017/01/26/02/06/christmas-wallpaper-2009590_640.jpg",
      "https://media.istockphoto.com/id/1052365970/photo/assorted-cheeses-fruits-nuts-platter.jpg?s=612x612&w=0&k=20&c=5WEYt-RLrqqp6QwT5SsF5CcQDB0xzgNVL-xoSKYH0cI=",
      "https://images.unsplash.com/photo-1586190848861-99aa4a171e90",
      "https://images.unsplash.com/photo-1600891964599-f61ba0e24092"
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF1E0E07),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Gallery Header
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text("Gallery",
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold)),
                  Text("view all",
                      style: TextStyle(color: Colors.orange, fontSize: 14)),
                ],
              ),
            ),

            // Horizontal Gallery
            SizedBox(
              height: 90,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                scrollDirection: Axis.horizontal,
                itemCount: galleryImages.length,
                itemBuilder: (context, index) => Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFF2A1B14),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.all(4),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      galleryImages[index],
                      width: 80,
                      height: 80,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                separatorBuilder: (_, __) => const SizedBox(width: 12),
              ),
            ),

            // Reviews Header
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text("Reviews",
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold)),
                ],
              ),
            ),

            // Reviews List
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  _commentCard(
                    "Natalie Rose",
                    "We use both first and third-party to web content, analyse to and advertisements. Some of these cookies are necessary for the website to function, whilst others require your consent.",
                    "https://t3.ftcdn.net/jpg/06/99/46/60/360_F_699466075_DaPTBNlNQTOwwjkOiFEoOvzDV0ByXR9E.jpg",
                    "https://cdn.pixabay.com/photo/2017/01/26/02/06/christmas-wallpaper-2009590_640.jpg",
                    5,
                  ),
                  _commentCard(
                    "Antonio Santana",
                    "Excepteur sint occaecat cupidatat non proident.",
                    "https://media.istockphoto.com/id/1317804578/photo/one-businesswoman-headshot-smiling-at-the-camera.jpg?s=612x612&w=0&k=20&c=EqR2Lffp4tkIYzpqYh8aYIPRr-gmZliRHRxcQC5yylY=",
                    "",
                    4,
                  ),
                  _commentCard(
                    "Wendy Hill",
                    "Nisi ut aliquip ex ea commodo consequat.",
                    "https://media.istockphoto.com/id/1317804578/photo/one-businesswoman-headshot-smiling-at-the-camera.jpg?s=612x612&w=0&k=20&c=EqR2Lffp4tkIYzpqYh8aYIPRr-gmZliRHRxcQC5yylY=",
                    "https://media.istockphoto.com/id/1052365970/photo/assorted-cheeses-fruits-nuts-platter.jpg?s=612x612&w=0&k=20&c=5WEYt-RLrqqp6QwT5SsF5CcQDB0xzgNVL-xoSKYH0cI=",
                    5,
                  ),
                  _commentCard(
                    "Thomas Cook",
                    "Ullamco laboris nisi ut aliquip.",
                    "https://t4.ftcdn.net/jpg/04/31/64/75/360_F_431647519_usrbQ8Z983hTYe8zgA7t1XVc5fEtqcpa.jpg",
                    "",
                    5,
                  ),
                  _commentCard(
                    "Sophie Smith",
                    "Lorem ipsum dolor sit amet.",
                    "https://d2v5dzhdg4zhx3.cloudfront.net/web-assets/images/storypages/short/linkedin-profile-picture-maker/dummy_image/thumb/004.webp",
                    "",
                    4,
                  ),
                ],
              ),
            ),

            // Input Bar (Optional Future)
          ],
        ),
      ),
    );
  }

  /// Comment Card Widget
  Widget _commentCard(String name, String text, String profileImage,
      String foodImage, int rating) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF2A1B14),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF3A2A20),
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.all(2),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.network(
                    profileImage,
                    width: 32,
                    height: 32,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name,
                      style: const TextStyle(
                          color: Colors.orange,
                          fontWeight: FontWeight.bold,
                          fontSize: 14)),
                  const SizedBox(height: 4),
                  buildStars(rating), // ✅ Added Stars Here
                ],
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(text, style: const TextStyle(color: Colors.white70)),
          if (foodImage.isNotEmpty) ...[
            const SizedBox(height: 12),
            Container(
              decoration: BoxDecoration(
                color: const Color(0xFF3A2A20),
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.all(4),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  foodImage,
                  height: 150,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  /// Widget for Star Rating
  Widget buildStars(int rating) {
    return Row(
      children: List.generate(5, (index) {
        if (index < rating) {
          return const Icon(Icons.star, color: Colors.orange, size: 14);
        } else {
          return const Icon(Icons.star_border, color: Colors.orange, size: 14);
        }
      }),
    );
  }
}
