// 画面が表示されることを確認する簡単なテストです。

import 'package:flutter_test/flutter_test.dart';

import 'package:mapeditor/main.dart';

void main() {
  testWidgets('タイトルとパレットが表示される', (WidgetTester tester) async {
    await tester.pumpWidget(const MapEditorApp());
    await tester.pump();

    expect(find.text('マップエディタ'), findsOneWidget);
    expect(find.text('草'), findsOneWidget);
    expect(find.text('水'), findsOneWidget);
  });
}
