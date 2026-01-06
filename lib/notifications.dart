import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});
  @override
  State<NotificationScreen> createState() => NotificationState();
}

class NotificationState extends State<NotificationScreen> {
  Future<void> firebaseMessage() async {
    // get token
    FirebaseMessaging messaging = FirebaseMessaging.instance;
    String? token = await messaging.getToken();
    print(token);
    // get message
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      final title = message.notification?.title ?? '';
      final body = message.notification?.body ?? '';
      showDialog(
        context: context,
        builder: (context) => AlertDialog(title: Text(title),
        content: Text(body),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold();
  }
}
