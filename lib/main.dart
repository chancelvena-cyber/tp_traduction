import 'package:advicely/pages/conseil_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

/// Root widget for the application used by tests and the real app.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'AdviceLy', home: ConseilPage());
  }
}
