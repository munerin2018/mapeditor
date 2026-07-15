// =============================================================
// main.dart
// アプリの入口です。テーマ（色）を決めて、エディタ画面を表示します。
// =============================================================

import 'package:flutter/material.dart';

import 'app/editor_screen.dart';

void main() {
  runApp(const MapEditorApp());
}

class MapEditorApp extends StatelessWidget {
  const MapEditorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'マップエディタ',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
      ),
      home: const EditorScreen(),
    );
  }
}
