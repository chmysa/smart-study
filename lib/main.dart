import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:stydymaster/screens/loginpage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const StudyMasterApp());
}

class StudyMasterApp extends StatelessWidget {
  const StudyMasterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'StudyMaster',
      debugShowCheckedModeBanner: false,
      home: LoginScreen(),
    );
  }
}
