import 'package:flutter/material.dart';

import 'screens/home_screen.dart';

void main() => runApp(const BookShelfApp());

class BookShelfApp extends StatelessWidget {
  const BookShelfApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'BookShelf',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
          useMaterial3: true,
        ),
        home: const HomeScreen(),
      );
}
