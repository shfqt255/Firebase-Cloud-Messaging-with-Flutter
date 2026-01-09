import 'package:flutter/material.dart';

class NotificationDetails  extends StatelessWidget{
  final String title;
  final String body;
  const NotificationDetails({
    required this.title,
    required this.body,
    super.key,});

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: Text('Notification Details'),
        centerTitle: true,
        backgroundColor: Colors.lightBlue,
        foregroundColor: Colors.white,
      ),
      body: Column(
        mainAxisAlignment: .start,
        children: [
          Text(title, style:TextStyle(fontWeight: .bold) ,),
          Text(body)
        ],
      ),

    );
  }
}