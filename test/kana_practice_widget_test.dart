import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:japanise_language/data/services/kana_svg_service.dart';
import 'package:japanise_language/presentation/ui/widgets/kana_practice_widget.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    Get.testMode = true;
    Get.put(KanaSvgService(), permanent: true);
  });

  tearDownAll(Get.reset);

  testWidgets('accepts correct strokes and completes the kana', (tester) async {
    await _pumpPracticeWidget(tester);

    await _traceSvgPoints(tester, const [
      Offset(125, 239),
      Offset(278, 249),
      Offset(783, 144),
      Offset(847, 221),
      Offset(589, 426),
    ]);

    expect(find.textContaining('Now trace stroke 2'), findsOneWidget);

    await _traceSvgPoints(tester, const [
      Offset(484, 388),
      Offset(519, 444),
      Offset(431, 755),
      Offset(304, 917),
    ]);

    expect(
      find.text('Congratulations! You wrote ア correctly.'),
      findsOneWidget,
    );
  });

  testWidgets('rejects an incorrect stroke and shows guidance', (tester) async {
    await _pumpPracticeWidget(tester);

    await _traceSvgPoints(tester, const [
      Offset(800, 800),
      Offset(760, 760),
      Offset(720, 720),
      Offset(680, 680),
    ]);

    expect(find.textContaining('Start closer to the blue dot'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 600));
    expect(tester.takeException(), isNull);
  });
}

Future<void> _pumpPracticeWidget(WidgetTester tester) async {
  if (!Get.isRegistered<KanaSvgService>()) {
    Get.put(KanaSvgService(), permanent: true);
  }

  await tester.pumpWidget(
    const GetMaterialApp(
      home: Scaffold(
        body: Center(
          child: SizedBox(
            width: 400,
            height: 360,
            child: KanaPracticeWidget(
              assetPath: 'assets/strokes/katakana/12450.svg',
              character: 'ア',
            ),
          ),
        ),
      ),
    ),
  );

  final canvasFinder = find.byKey(const ValueKey('kana-practice-canvas'));

  for (
    var attempt = 0;
    attempt < 20 && canvasFinder.evaluate().isEmpty;
    attempt++
  ) {
    await tester.pump(const Duration(milliseconds: 50));
  }

  expect(canvasFinder, findsOneWidget);
}

Future<void> _traceSvgPoints(
  WidgetTester tester,
  List<Offset> svgPoints,
) async {
  final canvasFinder = find.byKey(const ValueKey('kana-practice-canvas'));
  final canvasBox = tester.renderObject<RenderBox>(canvasFinder);
  final canvasSize = canvasBox.size;
  final scale = canvasSize.height / 1024;
  final horizontalOffset = (canvasSize.width - 1024 * scale) / 2;

  Offset toGlobal(Offset point) {
    return canvasBox.localToGlobal(
      Offset(horizontalOffset + point.dx * scale, point.dy * scale),
    );
  }

  final gesture = await tester.startGesture(toGlobal(svgPoints.first));

  for (final point in svgPoints.skip(1)) {
    await gesture.moveTo(toGlobal(point));
    await tester.pump(const Duration(milliseconds: 40));
  }

  await gesture.up();
  await tester.pump();
}
