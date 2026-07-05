import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'screens/notes_list_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp();

  runApp(const NotesManagementApp());
}

class NotesManagementApp extends StatelessWidget {
  const NotesManagementApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Notes Management App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.teal.shade50,
      ),
      home: const NotesListScreen(),
    );
  }
}