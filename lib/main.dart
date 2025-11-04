import 'package:flutter/material.dart';
import 'package:flutter_application_14_addgoals/HiveServices.dart';
import 'package:flutter_application_14_addgoals/SplashScreen.dart';
import 'package:flutter_application_14_addgoals/goal_modle.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(GoalModleAdapter());
  await Hive.openBox<GoalModle>(Hiveservices.boxName);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: Splashscreen());
  }
}
