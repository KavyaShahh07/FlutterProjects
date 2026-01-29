import 'package:flutter/material.dart';

class MyHomeScreen1 extends StatelessWidget {
  const MyHomeScreen1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 36, 15, 2),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.network(
                            "https://images.pexels.com/photos/1704488/pexels-photo-1704488.jpeg?auto=compress&cs=tinysrgb&dpr=1&w=500",
                            width: 40,
                            height: 40,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(width: 10),
                        const Text(
                          "Kavya Shah",
                          style: TextStyle(color: Colors.white, fontSize: 16),
                        ),
                      ],
                    ),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.orange,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(Icons.star, color: Colors.black, size: 18),
                          SizedBox(width: 4),
                          Text(
                            "4.5",
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(16.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(30),
                  child: Stack(
                    alignment: Alignment.bottomLeft,
                    children: [
                      Image.network(
                        "https://media.istockphoto.com/id/2162552399/photo/veg-grilled-sandwich-served-with-ketchup-isolated-over-a-rustic-wooden-background-selective.jpg?s=612x612&w=0&k=20&c=gv4gsBharRweHfstvR8RBKqvzj1cU7Ua5XOM7Y84CXg=",
                        height: 300,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                      Container(
                        width: double.infinity,
                        color: Colors.black45,
                        padding: const EdgeInsets.all(12),
                        child: const Text(
                          "Sandwich with boiled egg",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(67, 137, 89, 0),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _infoItem(
                        Icons.local_fire_department,
                        Colors.red,
                        "278",
                        "Calories",
                      ),
                      _infoItem(Icons.opacity, Colors.blue, "Low", "Salt"),
                      _infoItem(Icons.cake, Colors.orange, "Med", "Sugar"),
                    ],
                  ),
                ),
              ),

              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Ingredients",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: GridView.count(
                  crossAxisCount: 3,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 1,
                  children: [
                    _ingredientBox(
                      "https://static.vecteezy.com/system/resources/previews/047/076/945/non_2x/slice-of-boiled-egg-on-transparent-background-free-png.png",
                      "Boiled egg",
                    ),
                    _ingredientBox(
                      "https://static.vecteezy.com/system/resources/previews/030/214/371/non_2x/sliced-white-bread-png.png",
                      "Bread Slice",
                    ),
                    _ingredientBox(
                      "https://static.vecteezy.com/system/resources/previews/048/414/732/non_2x/isolated-garlic-on-transparent-background-free-png.png",
                      "Garlic",
                    ),
                    _ingredientBox(
                      "https://static.vecteezy.com/system/resources/thumbnails/046/828/477/small_2x/empty-salt-shaker-isolated-on-transparent-background-png.png",
                      "Salt",
                    ),
                    _ingredientBox(
                      "https://static.vecteezy.com/system/resources/previews/044/813/318/non_2x/bowl-of-chilli-sauce-isolated-on-transparent-background-png.png",
                      "Red sauce",
                    ),
                    _ingredientBox(
                      "https://static.vecteezy.com/system/resources/previews/049/226/179/non_2x/olive-oil-being-poured-into-a-small-dish-png.png",
                      "Olive oil",
                    ),
                    _ingredientBox(
                      "https://static.vecteezy.com/system/resources/previews/041/290/268/non_2x/ai-generated-a-pile-of-green-beans-isolated-on-transparent-background-png.png",
                      "Green beans",
                    ),
                    _ingredientBox(
                      "https://static.vecteezy.com/system/resources/previews/048/740/944/non_2x/fresh-brown-rye-bread-isolated-against-a-transparent-background-png.png",
                      "Brown Bread",
                    ),
                    _ingredientBox(
                      "https://static.vecteezy.com/system/resources/thumbnails/024/625/007/small_2x/green-lettuce-with-beautiful-juicy-greens-with-no-background-high-quality-photo-png.png",
                      "Lettuce",
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoItem(IconData icon, Color color, String value, String label) {
    return Column(
      children: [
        Icon(icon, color: color, size: 28),
        const SizedBox(height: 6),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 12),
        ),
      ],
    );
  }

  Widget _ingredientBox(String imageUrl, String name) {
    return Container(
      decoration: BoxDecoration(
                    color: const Color.fromARGB(67, 137, 89, 0),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (imageUrl.isNotEmpty)
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                imageUrl,
                width: 45,
                height: 45,
                fit: BoxFit.contain,
              ),
            ),
          const SizedBox(height: 8),
          Text(
            name,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
