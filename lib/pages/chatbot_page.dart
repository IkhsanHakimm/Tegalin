import 'package:capstone/services/session_service.dart';
import 'package:flutter/material.dart';
import 'package:capstone/services/chatbot_service.dart'; // Import service

class ChatbotPage extends StatefulWidget {
  const ChatbotPage({super.key});

  @override
  _ChatbotPageState createState() => _ChatbotPageState();
}

class _ChatbotPageState extends State<ChatbotPage> {
  final TextEditingController _messageController = TextEditingController();
  late ChatbotService _chatbotService;
  final SessionService _sessionService = SessionService();
  String _username = '';

  final List<Map<String, String>> _messages = [];

  @override
  void initState() {
    super.initState();
    // Inisialisasi ChatbotService dengan baseUrl
    _chatbotService = ChatbotService(baseUrl: 'https://013d-182-2-47-118.ngrok-free.app'); 
    _loadUsername();
  }

   // Fungsi untuk mengambil username dari session
  Future<void> _loadUsername() async {
    final userData = await _sessionService.getUser();
    setState(() {
      _username = userData['username'] ?? 'Guest';
    });
  }

  Future<void> _sendMessage() async {
    final userMessage = _messageController.text;

    if (userMessage.isNotEmpty) {
      setState(() {
        _messages.add({'user': userMessage});
      });

      _messageController.clear();

      final response = await _chatbotService.sendMessage(userMessage);

      setState(() {
        _messages.add({'bot': response});
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Pesan tidak boleh kosong.')),
      );
    }
  }

  Widget _buildMessageBubble(String message, bool isUser) {
    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 5),
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isUser ? Colors.blue[300] : Colors.grey[300],
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(isUser ? 12 : 0),
            topRight: Radius.circular(isUser ? 0 : 12),
            bottomLeft: Radius.circular(12),
            bottomRight: Radius.circular(12),
          ),
        ),
        child: Text(
          message,
          style: TextStyle(
            color: isUser ? Colors.white : Colors.black87,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            SizedBox(height: 50),
            Text(
              'Hai, $_username',
              style: TextStyle(
                fontSize: 24,
                color: Color.fromRGBO(0, 56, 197, 1),
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 30),
            Expanded(
              child: SingleChildScrollView(
                reverse: true,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: _messages.map((message) {
                    final isUser = message.containsKey('user');
                    return _buildMessageBubble(
                      message[isUser ? 'user' : 'bot']!,
                      isUser,
                    );
                  }).toList(),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _messageController,
                      decoration: InputDecoration(
                        hintText: 'Tanyakan sesuatu',
                        filled: true,
                        fillColor: Colors.grey[300],
                        contentPadding:
                            EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(25),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 8),
                  FloatingActionButton(
                    backgroundColor: Color.fromRGBO(0, 56, 197, 1),
                    onPressed: _sendMessage,
                    child: Icon(Icons.send, color: Colors.white,),
                    mini: true,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
