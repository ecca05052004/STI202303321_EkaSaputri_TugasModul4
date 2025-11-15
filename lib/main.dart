import 'package:flutter/material.dart';
import 'prefs_demo.dart';
import 'file_demo.dart';
import 'task_sqflite_page.dart';
import 'task_floor_page.dart';

void main() => runApp(const DataPlaygroundApp());

class DataPlaygroundApp extends StatelessWidget {
  const DataPlaygroundApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Data Playground',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xfff8f1ff), // soft pastel lilac
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xffd8c4ff), // ungu pastel
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: Color(0xfff3eaff),
          selectedItemColor: Color(0xff8a4fff), // ungu pastel lebih gelap
          unselectedItemColor: Colors.black54,
          selectedIconTheme: IconThemeData(size: 28),
        ),
      ),
      home: const HomeTabs(),
    );
  }
}

class HomeTabs extends StatefulWidget {
  const HomeTabs({super.key});
  @override
  State<HomeTabs> createState() => _HomeTabsState();
}

class _HomeTabsState extends State<HomeTabs> {
  int _currentIndex = 0;

  final _pages = const [
    PrefsDemoPage(),
    FileDemoPage(),
    TaskSqflitePage(),
    TaskFloorPage(),
    Placeholder(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          _getTitle(),
          style: const TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),

      body: _pages[_currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        onTap: (i) => setState(() => _currentIndex = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.save_alt), label: "Prefs"),
          BottomNavigationBarItem(icon: Icon(Icons.folder), label: "File"),
          BottomNavigationBarItem(icon: Icon(Icons.list_alt), label: "DB"),
          BottomNavigationBarItem(icon: Icon(Icons.cloud), label: "API"),
        ],
      ),
    );
  }

  String _getTitle() {
    switch (_currentIndex) {
      case 0:
        return "Shared Preferences";
      case 1:
        return "File Storage";
      case 2:
        return "SQLite";
      case 3:
        return "Floor DB";
      default:
        return "API Demo";
    }
  }
}
