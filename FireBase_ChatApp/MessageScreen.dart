import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class Messagescreen extends StatefulWidget {
  final DocumentSnapshot userSnapshot;

  const Messagescreen({super.key, required this.userSnapshot});

  @override
  State<Messagescreen> createState() => _MessagescreenState();
}

class _MessagescreenState extends State<Messagescreen> {
  final TextEditingController _msgController = TextEditingController();

  String get currentUserId => FirebaseAuth.instance.currentUser!.uid;
  String get chatPartnerId => widget.userSnapshot.id;

  String formatTime(Timestamp timestamp) {
    return DateFormat.jm().format(timestamp.toDate());
  }

  Future<void> sendMessage() async {
    String msg = _msgController.text.trim();
    if (msg.isEmpty) return;

    await FirebaseFirestore.instance.collection("messages").add({
      "sender": currentUserId,
      "receiver": chatPartnerId,
      "message": msg,
      "timestamp": FieldValue.serverTimestamp(),
    });

    _msgController.clear();
  }

  Widget buildMessageItem(Map<String, dynamic> msgData) {
    bool isSender = msgData["sender"] == currentUserId;

    return Align(
      alignment: isSender ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: isSender ? Colors.teal : Colors.grey[800],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment:
              isSender ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            Text(
              msgData["message"] ?? "",
              style: const TextStyle(color: Colors.white, fontSize: 16),
            ),
            const SizedBox(height: 4),
            Text(
              msgData["timestamp"] != null
                  ? formatTime(msgData["timestamp"])
                  : "",
              style: const TextStyle(color: Colors.white70, fontSize: 10),
            ),
          ],
        ),
      ),
    );
  }

  Stream<QuerySnapshot> getChatStream() {
    return FirebaseFirestore.instance
        .collection("messages")
        .where("participants", arrayContains: currentUserId)
        .orderBy("timestamp", descending: false)
        .snapshots();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: Text(
          widget.userSnapshot["name"],
          style: const TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection("messages")
                  .where("sender", whereIn: [currentUserId, chatPartnerId])
                  .where("receiver", whereIn: [currentUserId, chatPartnerId])
                  .orderBy("timestamp", descending: false)
                  .snapshots(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                  return const Center(
                    child: Text(
                      "No messages yet...",
                      style: TextStyle(color: Colors.white70),
                    ),
                  );
                }

                final messages = snapshot.data!.docs;

                return ListView.builder(
                  padding: const EdgeInsets.only(top: 8),
                  itemCount: messages.length,
                  itemBuilder: (context, index) {
                    final msgData =
                        messages[index].data() as Map<String, dynamic>;
                    return buildMessageItem(msgData);
                  },
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.all(8),
            color: Colors.grey[900],
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _msgController,
                    decoration: InputDecoration(
                      hintText: "Type your message...",
                      hintStyle: const TextStyle(color: Colors.white54),
                      filled: true,
                      fillColor: Colors.grey[850],
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                    ),
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
                IconButton(
                  onPressed: sendMessage,
                  icon: const Icon(Icons.send, color: Colors.teal, size: 28),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
