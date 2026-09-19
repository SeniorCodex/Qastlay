import 'dart:convert';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class Message extends StatefulWidget {
  const Message({super.key});

  @override
  State<Message> createState() => _MessageState();
}

class _MessageState extends State<Message> {
  String title = '';
  String body = '';
  Map<String, dynamic> dataPayload = {};

  @override
  void initState() {
    super.initState();
    // Optionally initialize your data payload
    dataPayload = {};
  }

  @override
  Widget build(BuildContext context) {
    final data = ModalRoute.of(context)!.settings.arguments;

    if (data is RemoteMessage) {
      title = data.notification?.title ?? 'No Title';
      body = data.notification?.body ?? 'No Body';
      dataPayload = data.data;
    } else if (data is NotificationResponse) {
      final decodedPayload = jsonDecode(data.payload!);
      title = decodedPayload['title'] ?? 'No Title';
      body = decodedPayload['body'] ?? 'No Body';
      dataPayload = decodedPayload['data'] ?? {};
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Your Message"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Text(
              body,
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 16),
            Text(
              dataPayload.isNotEmpty ? jsonEncode(dataPayload) : 'No Data Payload',
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}