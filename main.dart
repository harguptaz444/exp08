import 'package:flutter/material.dart';

void main() => runApp(MessageToggleApp());

class MessageToggleApp extends StatelessWidget {
  const MessageToggleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Message Toggle',

      home: MessageToggleHome(),

      debugShowCheckedModeBanner: false,
    );
  }
}

class MessageToggleHome extends StatefulWidget {
  const MessageToggleHome({super.key});

  @override
  _MessageToggleHomeState createState() => _MessageToggleHomeState();
}

class _MessageToggleHomeState extends State<MessageToggleHome> {
  bool _showHello = true; // Toggle flag

  void _toggleMessage() {
    setState(() {
      _showHello = !_showHello;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Message Toggle App'), centerTitle: true),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              _showHello
                  ? 'RV College of Engineering!'
                  : 'Go Change the World!',
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _toggleMessage,
              child: Text('Toggle Message'),
            ),
          ],
        ),
      ),
    );
  }
}