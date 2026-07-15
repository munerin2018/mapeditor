// =============================================================
// logic.dart
// マップエディタの処理部分（純粋なロジック）。
//   ・空マップの生成
//   ・マップ → テキスト（タイルの1文字を並べる）
//   ・テキスト → マップ（読み込み）
//   ・タイル使用数の集計
// Flutter に依存しないので、test/logic_test.dart で検証できます。
// =============================================================

import 'models.dart';

// すべて 0（空き）のマップを作る。
List<List<int>> emptyMap(int rows, int cols) =>
    List.generate(rows, (_) => List.filled(cols, 0));

// マップをテキストにする（各タイルの char を並べ、行を改行でつなぐ）。
String mapToText(List<List<int>> map) {
  return map.map((row) {
    return row.map((v) => (v >= 0 && v < tiles.length) ? tiles[v].char : '.').join();
  }).join('\n');
}

// テキストからマップを読み込む（char→タイル番号。不明な文字は0）。
List<List<int>> textToMap(String text) {
  final charToIndex = <String, int>{};
  for (int i = 0; i < tiles.length; i++) {
    charToIndex[tiles[i].char] = i;
  }
  final lines = text.split('\n').where((l) => l.isNotEmpty).toList();
  return lines.map((line) {
    return line.split('').map((ch) => charToIndex[ch] ?? 0).toList();
  }).toList();
}

// 各タイルの使用数を数える（タイル番号→個数）。
Map<int, int> tileCounts(List<List<int>> map) {
  final counts = <int, int>{};
  for (final row in map) {
    for (final v in row) {
      counts[v] = (counts[v] ?? 0) + 1;
    }
  }
  return counts;
}
