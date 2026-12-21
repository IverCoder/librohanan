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

import 'register_rules.dart';

/// Every piece of text the app shows.
abstract final class S {
  static const appName = 'Librohanan';
  static const appVersion = '1.1.0';
  static const copyright = 'Copyright © 2026 Iverson Briones';

  // Navigation
  static const navDocToPage = 'Pangitag Page';
  static const navPageToDocs = 'Pangitag Doc';
  static const about = 'Bahin sa app';

  // Doc → Page
  static const docTitle = 'Asa nga Page ang Doc?';
  static const docField = 'Doc number';
  static const docHelper = '${RegisterRules.minDoc} hangtod ${RegisterRules.docsPerBook}';
  static const docEmpty = 'Isulat ang Doc number para makita kung asa nga Page siya dapat isulat.';
  static String docResultLead(int doc) => 'Ang Doc $doc kay isulat sa';
  static String docResultPageMates(int page, int first, int last) =>
      'Ang Page $page kay para sa Doc $first hangtod $last.';
  static String docOutOfRange(String n) =>
      'Walay Doc $n. ${RegisterRules.minDoc} hangtod ${RegisterRules.docsPerBook} lang ang Doc.';

  // Page → Docs
  static const pageTitle = 'Unsa nga mga Doc ang sa Page?';
  static const pageField = 'Page number';
  static const pageHelper = '${RegisterRules.firstPage} hangtod ${RegisterRules.lastPage}';
  static const pageEmpty = 'Isulat ang Page number para makita ang mga Doc nga para ana nga Page.';
  static String pageResultLead(int page) => 'Ang Page $page kay para sa';
  static const pageNoDocs = 'Walay Doc sa Page 1. Sa Page ${RegisterRules.firstPage} pa magsugod ang mga Doc.';
  static String pageOutOfRange(String n) =>
      'Walay Page $n. ${RegisterRules.firstPage} hangtod ${RegisterRules.lastPage} lang ang Page.';
  static const firstOnPage = 'Una';
  static const lastOnPage = 'Ulahi';

  // Shared
  static String page(int n) => 'Page $n';
  static String doc(int n) => 'Doc $n';
  static String docRange(int first, int last) => 'Doc $first–$last';
  static const notANumber = 'Numero lang ang pwede.';
  static const clear = 'Tangtanga';

  // About
  static const aboutBlurb =
      'Pangitaa ang Page sa usa ka Doc, o ang mga Doc sa usa ka Page, '
      'sa notarial register. Ang matag Book kay naa\'y '
      '${RegisterRules.docsPerBook} ka Doc, ${RegisterRules.docsPerPage} kada Page, '
      'gikan sa Page ${RegisterRules.firstPage} hangtod Page ${RegisterRules.lastPage}.';
  static const legalese =
      '$copyright\n\n'
      'Libre nga software kini. Pwede nimo ni ipanghatag ug usbon ubos sa '
      'GNU Affero General Public License, version 3 o mas bag-o pa. '
      'Walay garantiya.';
}
