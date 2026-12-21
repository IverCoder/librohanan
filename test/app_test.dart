// Librohanan
// Copyright (C) 2026 Iverson Briones
// SPDX-License-Identifier: AGPL-3.0-or-later

import 'package:flutter_test/flutter_test.dart';
import 'package:librohanan/src/app.dart';
import 'package:librohanan/src/strings.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('Doc → Page: valid and invalid input', (tester) async {
    await tester.pumpWidget(const LibrohananApp());
    await tester.pumpAndSettle();
    expect(find.text(S.docEmpty), findsOneWidget);

    final field = find.byType(TextField).first;
    await tester.enterText(field, '241');
    await tester.pumpAndSettle();
    expect(find.text('Page 50'), findsOneWidget);
    expect(find.text(S.docResultPageMates(50, 241, 245)), findsOneWidget);

    await tester.enterText(field, '526');
    await tester.pumpAndSettle();
    expect(find.text(S.docOutOfRange('526')), findsOneWidget);
    expect(find.text('Page 50'), findsNothing);

    await tester.enterText(field, '12a5');
    await tester.pumpAndSettle();
    expect(find.text('Page 26'), findsOneWidget, reason: 'non-digits are filtered out: 125');
  });

  testWidgets('Page → Docs: range, list and Page 1', (tester) async {
    await tester.pumpWidget(const LibrohananApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text(S.navPageToDocs));
    await tester.pumpAndSettle();
    expect(find.text(S.pageEmpty), findsOneWidget);

    final field = find.byType(TextField).last;
    await tester.enterText(field, '106');
    await tester.pumpAndSettle();
    expect(find.text('Doc 521–525'), findsOneWidget);
    for (var d = 521; d <= 525; d++) {
      expect(find.text('Doc $d'), findsOneWidget);
    }
    expect(find.text(S.firstOnPage), findsOneWidget);
    expect(find.text(S.lastOnPage), findsOneWidget);

    await tester.enterText(field, '1');
    await tester.pumpAndSettle();
    expect(find.text(S.pageNoDocs), findsOneWidget);

    await tester.enterText(field, '107');
    await tester.pumpAndSettle();
    expect(find.text(S.pageOutOfRange('107')), findsOneWidget);
  });

  testWidgets('wide windows use a navigation rail', (tester) async {
    tester.view.physicalSize = const Size(1200, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const LibrohananApp());
    await tester.pumpAndSettle();
    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
  });

  testWidgets('about dialog opens in Bisaya', (tester) async {
    await tester.pumpWidget(const LibrohananApp());
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip(S.about));
    await tester.pumpAndSettle();
    expect(find.text('Mga lisensya'), findsOneWidget);
    expect(find.text('Isira'), findsOneWidget);
  });
}
