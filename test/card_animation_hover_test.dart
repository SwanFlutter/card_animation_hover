import 'dart:convert';

import 'package:card_animation_hover/card_animation_hover.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// A 1x1 transparent PNG used to satisfy asset image loading in tests.
const _transparentPngBase64 =
    'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mNk'
    '+M8AAAMBAQDJ/pLvAAAAAElFTkSuQmCC';

void main() {
  const card = {
    'image': 'assets/missing.png',
    'header': 'Hi',
    'content': 'Text',
  };

  setUpAll(() {
    final binding = TestWidgetsFlutterBinding.ensureInitialized();
    final bytes = base64Decode(_transparentPngBase64);
    final manifest = const StandardMessageCodec().encodeMessage(
      <String, List<Object?>>{
        'assets/missing.png': <Object?>[],
      },
    );
    binding.defaultBinaryMessenger.setMockMessageHandler('flutter/assets', (
      message,
    ) async {
      final key = utf8.decode(message!.buffer.asUint8List());
      if (key.endsWith('.png')) {
        return ByteData.view(bytes.buffer);
      }
      if (key.endsWith('AssetManifest.bin')) {
        return manifest;
      }
      return null;
    });
  });

  tearDownAll(() {
    TestWidgetsFlutterBinding.ensureInitialized()
        .defaultBinaryMessenger
        .setMockMessageHandler('flutter/assets', null);
  });

  Widget wrap(Widget child) =>
      MaterialApp(home: Scaffold(body: Center(child: child)));

  testWidgets('default constructor renders the card', (tester) async {
    await tester.pumpWidget(wrap(const CardAnimationHover(card: card)));

    expect(find.text('Hi'), findsOneWidget);
    expect(find.text('Text'), findsOneWidget);
  });

  testWidgets('scale named constructor renders the card', (tester) async {
    await tester.pumpWidget(wrap(const CardAnimationHover.scale(card: card)));

    expect(find.text('Hi'), findsOneWidget);
    expect(find.text('Text'), findsOneWidget);
  });

  testWidgets('glow named constructor renders the card', (tester) async {
    await tester.pumpWidget(
      wrap(const CardAnimationHover.glow(card: card)),
    );

    expect(find.text('Hi'), findsOneWidget);
    expect(find.text('Text'), findsOneWidget);
  });

  testWidgets('shop named constructor renders the card', (tester) async {
    await tester.pumpWidget(wrap(const CardAnimationHover.shop(card: card)));

    expect(find.text('Hi'), findsOneWidget);
    expect(find.text('Text'), findsOneWidget);
  });

  testWidgets('shine named constructor renders the card', (tester) async {
    await tester.pumpWidget(wrap(const CardAnimationHover.shine(card: card)));

    expect(find.text('Hi'), findsOneWidget);
    expect(find.text('Text'), findsOneWidget);
  });

  testWidgets('default constructor honours width and height', (tester) async {
    await tester.pumpWidget(
      wrap(
        const CardAnimationHover(
          card: card,
          width: 200.0,
          height: 300.0,
        ),
      ),
    );

    final size = tester.getSize(find.byType(CardAnimationHover));
    expect(size.width, 200.0);
    expect(size.height, 300.0);
  });

  testWidgets('each constructor fires onTap', (tester) async {
    var taps = 0;
    final variants = <Widget>[
      CardAnimationHover(card: card, onTap: () => taps++),
      CardAnimationHover.scale(card: card, onTap: () => taps++),
      CardAnimationHover.glow(card: card, onTap: () => taps++),
      CardAnimationHover.shop(card: card, onTap: () => taps++),
      CardAnimationHover.shine(card: card, onTap: () => taps++),
    ];

    for (final widget in variants) {
      taps = 0;
      await tester.pumpWidget(wrap(widget));
      await tester.tap(find.byType(CardAnimationHover));
      await tester.pump();
      expect(taps, 1);
    }
  });
}
