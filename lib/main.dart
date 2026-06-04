import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'core/storage/hive_boxes.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();

  await Hive.openBox(HiveBoxes.userBox);
  await Hive.openBox(HiveBoxes.contentBox);
  await Hive.openBox(HiveBoxes.lessonProgressBox);
  await Hive.openBox(HiveBoxes.quizAttemptBox);
  await Hive.openBox(HiveBoxes.challengeAttemptBox);
  await Hive.openBox(HiveBoxes.syncQueueBox);
  await Hive.openBox(HiveBoxes.settingsBox);

  runApp(const CppQuestApp());
}

class CppQuestApp extends StatelessWidget {
  const CppQuestApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'C++ Quest',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        useMaterial3: true,
      ),
      home: const FoundationCheckScreen(),
    );
  }
}

class FoundationCheckScreen extends StatelessWidget {
  const FoundationCheckScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final openedBoxes = [
      HiveBoxes.userBox,
      HiveBoxes.contentBox,
      HiveBoxes.lessonProgressBox,
      HiveBoxes.quizAttemptBox,
      HiveBoxes.challengeAttemptBox,
      HiveBoxes.syncQueueBox,
      HiveBoxes.settingsBox,
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('C++ Quest Foundation'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Phase 0 is running.',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          const Text(
            'Hive local storage has been initialized successfully.',
          ),
          const SizedBox(height: 24),
          const Text(
            'Opened Hive Boxes:',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          for (final box in openedBoxes)
            ListTile(
              leading: const Icon(Icons.check_circle),
              title: Text(box),
            ),
        ],
      ),
    );
  }
}