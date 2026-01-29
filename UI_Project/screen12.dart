import 'package:flutter/material.dart';

class GalleryScreen extends StatelessWidget {
  const GalleryScreen({super.key});

  Widget buildImage(
    String url, {
    double height = 150,
    double width = double.infinity,
  }) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Container(
        height: height,
        width: width,
        color: Colors.grey[300],
        child: Image.network(url, fit: BoxFit.cover),
      ),
    );
  }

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
                children: [
                  Container(
                    height: 40,
                    width: 40,
                    decoration: BoxDecoration(
                      color: Colors.black26,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.arrow_back, color: Colors.white),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    "Gallery",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Column(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: buildImage(
                            "https://b.zmtcdn.com/data/pictures/chains/8/21368138/1723745717feb30162-b037-4adc-8916-d652a58cde74.jpg",
                            height: 200,
                            width: 100,
                          ),
                        ),
                        const SizedBox(width: 12),

                        Container(
                          child: buildImage(
                            "https://www.pillsbury.in/wp-content/uploads/2021/09/Chocolate-Pancake.jpg",
                            height: 200,
                            width: 130,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: buildImage(
                            "https://images.unsplash.com/photo-1504674900247-0877df9cc836",
                            height: 180,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            children: [
                              buildImage(
                                "https://images.unsplash.com/photo-1525755662778-989d0524087e",
                                height: 80,
                              ),
                              const SizedBox(height: 12),
                              buildImage(
                                "https://www.budgetbytes.com/wp-content/uploads/2023/01/French-Toast-syrup-500x375.jpg",
                                height: 80,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: buildImage(
                            "https://cdn.shopify.com/s/files/1/0569/6883/9344/files/Untitled_design_13_480x480.png?v=1733391091",
                            height: 180,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: buildImage(
                            "https://images.immediate.co.uk/production/volatile/sites/2/2023/09/Birria-tacos-88aff34.jpg",
                            height: 180,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    buildImage(
                      "https://images.unsplash.com/photo-1551218808-94e220e084d2",
                      height: 200,
                      width: double.infinity,
                    ),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),

            Container(
              margin: const EdgeInsets.only(bottom: 10, top: 4),
              alignment: Alignment.center,
              child: Container(
                height: 5,
                width: 120,
                decoration: BoxDecoration(
                  color: Colors.white70,
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
