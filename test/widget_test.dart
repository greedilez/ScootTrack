import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:scoot_track/app_state.dart';
import 'package:scoot_track/main.dart';

Future<AppState> cleanState() async {
  SharedPreferences.setMockInitialValues({});
  return AppState.load();
}

void main() {
  testWidgets('onboarding completes on a narrow phone', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final state = await cleanState();

    await tester.pumpWidget(ScootTrackApp(state: state));
    expect(find.text('BIRMINGHAM IS YOUR LINE'), findsOneWidget);
    await tester.tap(find.text('NEXT'));
    await tester.pump();
    await tester.tap(find.text('NEXT'));
    await tester.pump();
    await tester.tap(find.text('START RIDING'));
    await tester.pump();

    expect(find.text('READY TO ROLL?'), findsOneWidget);
  });

  testWidgets('gear can be added and persists in state', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final state = await cleanState()
      ..finishOnboarding();
    await tester.pumpWidget(ScootTrackApp(state: state));
    await tester.tap(find.text('Gear'));
    await tester.pump();
    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, '110 mm Wheels');
    await tester.tap(find.text('SAVE COMPONENT'));
    await tester.pumpAndSettle();

    expect(find.text('110 mm Wheels'), findsOneWidget);
    expect(state.gear, hasLength(1));
  });
}
