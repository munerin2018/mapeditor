// ロジック（logic.dart）の自動テストです。

import 'package:flutter_test/flutter_test.dart';

import 'package:mapeditor/app/logic.dart';
import 'package:mapeditor/app/models.dart';

void main() {
  group('空マップ', () {
    test('指定サイズで全部0', () {
      final m = emptyMap(3, 4);
      expect(m.length, 3);
      expect(m[0].length, 4);
      expect(m.every((row) => row.every((v) => v == 0)), isTrue);
    });
  });

  group('テキスト書き出し/読み込み', () {
    test('マップ→テキスト', () {
      final m = [
        [0, 1],
        [3, 2],
      ];
      // 0='.', 1='G', 3='#', 2='W'
      expect(mapToText(m), '.G\n#W');
    });
    test('テキスト→マップ', () {
      final m = textToMap('.G\n#W');
      expect(m[0], [0, 1]);
      expect(m[1], [3, 2]);
    });
    test('往復で一致', () {
      final m = [
        [1, 2, 3],
        [4, 5, 0],
      ];
      expect(textToMap(mapToText(m)), m);
    });
    test('不明な文字は0', () {
      expect(textToMap('?')[0][0], 0);
    });
  });

  group('集計', () {
    test('タイル使用数', () {
      final m = [
        [1, 1],
        [2, 0],
      ];
      final c = tileCounts(m);
      expect(c[1], 2);
      expect(c[2], 1);
      expect(c[0], 1);
    });
  });

  group('パレット', () {
    test('タイルのcharは重複しない', () {
      final chars = tiles.map((t) => t.char).toSet();
      expect(chars.length, tiles.length);
    });
  });
}
