// Librohanan
// Copyright (C) 2026 Iverson Briones
// SPDX-License-Identifier: AGPL-3.0-or-later
//
// This program is free software: you can redistribute it and/or modify it
// under the terms of the GNU Affero General Public License as published by the
// Free Software Foundation, either version 3 of the License, or (at your
// option) any later version.
//
// This program is distributed in the hope that it will be useful, but WITHOUT
// ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
// FITNESS FOR A PARTICULAR PURPOSE. See the GNU Affero General Public License
// for more details.
//
// You should have received a copy of the GNU Affero General Public License
// along with this program. If not, see <https://www.gnu.org/licenses/>.

/// The fixed layout of a notarial register Book.
///
/// Every Book holds Docs 1 to 525, five to a Page, on Pages 2 to 106.
/// Page 1 holds no Docs. Doc numbers count within one Book, so the Book
/// number never changes the Page/Doc relationship.
abstract final class RegisterRules {
  static const int firstPage = 2, lastPage = 106;
  static const int minDoc = 1, docsPerBook = 525, docsPerPage = 5;

  static bool isValidPage(int p) => p >= firstPage && p <= lastPage;
  static bool isValidDoc(int d) => d >= minDoc && d <= docsPerBook;

  /// ceil(doc / 5) + 1, in integer arithmetic.
  static int expectedPage(int doc) {
    if (!isValidDoc(doc)) {
      throw RangeError.range(doc, minDoc, docsPerBook, 'doc');
    }
    return (doc + docsPerPage - 1) ~/ docsPerPage + 1;
  }

  static ({int first, int last}) docRangeOfPage(int page) {
    if (!isValidPage(page)) {
      throw RangeError.range(page, firstPage, lastPage, 'page');
    }
    final first = (page - firstPage) * docsPerPage + 1;
    return (first: first, last: first + docsPerPage - 1);
  }
}

/// The outcome of reading what the user typed into a lookup field.
sealed class Lookup {
  const Lookup();
}

/// Nothing has been typed yet.
final class LookupEmpty extends Lookup {
  const LookupEmpty();
}

/// The text is not made of ASCII digits 0–9 only.
final class LookupNotANumber extends Lookup {
  const LookupNotANumber();
}

/// A whole number, but not one that can exist in a register.
final class LookupOutOfRange extends Lookup {
  const LookupOutOfRange(this.number);

  /// The number as typed, without leading zeros (kept as text so that a very
  /// long input never overflows).
  final String number;
}

/// A valid Doc number and the Page it belongs on.
final class DocFound extends Lookup {
  const DocFound({required this.doc, required this.page, required this.firstDocOnPage, required this.lastDocOnPage});

  final int doc, page, firstDocOnPage, lastDocOnPage;
}

/// A valid Page number and the Docs that belong on it.
final class PageFound extends Lookup {
  const PageFound({required this.page, required this.firstDoc, required this.lastDoc});

  final int page, firstDoc, lastDoc;

  Iterable<int> get docs sync* {
    for (var d = firstDoc; d <= lastDoc; d++) {
      yield d;
    }
  }
}

final _asciiDigits = RegExp(r'^[0-9]+$');

/// Reads [text] as a whole number. Spaces around it are ignored and leading
/// zeros are allowed (`014` is 14). Returns the number, or a [Lookup] that
/// says why it is not one.
({int? value, Lookup? problem}) _readNumber(String text) {
  final trimmed = text.trim();
  if (trimmed.isEmpty) return (value: null, problem: const LookupEmpty());
  if (!_asciiDigits.hasMatch(trimmed)) {
    return (value: null, problem: const LookupNotANumber());
  }
  final normalized = trimmed.replaceFirst(RegExp(r'^0+(?=.)'), '');
  // Anything this long is far out of range; don't risk int overflow.
  if (normalized.length > 6) {
    return (value: null, problem: LookupOutOfRange(normalized));
  }
  return (value: int.parse(normalized), problem: null);
}

/// Doc number → the Page it belongs on.
Lookup lookupDoc(String text) {
  final read = _readNumber(text);
  if (read.problem case final problem?) return problem;
  final doc = read.value!;
  if (!RegisterRules.isValidDoc(doc)) return LookupOutOfRange('$doc');
  final page = RegisterRules.expectedPage(doc);
  final range = RegisterRules.docRangeOfPage(page);
  return DocFound(doc: doc, page: page, firstDocOnPage: range.first, lastDocOnPage: range.last);
}

/// Page number → the Docs that belong on it.
Lookup lookupPage(String text) {
  final read = _readNumber(text);
  if (read.problem case final problem?) return problem;
  final page = read.value!;
  if (!RegisterRules.isValidPage(page)) return LookupOutOfRange('$page');
  final range = RegisterRules.docRangeOfPage(page);
  return PageFound(page: page, firstDoc: range.first, lastDoc: range.last);
}
