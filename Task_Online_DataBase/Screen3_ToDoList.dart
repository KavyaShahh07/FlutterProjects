import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class MyFetchAppToDoListt extends StatefulWidget {
  const MyFetchAppToDoListt({super.key});

  @override
  State<MyFetchAppToDoListt> createState() => _MyFetchAppToDoList();
}

class _MyFetchAppToDoList extends State<MyFetchAppToDoListt> {
  List<dynamic> todolist = [];

  Future<void> fetchAllRecord() async {
    try {
      var response = await http.get(
        Uri.parse("https://jsonplaceholder.typicode.com/todos"),
      );
      if (response.statusCode == 200) {
        setState(() {
          todolist = jsonDecode(response.body);
        });
      }
    } catch (e) {
      debugPrint("Error fetching todos: $e");
    }
  }

  @override
  void initState() {
    super.initState();
    fetchAllRecord();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      body: todolist.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: ListView.builder(
                itemCount: todolist.length,
                itemBuilder: (context, index) {
                  final todo = todolist[index];

                  return Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16)),
                    shadowColor: Colors.grey.shade300,
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // ===== Header: User ID & Todo ID =====
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  const Icon(Icons.person, size: 16, color: Colors.grey),
                                  const SizedBox(width: 4),
                                  Text(
                                    "User ${todo["userId"]}",
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold),
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  const Icon(Icons.confirmation_number, size: 16, color: Colors.grey),
                                  const SizedBox(width: 4),
                                  Text(
                                    "ID: ${todo["id"]}",
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          // ===== Title =====
                          Text(
                            todo["title"],
                            style: const TextStyle(
                                fontSize: 16, fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(height: 12),
                          // ===== Status Badge =====
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 6),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  gradient: LinearGradient(
                                    colors: todo["completed"]
                                        ? [Colors.green.shade400, Colors.green.shade200]
                                        : [Colors.red.shade400, Colors.red.shade200],
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black26.withOpacity(0.1),
                                      blurRadius: 4,
                                      offset: const Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  children: [
                                    Icon(
                                      todo["completed"]
                                          ? Icons.check_circle
                                          : Icons.cancel,
                                      size: 16,
                                      color: Colors.white,
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      todo["completed"] ? "Completed" : "Pending",
                                      style: const TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
    );
  }
}
