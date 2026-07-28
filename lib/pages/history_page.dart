import 'package:flutter/material.dart';
import '../services/history_service.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  List<Map<String, dynamic>> history = [];

  @override
  void initState() {
    super.initState();
    loadHistory();
  }

  Future<void> loadHistory() async {
    history = await HistoryService.load();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("診断履歴"),
      ),
      body: history.isEmpty
          ? const Center(
              child: Text("履歴はありません"),
            )
          : ListView.builder(
              itemCount: history.length,
              itemBuilder: (context, index) {
                final item = history[index];

                return Card(
                  margin: const EdgeInsets.all(10),
                  child: ListTile(
                    leading: const Icon(Icons.history),
                    title: Text("${item["level"]}（${item["score"]}点）"),
                    subtitle: Text(
                      "${item["url"]}\n${item["date"]}",
                    ),
                  ),
                );
              },
            ),
    );
  }
}