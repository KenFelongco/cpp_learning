import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'app.dart';
import 'core/storage/hive_boxes.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Initialize Hive local storage
  await Hive.initFlutter();

  // Open required Hive boxes
  await Hive.openBox(HiveBoxes.userBox);
  await Hive.openBox(HiveBoxes.contentBox);
  await Hive.openBox(HiveBoxes.lessonProgressBox);
  await Hive.openBox(HiveBoxes.quizAttemptBox);
  await Hive.openBox(HiveBoxes.challengeAttemptBox);
  await Hive.openBox(HiveBoxes.syncQueueBox);
  await Hive.openBox(HiveBoxes.settingsBox);

  // Run the Flutter app
  runApp(const CppQuestApp());
}