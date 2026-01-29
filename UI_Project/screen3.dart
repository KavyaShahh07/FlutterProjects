import 'package:flutter/material.dart';

class MyFollowersScreen extends StatelessWidget {
  const MyFollowersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF2A1B14),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: const Color(0xFF3A2A20),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.arrow_back, color: Colors.white),
                  ),

                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.orange,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.tune, color: Colors.white),
                  ),
                ],
              ),
            ),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: Text(
                "Follower",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFF3A2A20),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  "  850+ Followers  ",
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
              ),
            ),

            const SizedBox(height: 10),

            Expanded(
              child: ListView(
                children: [
                  _buildFollower(
                      "https://t3.ftcdn.net/jpg/06/99/46/60/360_F_699466075_DaPTBNlNQTOwwjkOiFEoOvzDV0ByXR9E.jpg",
                      "Antonio Santana",
                      "Florida, US",
                      "",
                      false),
                  _buildFollower(
                      "https://media.istockphoto.com/id/1467553187/photo/portrait-of-handsome-smiling-young-man-looking-at-camera.jpg?s=612x612&w=0&k=20&c=Vj5uyriPr8XlhRoFvEmIPBKwevab6aqMlMYjYyYTQfs=",
                      "James Smith",
                      "Mumbai, India",
                      "",
                      true),
                  _buildFollower(
                      "https://www.shutterstock.com/image-photo/portrait-trendy-young-man-city-260nw-739072537.jpg",
                      "Charles Walker",
                      "NewYork, US",
                      "",
                      false),
                  _buildFollower(
                      "https://media.istockphoto.com/id/1317804578/photo/one-businesswoman-headshot-smiling-at-the-camera.jpg?s=612x612&w=0&k=20&c=EqR2Lffp4tkIYzpqYh8aYIPRr-gmZliRHRxcQC5yylY=",
                      "Wendy Hill",
                      "Kensington, US",
                      "",
                      false),
                  _buildFollower(
                      "https://t4.ftcdn.net/jpg/04/31/64/75/360_F_431647519_usrbQ8Z983hTYe8zgA7t1XVc5fEtqcpa.jpg",
                      "Thomas Cook",
                      "Mexico City, MX",
                      "",
                      false),
                  _buildFollower(
                      "https://d2v5dzhdg4zhx3.cloudfront.net/web-assets/images/storypages/short/linkedin-profile-picture-maker/dummy_image/thumb/004.webp",
                      "Sophie Smith",
                      "Houston, US",
                      "",
                      true),
                  _buildFollower(
                      "https://www.shutterstock.com/image-photo/close-head-shot-portrait-preppy-600nw-1433809418.jpg",
                      "Nina Salva",
                      "Seattle, US",
                      "",
                      true),
                      _buildFollower(
                      "https://images.unsplash.com/photo-1438761681033-6461ffad8d80?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8OHx8cHJvZmlsZXxlbnwwfHwwfHx8MA%3D%3D",
                      "Antonio Santana",
                      "Florida, US",
                      "",
                      false),
                      _buildFollower(
                      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQrJaxYg64cSX1flsMAcGFwZ071HCZq94kO2igLp4OBtRrmjoWDVM1Zd7tfcBYLFaejLe4&usqp=CAU",
                      "Antonio Santana",
                      "Florida, US",
                      "",
                      true),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

Widget _buildFollower(
    String image, String name, String location, String tag, bool isOrange) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
    child: Row(
      children: [
        ClipOval(
          child: Image.network(
            image,
            width: 80,
            height: 80,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(width: 12),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 2),
              Text(
                location,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(color: Colors.white70, fontSize: 13),
              ),
            ],
          ),
        ),

        const SizedBox(width: 8),

        IntrinsicWidth(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: isOrange ? Colors.orange : const Color(0xFF3A2A20),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(Icons.person_add_alt_1,
            color:isOrange ? Colors.black : Colors.white
            ),
          ),
        ),
      ],
    ),
  );
}

}
