// Librohanan
// Copyright (C) 2026 ivercoder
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

import 'package:dynamic_color/dynamic_color.dart';
import 'package:material_ui/material_ui.dart';

import 'bisaya_localizations.dart';
import 'home_page.dart';
import 'strings.dart';

/// Used when the platform offers no dynamic (wallpaper) color.
const _seed = Color(0xFF2B5F8C);

class LibrohananApp extends StatelessWidget {
  const LibrohananApp({super.key});

  @override
  Widget build(BuildContext context) {
    return DynamicColorBuilder(
      builder: (lightDynamic, darkDynamic) {
        // Rebuild the full set of Material 3 roles from the dynamic primary,
        // so that every role is present whatever the platform supplied.
        ThemeData theme(Brightness brightness, ColorScheme? dynamic) => ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: dynamic?.primary ?? _seed, brightness: brightness),
        );

        return MaterialApp(
          title: S.appName,
          debugShowCheckedModeBanner: false,
          theme: theme(Brightness.light, lightDynamic),
          darkTheme: theme(Brightness.dark, darkDynamic),
          locale: bisaya,
          supportedLocales: const [bisaya],
          localizationsDelegates: bisayaLocalizationsDelegates,
          home: const HomePage(),
        );
      },
    );
  }
}
