import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:push_notification/notification_details.dart';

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
    print('Token $token');
    // get message
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      final title = message.notification?.title ?? '';
      final body = message.notification?.body ?? '';
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(title),
          content: Text(body),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        NotificationDetails(title: title, body: body),
                  ),
                );
              },
              child: Text('View'),
            ),
          ],
        ),
      );
    });
    FirebaseMessaging.instance.getInitialMessage().then((msg) {
      if (msg != null) {
        final title = msg.notification?.title ?? '';
        final body = msg.notification?.body ?? '';
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => NotificationDetails(title: title, body: body),
          ),
        );
      }
    });
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      final title = message.notification?.title ?? '';
      final body = message.notification?.body ?? '';
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => NotificationDetails(title: title, body: body),
        ),
      );
    });
  }

  @override
  void initState() {
    super.initState();
    firebaseMessage();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold();
  }
}
