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

import 'package:dynamic_color/dynamic_color.dart';
import 'package:material_ui/material_ui.dart';

import 'bisaya_localizations.dart';
import 'home_page.dart';
import 'strings.dart';

/// Used when the platform offers no system color.
const _fallbackSeed = Color(0xFF2B5F8C);

/// The system's color, if it has one: the wallpaper palette on Android 12+,
/// or the accent color on Windows, macOS and Linux.
Future<Color?> _systemSeed() async {
  try {
    if (await DynamicColorPlugin.getCorePalette() case final palette?) {
      return Color(palette.primary.get(40));
    }
  } catch (_) {
    // Not Android 12+, or no plugin (web, tests): try the accent color.
  }
  try {
    return await DynamicColorPlugin.getAccentColor();
  } catch (_) {
    return null;
  }
}

class LibrohananApp extends StatefulWidget {
  const LibrohananApp({super.key});

  @override
  State<LibrohananApp> createState() => _LibrohananAppState();
}

class _LibrohananAppState extends State<LibrohananApp> {
  Color? _seed;

  // The platform reports no event when the system color changes, so it is
  // read again whenever the app comes back to the front: one cheap platform
  // call, and only on a change does the app rebuild.
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(onResume: _loadSeed);
    _loadSeed();
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  Future<void> _loadSeed() async {
    final seed = await _systemSeed();
    if (mounted && seed != _seed) setState(() => _seed = seed);
  }

  @override
  Widget build(BuildContext context) {
    // Every Material 3 role is generated from the one seed color.
    ThemeData theme(Brightness brightness) => ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: _seed ?? _fallbackSeed, brightness: brightness),
    );

    return MaterialApp(
      title: S.appName,
      debugShowCheckedModeBanner: false,
      theme: theme(Brightness.light),
      darkTheme: theme(Brightness.dark),
      locale: bisaya,
      supportedLocales: const [bisaya],
      localizationsDelegates: bisayaLocalizationsDelegates,
      home: const HomePage(),
    );
  }
}
