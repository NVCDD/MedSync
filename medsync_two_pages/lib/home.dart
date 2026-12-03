import 'package:flutter/material.dart';
import 'history.dart';

void main() => runApp(const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MedSync',
      home: Home(),
    ));

const b = TextStyle(fontSize: 18, fontWeight: FontWeight.bold);

AppBar bar(String t) => AppBar(
      title: Text(t),
      centerTitle: true,
      backgroundColor: Colors.blue,
      foregroundColor: Colors.white,
    );

Widget box(Widget child, [Color c = Colors.white]) => Container(
      margin: const EdgeInsets.all(8),
      padding: const EdgeInsets.all(12),
      color: c,
      width: double.infinity,
      child: child,
    );

Widget scoreCard(int score) => box(Column(children: [
      const Text('Your Adherence Score', style: TextStyle(fontSize: 18)),
      Text('$score%',
          style: const TextStyle(
              fontSize: 50, fontWeight: FontWeight.bold, color: Colors.blue)),
      Text(score >= 90 ? 'Excellent! Keep up the great work.' : 'Good job!'),
    ]));

class Medication {
  String name, instruction, time, status;
  int pills;

  Medication(this.name, this.instruction, this.time, this.status, this.pills);
}

class Home extends StatefulWidget {
  const Home({Key? key}) : super(key: key);

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  bool showRefill = true;
  int dosesTaken = 47, dosesTotal = 50;

  List<String> history = [
    'Lisinopril 10mg - 10:00 PM',
    'Vitamin D3 1000 IU - 12:00 PM'
  ];

  List<Medication> meds = [
    Medication(
        'Metformin 500mg', 'Take with breakfast', '8:00 AM', 'Upcoming', 5),
    Medication('Lisinopril 10mg', 'Take at bedtime', '10:00 PM', 'Taken', 20),
    Medication('Vitamin D3 1000 IU', 'Take daily', '12:00 PM', 'Taken', 30),
  ];

  Widget medCard(Medication m) {
    bool taken = m.status == 'Taken';

    return box(Row(children: [
      const Icon(Icons.medication, size: 40, color: Colors.blue),
      const SizedBox(width: 12),
      Expanded(
          child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(m.name, style: b),
          Text(m.instruction),
          Text(m.status,
              style: TextStyle(
                  color: taken ? Colors.green : Colors.orange,
                  fontWeight: FontWeight.bold)),
        ],
      )),
      Text(m.time),
      IconButton(
        icon: Icon(
          taken ? Icons.check_circle : Icons.circle_outlined,
          color: taken ? Colors.green : Colors.grey,
        ),
        onPressed: () {
          setState(() {
            if (!taken) {
              m.status = 'Taken';
              m.pills--;
              dosesTaken++;
              history.add('${m.name} - ${m.time}');
            } else {
              m.status = 'Upcoming';
              m.pills++;
              dosesTaken--;
              history.remove('${m.name} - ${m.time}');
            }
          });
        },
      ),
    ]));
  }

  @override
  Widget build(BuildContext context) {
    int score = dosesTaken * 100 ~/ dosesTotal;
    Widget refillCard = const SizedBox(height: 10);

    for (Medication m in meds) {
      if (m.pills <= 7 && showRefill) {
        refillCard = box(
            Column(children: [
              const Text('Refill Reminder', style: b),
              Text('Your ${m.name} is running low (${m.pills} left).'),
              Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                ElevatedButton(
                  onPressed: () => setState(() => m.pills = 30),
                  child: const Text('Refill Now'),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () => setState(() => showRefill = false),
                  child: const Text('Remind Me Later'),
                ),
              ]),
            ]),
            Colors.lightBlue.shade50);
        break;
      }
    }

    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      appBar: bar('MedSync'),
      body: SingleChildScrollView(
          child: Column(children: [
        scoreCard(score),
        const Text("Today's Medications",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        Column(children: meds.map(medCard).toList()),
        refillCard,
        ElevatedButton(
          onPressed: () => Navigator.push(context,
              MaterialPageRoute(builder: (_) => History(history, score))),
          child: const Text('View History'),
        ),
      ])),
    );
  }
}
