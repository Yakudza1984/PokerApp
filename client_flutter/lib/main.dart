import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() => runApp(const PokerApp());

class PokerApp extends StatelessWidget {
  const PokerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Poker App',
      home: PokerHomePage(),
    );
  }
}

class PokerHomePage extends StatelessWidget {
  final String apiUrl = 'http://10.68.1.44:8000/move';

  Future<void> sendMove(String action) async {
    try {
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'action': action}),
      );

      print('Ответ сервера: ${response.body}');
    } catch (e) {
      print('Ошибка при отправке запроса: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Poker Game')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => sendMove('raise'),
          child: const Text('Сделать рейз'),
        ),
      ),
    );
  }
}