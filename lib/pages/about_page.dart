import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("このアプリについて"),
      ),
      body: const Padding(
        padding: EdgeInsets.all(20),
        child: Text(
          "PhishGuardは、URLやメールを診断し、フィッシング詐欺の危険性を判定する学習・支援アプリです。",
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}