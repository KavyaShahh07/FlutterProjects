import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class MyFetchAppComments extends StatefulWidget {
  const MyFetchAppComments({super.key});

  @override
  State<MyFetchAppComments> createState() => _MyFetchAppCommentsState();
}

class _MyFetchAppCommentsState extends State<MyFetchAppComments> {
  List<dynamic> commentList = [];

  Future<void> fetchAllComments() async {
    try {
      var response = await http.get(Uri.parse("https://dummyjson.com/comments"));
      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        setState(() {
          commentList = data["comments"];
        });
      }
    } catch (e) {
      debugPrint("Error fetching comments: $e");
    }
  }

  @override
  void initState() {
    super.initState();
    fetchAllComments();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Comments",
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1,color: Colors.white),
        ),
        backgroundColor: const Color(0xFF2193b0),
        elevation: 6,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF2193b0), Color(0xFF6dd5ed)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: commentList.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: ListView.builder(
                itemCount: commentList.length,
                itemBuilder: (context, index) {
                  var comment = commentList[index];
                  var user = comment["user"];
                  String initials =
                      user["username"].substring(0, 2).toUpperCase();

                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    shadowColor: Colors.grey.shade300,
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                         
                          Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: const LinearGradient(
                                colors: [Color(0xFF36D1DC), Color(0xFF5B86E5)],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black26.withOpacity(0.2),
                                  blurRadius: 6,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              initials,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),

                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  comment["body"],
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 15,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Row(
                                  children: [
                                    const Icon(Icons.person, size: 16, color: Colors.grey),
                                    const SizedBox(width: 4),
                                    Text(
                                      "${user["username"]} (${user["fullName"]})",
                                      style: const TextStyle(
                                          color: Colors.grey, fontSize: 13),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    const Icon(Icons.post_add, size: 16, color: Colors.grey),
                                    const SizedBox(width: 4),
                                    Text(
                                      "Post ID: ${comment["postId"]}",
                                      style: const TextStyle(
                                          color: Colors.grey, fontSize: 13),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                      
                        Column(
                            children: [
                              const Icon(Icons.thumb_up, color: Colors.blue, size: 20),
                              const SizedBox(height: 4),
                              Text(
                                "${comment["likes"]}",
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold),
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
