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

import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoLocalizations, DefaultCupertinoLocalizations;
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

/// The app's one locale.
const bisaya = Locale('ceb');

/// The framework's built-in labels (tooltips, dialog buttons, the text
/// selection menu) in Bisaya, on top of the English defaults for the rest.
const bisayaLocalizationsDelegates = <LocalizationsDelegate<Object?>>[
  _MaterialDelegate(),
  _CupertinoDelegate(),
  DefaultWidgetsLocalizations.delegate,
];

class _BisayaMaterialLocalizations extends DefaultMaterialLocalizations {
  const _BisayaMaterialLocalizations();

  @override
  String get backButtonTooltip => 'Balik';
  @override
  String get closeButtonTooltip => 'Isira';
  @override
  String get closeButtonLabel => 'Isira';
  @override
  String get clearButtonTooltip => 'Tangtanga';
  @override
  String get deleteButtonTooltip => 'Papasa';
  @override
  String get moreButtonTooltip => 'Uban pa';
  @override
  String get showMenuTooltip => 'Ipakita ang menu';
  @override
  String get cancelButtonLabel => 'Kanselahon';
  @override
  String get okButtonLabel => 'OK';
  @override
  String get continueButtonLabel => 'Padayon';
  @override
  String get cutButtonLabel => 'I-cut';
  @override
  String get copyButtonLabel => 'Kopyaha';
  @override
  String get pasteButtonLabel => 'I-paste';
  @override
  String get selectAllButtonLabel => 'Pilia tanan';
  @override
  String get lookUpButtonLabel => 'Tan-awa';
  @override
  String get searchWebButtonLabel => 'Pangitaa sa web';
  @override
  String get shareButtonLabel => 'I-share';
  @override
  String get scanTextButtonLabel => 'I-scan ang text';
  @override
  String get viewLicensesButtonLabel => 'Mga lisensya';
  @override
  String get licensesPageTitle => 'Mga lisensya';
  @override
  String licensesPackageDetailText(int licenseCount) => '$licenseCount ka lisensya';
  @override
  String aboutListTileTitle(String applicationName) => 'Bahin sa $applicationName';
  @override
  String get modalBarrierDismissLabel => 'Isira';
  @override
  String get menuDismissLabel => 'Isira ang menu';
  @override
  String get alertDialogLabel => 'Pahibalo';
  @override
  String get searchFieldLabel => 'Pangita';
}

class _BisayaCupertinoLocalizations extends DefaultCupertinoLocalizations {
  const _BisayaCupertinoLocalizations();

  @override
  String get cutButtonLabel => 'I-cut';
  @override
  String get copyButtonLabel => 'Kopyaha';
  @override
  String get pasteButtonLabel => 'I-paste';
  @override
  String get selectAllButtonLabel => 'Pilia tanan';
  @override
  String get clearButtonLabel => 'Tangtanga';
  @override
  String get lookUpButtonLabel => 'Tan-awa';
  @override
  String get searchWebButtonLabel => 'Pangitaa sa web';
  @override
  String get shareButtonLabel => 'I-share...';
  @override
  String get noSpellCheckReplacementsLabel => 'Walay nakit-an nga ikapuli';
  @override
  String get modalBarrierDismissLabel => 'Isira';
  @override
  String get menuDismissLabel => 'Isira ang menu';
  @override
  String get cancelButtonLabel => 'Kanselahon';
  @override
  String get backButtonLabel => 'Balik';
  @override
  String get alertDialogLabel => 'Pahibalo';
}

class _MaterialDelegate extends LocalizationsDelegate<MaterialLocalizations> {
  const _MaterialDelegate();

  @override
  bool isSupported(Locale locale) => locale.languageCode == bisaya.languageCode;

  @override
  Future<MaterialLocalizations> load(Locale locale) =>
      SynchronousFuture<MaterialLocalizations>(const _BisayaMaterialLocalizations());

  @override
  bool shouldReload(_MaterialDelegate old) => false;
}

class _CupertinoDelegate extends LocalizationsDelegate<CupertinoLocalizations> {
  const _CupertinoDelegate();

  @override
  bool isSupported(Locale locale) => locale.languageCode == bisaya.languageCode;

  @override
  Future<CupertinoLocalizations> load(Locale locale) =>
      SynchronousFuture<CupertinoLocalizations>(const _BisayaCupertinoLocalizations());

  @override
  bool shouldReload(_CupertinoDelegate old) => false;
}
