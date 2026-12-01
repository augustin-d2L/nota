import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nota/ui/core/themes/text_styles.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    final loader = FontLoader('PlusJakartaSans')
      ..addFont(
        rootBundle.load(
          'assets/fonts/plus_jakarta_sans/PlusJakartaSans-Regular.ttf',
        ),
      );
    await loader.load();
  });

  Future<double> widthOf(
    WidgetTester tester,
    String text,
    TextStyle style,
  ) async {
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: Center(child: Text(text, style: style)),
      ),
    );
    return tester.getSize(find.text(text)).width;
  }

  const base = TextStyle(fontFamily: 'PlusJakartaSans', fontSize: 20);

  testWidgets('digits are proportional by default', (tester) async {
    final widthOfOnes = await widthOf(tester, '111111', base);
    final widthOfZeros = await widthOf(tester, '000000', base);

    expect(widthOfOnes, lessThan(widthOfZeros));
  });
  testWidgets('tabular digits have equal widths', (tester) async {
    final widthOfOnes = await widthOf(tester, '111111', base.tabular);
    final widthOfZeros = await widthOf(tester, '000000', base.tabular);

    expect(widthOfOnes, closeTo(widthOfZeros, 0.01));
  });
}
