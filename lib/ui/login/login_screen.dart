import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("hello")),
      body: Center(
        child: Column(
          children: [
            FilledButton(onPressed: () {}, child: Text("search")),
            ElevatedButton(onPressed: () {}, child: Text("search")),
            TextButton(onPressed: () {}, child: Text("login")),
            const CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
}
