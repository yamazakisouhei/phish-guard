import 'package:flutter/material.dart';
import '../models/diagnosis_result.dart';

class ResultPage extends StatelessWidget {
  final DiagnosisResult result;

  const ResultPage({
    super.key,
    required this.result,
  });

  @override
  Widget build(BuildContext context) {
    Color levelColor;

    switch (result.level) {
      case "非常に危険":
        levelColor = Colors.red;
        break;
      case "危険":
        levelColor = Colors.orange;
        break;
      case "注意":
        levelColor = Colors.amber;
        break;
      default:
        levelColor = Colors.green;
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("診断結果"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            Center(
              child: Column(
                children: [
                  Icon(
                    Icons.shield,
                    size: 80,
                    color: levelColor,
                  ),

                  const SizedBox(height: 10),

                  Text(
                    "${result.score} 点",
                    style: TextStyle(
                      fontSize: 42,
                      fontWeight: FontWeight.bold,
                      color: levelColor,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    result.level,
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: levelColor,
                    ),
                  ),

                  const SizedBox(height: 20),

                  LinearProgressIndicator(
                    value: result.score / 100,
                    minHeight: 12,
                    color: levelColor,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              "危険な理由",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            ...result.reasons.map(
              (e) => ListTile(
                leading: const Icon(Icons.warning),
                title: Text(e),
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              "対策",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            ...result.advice.map(
              (e) => ListTile(
                leading: const Icon(Icons.check_circle),
                title: Text(e),
              ),
            ),
          ],
        ),
      ),
    );
  }
}