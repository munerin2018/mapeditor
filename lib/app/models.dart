// =============================================================
// models.dart
// マップエディタのデータ定義。
//   ・書き出し等の処理は logic.dart
//   ・画面・描画は editor_screen.dart / map_painter.dart
// マップは int の二次元配列（タイル番号）で表します。
// =============================================================

// タイルの種類。
//   name … 表示名
//   char … テキスト書き出し時の1文字
//   colorValue … 表示色
class Tile {
  final String name;
  final String char;
  final int colorValue;
  const Tile(this.name, this.char, this.colorValue);
}

// パレット（番号がそのままマップの値になる）。
const List<Tile> tiles = [
  Tile('空き', '.', 0xFFECEFF1), // 0
  Tile('草', 'G', 0xFF66BB6A), // 1
  Tile('水', 'W', 0xFF42A5F5), // 2
  Tile('壁', '#', 0xFF6D4C41), // 3
  Tile('道', 'R', 0xFFBCAAA4), // 4
  Tile('宝', '*', 0xFFFFCA28), // 5
];

class MapConfig {
  static const int rows = 12;
  static const int cols = 16;
}
