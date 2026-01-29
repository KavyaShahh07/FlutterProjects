import 'dart:convert';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class MyFetchApiCarts extends StatefulWidget {
  const MyFetchApiCarts({super.key});

  @override
  State<MyFetchApiCarts> createState() => _MyFetchApiCartsState();
}

class _MyFetchApiCartsState extends State<MyFetchApiCarts> {
  List<dynamic> carts = [];

  Future<void> fetchCarts() async {
    var response = await http.get(Uri.parse("https://dummyjson.com/carts"));

    if (response.statusCode == 200) {
      var data = jsonDecode(response.body);
      setState(() {
        carts = data["carts"];
      });
    }
  }

  @override
  void initState() {
    super.initState();
    fetchCarts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: carts.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: carts.length,
              itemBuilder: (context, index) {
                var cart = carts[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(25),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(25),
                          border: Border.all(
                              color: Colors.white.withOpacity(0.3), width: 1),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15),
                              blurRadius: 12,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Cart ID: ${cart["id"]}",
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black87,
                                  ),
                                ),
                                Text(
                                  "User: ${cart["userId"]}",
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey[700],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            // Totals
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 6, horizontal: 12),
                                  decoration: BoxDecoration(
                                    color: Colors.greenAccent[400],
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    "Total: \$${cart["total"]}",
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 6, horizontal: 12),
                                  decoration: BoxDecoration(
                                    color: Colors.redAccent[400],
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    "Discount: \$${cart["discountedTotal"]}",
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Text(
                              "${cart["totalProducts"]} Products • ${cart["totalQuantity"]} Items",
                              style: TextStyle(
                                  fontSize: 13, color: Colors.grey[800]),
                            ),
                            const Divider(
                              height: 25,
                              thickness: 1,
                              color: Colors.white30,
                            ),
                            // Products
                            Column(
                              children: List.generate(
                                cart["products"].length,
                                (pIndex) {
                                  var product = cart["products"][pIndex];
                                  return Container(
                                    margin:
                                        const EdgeInsets.symmetric(vertical: 8),
                                    padding: const EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      color: Colors.white.withOpacity(0.15),
                                      borderRadius: BorderRadius.circular(18),
                                    ),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        // Product Image
                                        ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(12),
                                          child: Image.network(
                                            product["thumbnail"],
                                            width: 80,
                                            height: 80,
                                            fit: BoxFit.cover,
                                            errorBuilder:
                                                (context, error, stackTrace) {
                                              return const Icon(
                                                Icons.image,
                                                size: 50,
                                                color: Colors.grey,
                                              );
                                            },
                                          ),
                                        ),
                                        const SizedBox(width: 14),
                                        // Product Details
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                product["title"],
                                                style: const TextStyle(
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.bold,
                                                  color: Colors.black87,
                                                ),
                                              ),
                                              const SizedBox(height: 4),
                                              Text(
                                                "Price: \$${product["price"]}  |  Qty: ${product["quantity"]}",
                                                style: TextStyle(
                                                    fontSize: 13,
                                                    color: Colors.grey[800]),
                                              ),
                                              const SizedBox(height: 2),
                                              Text(
                                                "Total: \$${product["total"]}  |  After Discount: \$${product["discountedPrice"]}",
                                                style: TextStyle(
                                                    fontSize: 12,
                                                    color: Colors.grey[700]),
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
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
