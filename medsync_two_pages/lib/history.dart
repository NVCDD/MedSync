// history.dart

import 'package:flutter/material.dart';
import 'home.dart';

// page 2: history of every dose taken
class History extends StatelessWidget {
  final List<String> log;
  final int score;

  const History(this.log, this.score, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      appBar: bar('History'),
      body: SingleChildScrollView(
        child: Column(children: [
          scoreCard(score),
          const Text(
            'Doses Taken',
            style: TextStyle(fontSize: 22.0, fontWeight: FontWeight.bold),
          ),
          Column(
            children: log
                .map<Widget>((String s) => box(Row(children: [
                      const Icon(Icons.check_circle, color: Colors.green),
                      const SizedBox(width: 12.0),
                      Text(s),
                    ])))
                .toList(),
          ),
        ]),
      ),
    );
  }
}
