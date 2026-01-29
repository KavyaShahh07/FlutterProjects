import 'dart:convert';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class UsersScreenApp extends StatefulWidget {
  const UsersScreenApp({super.key});

  @override
  State<UsersScreenApp> createState() => _UsersScreenState();
}

class _UsersScreenState extends State<UsersScreenApp> {
  List<dynamic> users = [];
  Map<String, dynamic>? loggedInUser;
  bool isLoadingUsers = false;
  bool isLoggingIn = false;

  // Example login credentials from DummyJSON
  final String username = "kminchelle";
  final String password = "0lelplR";

  // Fetch all users
  Future<void> fetchUsers() async {
    setState(() {
      isLoadingUsers = true;
    });
    try {
      var response = await http.get(Uri.parse("https://dummyjson.com/users"));
      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        setState(() {
          users = data["users"] ?? [];
          isLoadingUsers = false;
        });
      } else {
        setState(() {
          isLoadingUsers = false;
        });
      }
    } catch (e) {
      setState(() {
        isLoadingUsers = false;
      });
      debugPrint("Error fetching users: $e");
    }
  }

  // Login a user
  Future<void> loginUser() async {
    setState(() {
      isLoggingIn = true;
    });

    try {
      var response = await http.post(
        Uri.parse("https://dummyjson.com/auth/login"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "username": username,
          "password": password,
          "expiresInMins": 60,
        }),
      );

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        setState(() {
          loggedInUser = data;
          isLoggingIn = false;
        });
      } else {
        setState(() {
          isLoggingIn = false;
        });
        debugPrint("Login failed: ${response.statusCode}");
      }
    } catch (e) {
      setState(() {
        isLoggingIn = false;
      });
      debugPrint("Error logging in: $e");
    }
  }

  @override
  void initState() {
    super.initState();
    fetchUsers();
    loginUser();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: (isLoadingUsers || isLoggingIn)
          ? const Center(child: CircularProgressIndicator())
          : users.isEmpty
          ? const Center(child: Text("No users found"))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: users.length,
              itemBuilder: (context, index) {
                var user = users[index];

                bool isLoggedIn =
                    loggedInUser != null && loggedInUser!["id"] == user["id"];

                String address = "";
                if (user["address"] != null) {
                  address =
                      "${user["address"]["address"] ?? ""}, ${user["address"]["city"] ?? ""}";
                }

                String company = "";
                if (user["company"] != null) {
                  company = user["company"]["name"] ?? "";
                }

                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(25),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                      child: Container(
                        decoration: BoxDecoration(
                          color: isLoggedIn
                              ? Colors.blue.withOpacity(0.2)
                              : Colors.white.withOpacity(0.25),
                          borderRadius: BorderRadius.circular(25),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.3),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 12,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: ListTile(
                          contentPadding: const EdgeInsets.all(16),
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.network(
                              user["image"] ?? "",
                              width: 60,
                              height: 60,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) =>
                                  const Icon(Icons.broken_image),
                            ),
                          ),
                          title: Text(
                            "${user["firstName"] ?? ""} ${user["lastName"] ?? ""}",
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              color: Colors.black87,
                            ),
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 4),
                              Text("Username: ${user["username"] ?? ""}"),
                              Text("Email: ${user["email"] ?? ""}"),
                              Text("Phone: ${user["phone"] ?? ""}"),
                            ],
                          ),
                          trailing: isLoggedIn
                              ? const Icon(
                                  Icons.verified,
                                  color: Colors.green,
                                  size: 24,
                                )
                              : null,
                          onTap: () {
                            showDialog(
                              context: context,
                              builder: (_) => Dialog(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(20),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          ClipRRect(
                                            borderRadius: BorderRadius.circular(
                                              12,
                                            ),
                                            child: Image.network(
                                              user["image"] ?? "",
                                              width: 60,
                                              height: 60,
                                              fit: BoxFit.cover,
                                              errorBuilder:
                                                  (
                                                    context,
                                                    error,
                                                    stackTrace,
                                                  ) => const Icon(
                                                    Icons.broken_image,
                                                  ),
                                            ),
                                          ),
                                          const SizedBox(width: 12),
                                          Expanded(
                                            child: Text(
                                              "${user["firstName"] ?? ""} ${user["lastName"] ?? ""}",
                                              style: const TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 18,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 12),
                                      Text(
                                        "Username: ${user["username"] ?? ""}",
                                      ),
                                      Text("Email: ${user["email"] ?? ""}"),
                                      Text("Phone: ${user["phone"] ?? ""}"),
                                      if (address.isNotEmpty)
                                        Text("Address: $address"),
                                      if (company.isNotEmpty)
                                        Text("Company: $company"),
                                      const SizedBox(height: 16),
                                      Align(
                                        alignment: Alignment.centerRight,
                                        child: TextButton(
                                          onPressed: () =>
                                              Navigator.pop(context),
                                          child: const Text("Close"),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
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
