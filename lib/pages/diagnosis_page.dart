import 'package:flutter/material.dart';
import '../models/diagnosis_result.dart';
import '../pages/result_page.dart';
import '../services/phishing_checker.dart';
import '../services/history_service.dart';

class DiagnosisPage extends StatefulWidget {
  const DiagnosisPage({super.key});

  @override
  State<DiagnosisPage> createState() => _DiagnosisPageState();
}

class _DiagnosisPageState extends State<DiagnosisPage> {
  final urlController = TextEditingController();
  final senderController = TextEditingController();
  final subjectController = TextEditingController();
  final bodyController = TextEditingController();
  final attachmentController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("危険度診断"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: urlController,
              decoration: const InputDecoration(
                labelText: "URL",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: senderController,
              decoration: const InputDecoration(
                labelText: "送信者メールアドレス",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: subjectController,
              decoration: const InputDecoration(
                labelText: "件名",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: bodyController,
              maxLines: 5,
              decoration: const InputDecoration(
                labelText: "メール本文",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: attachmentController,
              decoration: const InputDecoration(
                labelText: "添付ファイル名",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () async {
                    DiagnosisResult result = PhishingChecker.analyze(
  url: urlController.text,
  sender: senderController.text,
  subject: subjectController.text,
  body: bodyController.text,
  attachment: attachmentController.text,
);
await HistoryService.save({
  "date": DateTime.now().toString(),
  "score": result.score,
  "level": result.level,
  "url": urlController.text,
});

Navigator.push(
  context,
  MaterialPageRoute(
    builder: (_) => ResultPage(result: result),
  ),
);
                  
                },
                child: const Text(
                  "診断する",
                  style: TextStyle(fontSize: 20),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}