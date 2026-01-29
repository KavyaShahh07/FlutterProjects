import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart'; 

class FoodScrollScreen extends StatelessWidget {
  const FoodScrollScreen({super.key});

  final List<String> images = const [
    'https://cdn.pixabay.com/photo/2017/01/26/02/06/christmas-wallpaper-2009590_640.jpg',
    'https://cdn.pixabay.com/photo/2017/08/07/07/18/table-2600954_640.jpg',
    'https://media.istockphoto.com/id/1052365970/photo/assorted-cheeses-fruits-nuts-platter.jpg?s=612x612&w=0&k=20&c=5WEYt-RLrqqp6QwT5SsF5CcQDB0xzgNVL-xoSKYH0cI=',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF201713),
      body: SafeArea(
        child: Stack(
          children: [
        
            Positioned.fill(
              child: ScrollConfiguration(
                behavior: _DesktopDragBehavior(),
                child: PageView.builder(
                  pageSnapping: true,
                  physics: const BouncingScrollPhysics(),
                  itemCount: images.length,
                  itemBuilder: (context, index) {
                    final image = images[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Column(
                        children: [
                          Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.black,
                                borderRadius: BorderRadius.circular(30),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(30),
                                child: Image.network(
                                  image,
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                  height: double.infinity,
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.fromLTRB(12, 12, 12, 16),
                            child: Row(
                              children: [
                                Container(
                                  width: 40,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    color: Colors.grey.shade800,
                                    borderRadius: BorderRadius.circular(8), 

                                  ),
                                  child: Image.network("https://media.istockphoto.com/id/1317804578/photo/one-businesswoman-headshot-smiling-at-the-camera.jpg?s=612x612&w=0&k=20&c=EqR2Lffp4tkIYzpqYh8aYIPRr-gmZliRHRxcQC5yylY=")
                                ),
                                const SizedBox(width: 10),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: const [
                                    Text(
                                      "Wendy Hill Instagram",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    SizedBox(height: 2),
                                    Text(
                                      "25 minutes ago",
                                      style: TextStyle(
                                          color: Colors.grey, fontSize: 12),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),

            
            Positioned(
              top: 10,
              left: 10,
              child: _TopPillIcon(
                icon: Icons.arrow_back,
                onTap: () {},
              ),
            ),

           
            Positioned(
              top: 10,
              right: 10,
              child: _TopPillIcon(
                icon: Icons.share,
                onTap: () {},
              ),
            ),

          
            Positioned(
              bottom: 10,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  height: 4,
                  width: MediaQuery.of(context).size.width * 0.28,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.85),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


class _DesktopDragBehavior extends MaterialScrollBehavior {
  @override
  Set<PointerDeviceKind> get dragDevices => {
        PointerDeviceKind.touch,
        PointerDeviceKind.mouse,
        PointerDeviceKind.stylus,
        PointerDeviceKind.unknown,
       
      };
}

class _TopPillIcon extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _TopPillIcon({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFF3C2A22),
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Icon(icon, color: Colors.white),
        ),
      ),
    );
  }
}
