import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/message.dart';

class MessagePage extends StatefulWidget {
  @override
  _MessagePageState createState() => _MessagePageState();
}

class _MessagePageState extends State<MessagePage> {
  final TextEditingController _controller = TextEditingController();

  void _send() async {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    await ApiService.sendMessage(Message(text: text));
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Chat App")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                hintText: "Введите сообщение",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),
            ElevatedButton(onPressed: _send, child: Text("Send")),
          ],
        ),
      ),
    );
  }
}
