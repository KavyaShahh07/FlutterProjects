import 'dart:convert';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class QuotesScreenApp extends StatefulWidget {
  const QuotesScreenApp({super.key});

  @override
  State<QuotesScreenApp> createState() => _QuotesScreenState();
}

class _QuotesScreenState extends State<QuotesScreenApp> {
  List<dynamic> quotes = [];

  Future<void> fetchQuotes() async {
    var response = await http.get(Uri.parse("https://dummyjson.com/quotes"));

    if (response.statusCode == 200) {
      var data = jsonDecode(response.body);
      setState(() {
        quotes = data["quotes"];
      });
    }
  }

  @override
  void initState() {
    super.initState();
    fetchQuotes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: Text("Quotes", style: TextStyle(color: Colors.white)),

        backgroundColor: Colors.blueAccent,
      ),
      body: quotes.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: quotes.length,
              itemBuilder: (context, index) {
                var quote = quotes[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.25),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.3),
                            width: 1,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 12,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "“${quote["quote"]}”",
                              style: TextStyle(
                                fontSize: 18,
                                fontStyle: FontStyle.italic,
                                color: Colors.grey[900],
                                height: 1.5,
                              ),
                            ),
                            const SizedBox(height: 12),
                            // Author
                            Align(
                              alignment: Alignment.centerRight,
                              child: Text(
                                "- ${quote["author"]}",
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.blueGrey[700],
                                ),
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
