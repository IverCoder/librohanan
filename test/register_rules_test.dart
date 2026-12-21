// Librohanan
// Copyright (C) 2026 Iverson Briones
// SPDX-License-Identifier: AGPL-3.0-or-later

import 'package:flutter_test/flutter_test.dart';
import 'package:librohanan/src/register_rules.dart';

void main() {
  group('expectedPage (brief 6.1)', () {
    const cases = {1: 2, 5: 2, 6: 3, 14: 4, 15: 4, 241: 50, 245: 50, 246: 51, 520: 105, 521: 106, 525: 106};
    cases.forEach((doc, page) {
      test('Doc $doc → Page $page', () => expect(RegisterRules.expectedPage(doc), page));
    });
    for (final doc in [0, -1, 526]) {
      test('Doc $doc throws', () => expect(() => RegisterRules.expectedPage(doc), throwsRangeError));
    }
  });

  group('docRangeOfPage (brief 6.2)', () {
    const cases = {2: (1, 5), 4: (11, 15), 50: (241, 245), 106: (521, 525)};
    cases.forEach((page, range) {
      test('Page $page → Docs ${range.$1}–${range.$2}', () {
        expect(RegisterRules.docRangeOfPage(page), (first: range.$1, last: range.$2));
      });
    });
    for (final page in [1, 107, 0]) {
      test('Page $page throws', () => expect(() => RegisterRules.docRangeOfPage(page), throwsRangeError));
    }
  });

  test('every Doc lies in the range of its expected Page, and every Page round-trips', () {
    for (var doc = 1; doc <= 525; doc++) {
      final r = RegisterRules.docRangeOfPage(RegisterRules.expectedPage(doc));
      expect(doc, inInclusiveRange(r.first, r.last));
    }
    for (var page = 2; page <= 106; page++) {
      final r = RegisterRules.docRangeOfPage(page);
      expect(RegisterRules.expectedPage(r.first), page);
      expect(RegisterRules.expectedPage(r.last), page);
    }
  });

  group('lookupDoc', () {
    test('empty', () {
      expect(lookupDoc(''), isA<LookupEmpty>());
      expect(lookupDoc('   '), isA<LookupEmpty>());
    });
    test('found, with leading zeros and spaces', () {
      final r = lookupDoc(' 014 ') as DocFound;
      expect((r.doc, r.page, r.firstDocOnPage, r.lastDocOnPage), (14, 4, 11, 15));
    });
    test('out of range', () {
      expect((lookupDoc('0') as LookupOutOfRange).number, '0');
      expect((lookupDoc('000') as LookupOutOfRange).number, '0');
      expect((lookupDoc('526') as LookupOutOfRange).number, '526');
      expect((lookupDoc('99999999999999999999999') as LookupOutOfRange).number, '99999999999999999999999');
    });
    test('not a number', () {
      for (final t in ['-1', '1.5', '1 2', 'abc', '\u0661\u0664']) {
        expect(lookupDoc(t), isA<LookupNotANumber>(), reason: t);
      }
    });
  });

  group('lookupPage', () {
    test('found', () {
      final r = lookupPage('50') as PageFound;
      expect((r.page, r.firstDoc, r.lastDoc), (50, 241, 245));
      expect(r.docs, [241, 242, 243, 244, 245]);
    });
    test('out of range', () {
      for (final t in ['1', '0', '107', '001']) {
        expect(lookupPage(t), isA<LookupOutOfRange>(), reason: t);
      }
      expect((lookupPage('001') as LookupOutOfRange).number, '1');
    });
  });
}
