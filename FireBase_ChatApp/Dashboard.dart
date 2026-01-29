import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebaseproject/MessageScreen.dart';
import 'package:firebaseproject/login.dart';
import 'package:flutter/material.dart';

class Dashboardscreen extends StatefulWidget {
  final dynamic user;

  const Dashboardscreen({super.key, required this.user});

  @override
  State<Dashboardscreen> createState() => _DashboardscreenState();
}

class _DashboardscreenState extends State<Dashboardscreen> {
  String? username;
  List<DocumentSnapshot>? allusers;
  List<DocumentSnapshot>? filterusers;
  final TextEditingController _searchController = TextEditingController();

  void fetchUserRecord() async {
    var document = await FirebaseFirestore.instance
        .collection("friends")
        .doc(widget.user.uid)
        .get();

    setState(() {
      username = document["name"];
    });
  }

  void searchdata(String keyword) {
    // print("--->keyword${keyword}");
    setState(() {
      if (keyword.isEmpty) {
        filterusers = allusers;
      } else {
        filterusers = allusers!
            .where(
              (user) =>
                  user["name"].toLowerCase().contains(keyword.toLowerCase()),
            )
            .toList();
      }
    });
  }

  @override
  void initState() {
    super.initState();
    fetchUserRecord();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E1E1E),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E1E1E),
        elevation: 0,
        title: Text(
          "Hi, $username",
          style: const TextStyle(
            color: Color(0xFF00FFFF),
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _searchController,
              onChanged: (value) {
                searchdata(value);
              },
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                filled: true,
                fillColor: const Color(0xFF2C2C2C),
                hintText: "Search...",
                hintStyle: TextStyle(color: Colors.grey[500]),
                prefixIcon: const Icon(Icons.search, color: Color(0xFF00FFFF)),
                focusedBorder: OutlineInputBorder(
                  borderSide: const BorderSide(
                    color: Color(0xFF00FFFF),
                    width: 2,
                  ),
                  borderRadius: BorderRadius.circular(15),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey[800]!),
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),

            const SizedBox(height: 20),
            Expanded(
              child: StreamBuilder(
                stream: FirebaseFirestore.instance
                    .collection("friends")
                    .snapshots(),
                builder: (context, snapshot) {
                  if (snapshot.hasData) {
                    allusers = snapshot.data!.docs
                        .where((element) => element.id != widget.user.uid)
                        .toList();

                    filterusers ??= List.from(allusers!);

                    return ListView.builder(
                      itemCount: filterusers!.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 10,
                          ),
                          child: InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => Messagescreen(
                                    userSnapshot: filterusers![index],
                                  ),
                                ),
                              );
                            },
                            child: Card(
                              color: const Color(0xFF2C2C2C),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(20.0),
                                child: Text(
                                  "${filterusers![index]["name"]}",
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  } else {
                    return Center(child: CircularProgressIndicator());
                  }
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.logout),
        onPressed: () {
        
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => MyLoginScreen()),
            
          );
          
        },
      ),
    );
  }
}
