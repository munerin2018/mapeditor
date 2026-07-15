// =============================================================
// map_painter.dart
// マップの描画担当（CustomPainter）。
//   ・各セルをタイルの色で塗る
//   ・グリッド線
// タップ座標→セルの変換は editor_screen.dart 側で行います。
// =============================================================

import 'package:flutter/material.dart';

import 'models.dart';

class MapPainter extends CustomPainter {
  final List<List<int>> map;

  MapPainter({required this.map});

  @override
  void paint(Canvas canvas, Size size) {
    final rows = map.length;
    final cols = map[0].length;
    final cw = size.width / cols;
    final ch = size.height / rows;

    for (int r = 0; r < rows; r++) {
      for (int c = 0; c < cols; c++) {
        final tile = tiles[map[r][c]];
        canvas.drawRect(
          Rect.fromLTWH(c * cw, r * ch, cw, ch),
          Paint()..color = Color(tile.colorValue),
        );
      }
    }

    // グリッド線
    final line = Paint()
      ..color = Colors.black12
      ..strokeWidth = 1;
    for (int c = 0; c <= cols; c++) {
      canvas.drawLine(Offset(c * cw, 0), Offset(c * cw, size.height), line);
    }
    for (int r = 0; r <= rows; r++) {
      canvas.drawLine(Offset(0, r * ch), Offset(size.width, r * ch), line);
    }
  }

  @override
  bool shouldRepaint(covariant MapPainter oldDelegate) => true;
}
