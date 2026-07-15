// =============================================================
// editor_screen.dart
// マップエディタ本体（画面・パレット・編集・書き出し）。
//   ・パレットからタイルを選び、グリッドをタップ/ドラッグで塗る
//   ・全消去、テキストへの書き出し（コピー可能）
// 処理は logic.dart、描画は map_painter.dart に分けています。
// =============================================================

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'logic.dart';
import 'map_painter.dart';
import 'models.dart';

class EditorScreen extends StatefulWidget {
  const EditorScreen({super.key});

  @override
  State<EditorScreen> createState() => _EditorScreenState();
}

class _EditorScreenState extends State<EditorScreen> {
  late List<List<int>> _map;
  int _selected = 1; // 選択中のタイル番号（初期は草）

  @override
  void initState() {
    super.initState();
    _map = emptyMap(MapConfig.rows, MapConfig.cols);
  }

  // タップ/ドラッグ位置のセルを、選択タイルで塗る
  void _paint(Offset local, Size size) {
    final cw = size.width / MapConfig.cols;
    final ch = size.height / MapConfig.rows;
    final c = (local.dx / cw).floor();
    final r = (local.dy / ch).floor();
    if (r < 0 || r >= MapConfig.rows || c < 0 || c >= MapConfig.cols) return;
    if (_map[r][c] == _selected) return; // 変化なしなら再描画しない
    setState(() => _map[r][c] = _selected);
  }

  void _clear() {
    setState(() => _map = emptyMap(MapConfig.rows, MapConfig.cols));
  }

  // テキスト書き出しダイアログ
  void _export() {
    final text = mapToText(_map);
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('マップ（テキスト）'),
        content: SingleChildScrollView(
          child: SelectableText(
            text,
            style: const TextStyle(fontFamily: 'monospace', fontSize: 14),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Clipboard.setData(ClipboardData(text: text));
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('コピーしました')),
              );
            },
            child: const Text('コピー'),
          ),
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('閉じる')),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('マップエディタ'),
        actions: [
          IconButton(onPressed: _export, icon: const Icon(Icons.download), tooltip: '書き出し'),
          IconButton(onPressed: _clear, icon: const Icon(Icons.delete), tooltip: '全消去'),
        ],
      ),
      body: Column(
        children: [
          _buildPalette(),
          const Divider(height: 1),
          Expanded(child: Center(child: _buildGrid())),
        ],
      ),
    );
  }

  Widget _buildPalette() {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: List.generate(tiles.length, (i) {
          final selected = i == _selected;
          return GestureDetector(
            onTap: () => setState(() => _selected = i),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: Color(tiles[i].colorValue),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: selected ? Colors.black : Colors.transparent,
                  width: 3,
                ),
              ),
              child: Text(tiles[i].name,
                  style: const TextStyle(fontWeight: FontWeight.bold)),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildGrid() {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: AspectRatio(
        aspectRatio: MapConfig.cols / MapConfig.rows,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final size = Size(constraints.maxWidth, constraints.maxHeight);
            return GestureDetector(
              onTapDown: (d) => _paint(d.localPosition, size),
              onPanUpdate: (d) => _paint(d.localPosition, size),
              child: CustomPaint(painter: MapPainter(map: _map)),
            );
          },
        ),
      ),
    );
  }
}
