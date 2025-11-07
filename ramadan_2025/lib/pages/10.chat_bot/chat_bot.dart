import 'package:flutter/material.dart';
import 'package:chat_bubbles/chat_bubbles.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class IslamicChatBot extends StatefulWidget {
  @override
  _IslamicChatBotState createState() => _IslamicChatBotState();
}

class _IslamicChatBotState extends State<IslamicChatBot> {
  final TextEditingController _controller = TextEditingController();
  List<Map<String, String>> messages = [];
  bool _isBotTyping = false;
  bool _showSuggestedQuestions = true;

  final List<String> suggestedQuestions = [
    "ঈমানের ছয়টি স্তম্ভ কী কী?",
    "রোজা ভঙ্গের কারণসমূহ কী কী?",
    "যাকাত দেওয়ার নিয়ম ও উপকারিতা কী?",
    "সাহরি ও ইফতারের সুন্নতসমূহ কী কী?",
    "What are the pillars of Islam?"
  ];

  Future<String> getResponse(String question) async {
    const String apiKey = 'AIzaSyB4gchP7t0qOOlh1MmQbPfnuOCZQc5aQr4';
    final Uri url = Uri.parse(
      'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent?key=$apiKey',
    );

    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          "contents": [
            {
              "parts": [
                {
                  "text": "Answer questions only from authentic Islamic sources like the Quran and Hadith. Do not answer topics unrelated to Islam. If you don't know the answer, say 'I don't know based on Islamic sources.'"
                },
                {"text": question}
              ]
            }
          ]
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['candidates'][0]['content']['parts'][0]['text']?.trim() ?? "No response received.";
      } else {
        return "Error: ${jsonDecode(response.body)['error']['message']}";
      }
    } catch (e) {
      return "An error occurred: $e";
    }
  }

  void sendMessage([String? question]) async {
    final text = question ?? _controller.text.trim();
    if (text.isEmpty) return;

    setState(() {
      messages.add({"sender": "user", "text": text});
      _controller.clear();
      _isBotTyping = true;
      _showSuggestedQuestions = false;
    });

    final answer = await getResponse(text);

    setState(() {
      _isBotTyping = false;
      messages.add({"sender": "bot", "text": answer});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assest/images/jikir_backgroud.png"),
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: const Text('Islamic ChatBot', style: TextStyle(color: Colors.white)),
          backgroundColor: Color(0xFF2ea197),
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: Column(
          children: [
            if (_showSuggestedQuestions)
              Container(
                padding: EdgeInsets.all(8),
                child: Wrap(
                  spacing: 8,
                  children: suggestedQuestions.map((question) {
                    return ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.teal,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () => sendMessage(question),
                      child: Text(question),
                    );
                  }).toList(),
                ),
              ),
            Expanded(
              child: ListView.builder(
                itemCount: messages.length + (_isBotTyping ? 1 : 0),
                itemBuilder: (context, index) {
                  if (_isBotTyping && index == messages.length) {
                    return const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      child: Row(
                        children: [
                          CircularProgressIndicator(),
                          SizedBox(width: 8),
                          Text("Bot is typing...", style: TextStyle(color: Colors.white)),
                        ],
                      ),
                    );
                  }

                  final msg = messages[index];
                  return BubbleSpecialThree(
                    text: msg['text']!,
                    isSender: msg['sender'] == 'user',
                    color: msg['sender'] == 'user' ? Colors.blue : Colors.green,
                    tail: true,
                    textStyle: const TextStyle(color: Colors.white),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      decoration: const InputDecoration(
                        hintText: 'Ask something about Islam...',
                        border: OutlineInputBorder(),
                      ),
                      onSubmitted: (_) => sendMessage(),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.send, color: Colors.white),
                    onPressed: sendMessage,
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