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

import 'package:material_ui/material_ui.dart';

import 'lookup_views.dart';
import 'strings.dart';

/// Width from which the navigation moves from a bottom bar to a side rail
/// (the Material 3 "medium" window size class).
const _railBreakpoint = 600.0;

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _index = 0;
  final _controllers = [TextEditingController(), TextEditingController()];
  final _focusNodes = [FocusNode(), FocusNode()];

  static const _destinations = [
    (icon: Icons.description_outlined, selectedIcon: Icons.description, label: S.navDocToPage),
    (icon: Icons.menu_book_outlined, selectedIcon: Icons.menu_book, label: S.navPageToDocs),
  ];

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  void _select(int index) {
    if (index == _index) return;
    setState(() => _index = index);
    _focusNodes[index].requestFocus();
  }

  void _showAbout() {
    showAboutDialog(
      context: context,
      applicationName: S.appName,
      applicationVersion: S.appVersion,
      applicationIcon: Icon(Icons.menu_book, size: 40, color: Theme.of(context).colorScheme.primary),
      applicationLegalese: S.legalese,
      children: const [Padding(padding: EdgeInsets.only(top: 24), child: Text(S.aboutBlurb))],
    );
  }

  @override
  Widget build(BuildContext context) {
    final body = IndexedStack(
      index: _index,
      children: [
        DocToPageView(controller: _controllers[0], focusNode: _focusNodes[0], autofocus: true),
        PageToDocsView(controller: _controllers[1], focusNode: _focusNodes[1]),
      ],
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final wide = constraints.maxWidth >= _railBreakpoint;
        return Scaffold(
          appBar: AppBar(
            title: const Text(S.appName),
            actions: [IconButton(icon: const Icon(Icons.info_outline), tooltip: S.about, onPressed: _showAbout)],
          ),
          body: wide
              ? Row(
                  children: [
                    NavigationRail(
                      selectedIndex: _index,
                      onDestinationSelected: _select,
                      labelType: NavigationRailLabelType.all,
                      groupAlignment: -1,
                      destinations: [
                        for (final d in _destinations)
                          NavigationRailDestination(
                            icon: Icon(d.icon),
                            selectedIcon: Icon(d.selectedIcon),
                            label: Text(d.label),
                          ),
                      ],
                    ),
                    Expanded(child: body),
                  ],
                )
              : body,
          bottomNavigationBar: wide
              ? null
              : NavigationBar(
                  selectedIndex: _index,
                  onDestinationSelected: _select,
                  destinations: [
                    for (final d in _destinations)
                      NavigationDestination(icon: Icon(d.icon), selectedIcon: Icon(d.selectedIcon), label: d.label),
                  ],
                ),
        );
      },
    );
  }
}
