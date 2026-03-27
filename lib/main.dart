import 'package:flutter/material.dart';
import 'screens/download_screen.dart'; // Note the updated import path

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Attractive Downloader',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
        fontFamily: 'Roboto', // Default clean font
      ),
      home: const DownloadScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
