import 'package:flutter/material.dart';

class DirectionsCheckScreen extends StatefulWidget {
  const DirectionsCheckScreen({super.key});

  @override
  State<DirectionsCheckScreen> createState() => _DirectionsCheckScreenState();
}

class _DirectionsCheckScreenState extends State<DirectionsCheckScreen> {
  List<bool> stepChecked = [false, false, false, false, false];

  final List<String> steps = [
    "Chop eggs",
    "Mix mayonnaise, lemon juice, mustard, salt and pepper in medium bowl",
    "Add chopped eggs, celery and green onions; mix well",
    "Refrigerate, covered to blend flavors",
    "Serve on wheat bread with lettuce leaves",
  ];

  Widget _stepItem(
    int index,
    String stepText,
    bool value,
    void Function(bool?)? onChanged,
  ) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 16),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF3A2418),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Step number box
          Container(
            height: 30,
            width: 30,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.orange[700],
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              "${index + 1}",
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(width: 12),

          // Step text
          Expanded(
            child: Text(
              stepText,
              style: const TextStyle(color: Colors.white, fontSize: 15),
            ),
          ),

          // Checkbox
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
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: Stack(
                  alignment: Alignment.bottomLeft,
                  children: [
                    Image.network(
                      "https://media.istockphoto.com/id/183055905/photo/turkey-club-sandwich-and-fries.jpg?s=612x612&w=0&k=20&c=VW8_dXM6OpkwTn62C4w2DxNkNgl3rchAJHN-RQxaZKY=",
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

            const SizedBox(height: 20),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Directions",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "Follow these steps to cook this recipe",
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            for (int i = 0; i < steps.length; i++)
              _stepItem(i, steps[i], stepChecked[i], (value) {
                setState(() {
                  stepChecked[i] = value!;
                });
              }),

            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              child: Row(
                children: [
                  Container(
                    height: 50,
                    width: 50,
                    decoration: BoxDecoration(
                      color: const Color(0xFF3A2418),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25), // pill shape
                        ),
                      ),
                      onPressed: () {
                        final completedSteps = steps
                            .asMap()
                            .entries
                            .where((entry) => stepChecked[entry.key])
                            .map((entry) => entry.value)
                            .toList();

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              completedSteps.isNotEmpty
                                  ? "Completed: ${completedSteps.join(", ")}"
                                  : "No steps completed yet!", // handle empty case
                              style: const TextStyle(color: Colors.white),
                            ),
                            backgroundColor: Colors.brown,
                          ),
                        );
                      },

                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Finish",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(width: 6),
                          Icon(
                            Icons.arrow_forward,
                            color: Colors.white,
                            size: 18,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
