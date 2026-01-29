import 'package:flutter/material.dart';

class IngredientsCheckScreen extends StatefulWidget {
  const IngredientsCheckScreen({super.key});

  @override
  State<IngredientsCheckScreen> createState() => _IngredientsCheckScreenState();
}

class _IngredientsCheckScreenState extends State<IngredientsCheckScreen> {

  bool chkEgg = false;
  bool chkBread = false;
  bool chkMayo = false;
  bool chkSauce = false;
  bool chkLettuce = false;

  List<String> selectedIngredients = [];

  Widget _ingredientItem(
    String name,
    String qty,
    String imageUrl,
    bool value,
    void Function(bool?)? onChanged,
  ) 
   {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 16),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF3A2418),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            height: 40,
            width: 40,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Image.network(imageUrl, fit: BoxFit.contain),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  qty,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),

          Checkbox(
            value: value,
            activeColor: Colors.orange,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(6),
            ),
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF2A1B14),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(24),
                bottomRight: Radius.circular(24),
              ),
              child: Stack(
                alignment: Alignment.bottomLeft,
                children: [
                  Image.network(
                    "https://b.zmtcdn.com/data/pictures/chains/8/21368138/1723745717feb30162-b037-4adc-8916-d652a58cde74.jpg",
                    height: 240,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),

                  Positioned(
                    top: 40,
                    left: 16,
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                  ),
                  
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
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
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                "Ingredients",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 12),

            _ingredientItem(
              "Boiled Egg",
              "4 pcs",
              "https://static.vecteezy.com/system/resources/previews/047/076/945/non_2x/slice-of-boiled-egg-on-transparent-background-free-png.png",
              chkEgg,
              (value) {
                setState(() {
                  chkEgg = value!;
                  if (chkEgg) {
                    selectedIngredients.add("Boiled Egg");
                  } else {
                    selectedIngredients.remove("Boiled Egg");
                  }
                });
              },
            ),
            _ingredientItem(
              "Bread Slice",
              "8 slices",
              "https://static.vecteezy.com/system/resources/previews/045/904/083/non_2x/slice-of-white-bread-isolated-on-transparent-background-free-png.png",
              chkBread,
              (value) {
                setState(() {
                  chkBread = value!;
                  if (chkBread) {
                    selectedIngredients.add("Bread Slice");
                  } else {
                    selectedIngredients.remove("Bread Slice");
                  }
                });
              },
            ),
            _ingredientItem(
              "Mayonnaise",
              "1/4 tbsp",
              "https://static.vecteezy.com/system/resources/thumbnails/055/208/870/small/white-ceramic-bowl-with-mayonnaise-png.png",
              chkMayo,
              (value) {
                setState(() {
                  chkMayo = value!;
                  if (chkMayo) {
                    selectedIngredients.add("Mayonnaise ");
                  } else {
                    selectedIngredients.remove("Mayonnaise ");
                  }
                });
              },
            ),
            _ingredientItem(
              "Red Sauce",
              "2 tbsp",
              "https://static.vecteezy.com/system/resources/thumbnails/044/813/318/small_2x/bowl-of-chilli-sauce-isolated-on-transparent-background-png.png",
              chkSauce,
              (value) {
                setState(() {
                  chkSauce = value!;
                  if (chkSauce) {
                    selectedIngredients.add("Red Sauce");
                  } else {
                    selectedIngredients.remove("Red Sauce");
                  }
                });
              },
            ),
            _ingredientItem(
              "Lettuce",
              "4 pcs",
              "https://png.pngtree.com/png-vector/20200907/ourmid/pngtree-a-few-green-leaves-of-lettuce-png-image_2338298.jpg",
              chkLettuce,
              (value) {
                setState(() {
                  chkLettuce = value!;
                  if (chkLettuce) {
                    selectedIngredients.add("Lettuce");
                  } else {
                    selectedIngredients.remove("Lettuce");
                  }
                });
              },
            ),

            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          "Selected: ${selectedIngredients.join(", ")}",
                          style: const TextStyle(color: Colors.white),
                        ),
                        backgroundColor: Colors.brown,
                      ),
                    );
                  },
                  child: const Text(
                    "Next",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
