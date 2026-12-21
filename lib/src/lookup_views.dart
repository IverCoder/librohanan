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

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'register_rules.dart';
import 'strings.dart';

/// Doc number in, Page number out.
class DocToPageView extends StatelessWidget {
  const DocToPageView({super.key, required this.controller, required this.focusNode, this.autofocus = false});

  final TextEditingController controller;
  final FocusNode focusNode;
  final bool autofocus;

  @override
  Widget build(BuildContext context) {
    return _LookupView(
      title: S.docTitle,
      fieldLabel: S.docField,
      fieldHelper: S.docHelper,
      emptyIcon: Icons.description_outlined,
      emptyText: S.docEmpty,
      controller: controller,
      focusNode: focusNode,
      autofocus: autofocus,
      lookup: lookupDoc,
      errorFor: (problem) => switch (problem) {
        LookupOutOfRange(:final number) => S.docOutOfRange(number),
        _ => S.notANumber,
      },
      resultFor: (context, found) => _DocResult(found as DocFound),
    );
  }
}

/// Page number in, the range of Doc numbers out.
class PageToDocsView extends StatelessWidget {
  const PageToDocsView({super.key, required this.controller, required this.focusNode, this.autofocus = false});

  final TextEditingController controller;
  final FocusNode focusNode;
  final bool autofocus;

  @override
  Widget build(BuildContext context) {
    return _LookupView(
      title: S.pageTitle,
      fieldLabel: S.pageField,
      fieldHelper: S.pageHelper,
      emptyIcon: Icons.menu_book_outlined,
      emptyText: S.pageEmpty,
      controller: controller,
      focusNode: focusNode,
      autofocus: autofocus,
      lookup: lookupPage,
      errorFor: (problem) => switch (problem) {
        LookupOutOfRange(number: '1') => S.pageNoDocs,
        LookupOutOfRange(:final number) => S.pageOutOfRange(number),
        _ => S.notANumber,
      },
      resultFor: (context, found) => _PageResult(found as PageFound),
    );
  }
}

/// A number field with its answer underneath, worked out as the user types.
class _LookupView extends StatelessWidget {
  const _LookupView({
    required this.title,
    required this.fieldLabel,
    required this.fieldHelper,
    required this.emptyIcon,
    required this.emptyText,
    required this.controller,
    required this.focusNode,
    required this.autofocus,
    required this.lookup,
    required this.errorFor,
    required this.resultFor,
  });

  final String title, fieldLabel, fieldHelper, emptyText;
  final IconData emptyIcon;
  final TextEditingController controller;
  final FocusNode focusNode;
  final bool autofocus;
  final Lookup Function(String text) lookup;
  final String Function(Lookup problem) errorFor;
  final Widget Function(BuildContext context, Lookup found) resultFor;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return ValueListenableBuilder(
      valueListenable: controller,
      builder: (context, value, _) {
        final result = lookup(value.text);
        final error = switch (result) {
          LookupEmpty() || DocFound() || PageFound() => null,
          _ => errorFor(result),
        };

        final Widget below = switch (result) {
          LookupEmpty() => _EmptyHint(key: const ValueKey('empty'), icon: emptyIcon, text: emptyText),
          DocFound(:final doc) => KeyedSubtree(key: ValueKey('doc$doc'), child: resultFor(context, result)),
          PageFound(:final page) => KeyedSubtree(key: ValueKey('page$page'), child: resultFor(context, result)),
          _ => const SizedBox.shrink(key: ValueKey('none')),
        };

        return Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
              children: [
                Text(title, style: textTheme.titleLarge),
                const SizedBox(height: 16),
                TextField(
                  controller: controller,
                  focusNode: focusNode,
                  autofocus: autofocus,
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.done,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(3)],
                  style: textTheme.headlineSmall,
                  decoration: InputDecoration(
                    border: const OutlineInputBorder(),
                    labelText: fieldLabel,
                    helperText: fieldHelper,
                    errorText: error,
                    errorMaxLines: 3,
                    suffixIcon: value.text.isEmpty
                        ? null
                        : IconButton(
                            icon: Icon(error == null ? Icons.cancel_outlined : Icons.error),
                            tooltip: S.clear,
                            onPressed: () {
                              controller.clear();
                              focusNode.requestFocus();
                            },
                          ),
                  ),
                ),
                const SizedBox(height: 24),
                Semantics(
                  liveRegion: true,
                  container: true,
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 200),
                    layoutBuilder: (current, previous) =>
                        Stack(alignment: Alignment.topCenter, children: [...previous, ?current]),
                    child: below,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _EmptyHint extends StatelessWidget {
  const _EmptyHint({super.key, required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 32),
      child: Column(
        children: [
          Icon(icon, size: 48, color: scheme.onSurfaceVariant),
          const SizedBox(height: 16),
          Text(
            text,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: scheme.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}

/// The large answer: a short lead-in and a big number.
class _AnswerCard extends StatelessWidget {
  const _AnswerCard({required this.lead, required this.answer, this.footnote});

  final String lead, answer;
  final String? footnote;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final onColor = scheme.onPrimaryContainer;

    return Card.filled(
      margin: EdgeInsets.zero,
      color: scheme.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(lead, style: textTheme.titleMedium?.copyWith(color: onColor)),
            const SizedBox(height: 8),
            Text(answer, style: textTheme.displayMedium?.copyWith(color: onColor)),
            if (footnote != null) ...[
              const SizedBox(height: 16),
              Divider(color: onColor.withValues(alpha: 0.24)),
              const SizedBox(height: 8),
              Text(footnote!, style: textTheme.bodyLarge?.copyWith(color: onColor)),
            ],
          ],
        ),
      ),
    );
  }
}

class _DocResult extends StatelessWidget {
  const _DocResult(this.found);

  final DocFound found;

  @override
  Widget build(BuildContext context) {
    return _AnswerCard(
      lead: S.docResultLead(found.doc),
      answer: S.page(found.page),
      footnote: S.docResultPageMates(found.page, found.firstDocOnPage, found.lastDocOnPage),
    );
  }
}

class _PageResult extends StatelessWidget {
  const _PageResult(this.found);

  final PageFound found;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _AnswerCard(lead: S.pageResultLead(found.page), answer: S.docRange(found.firstDoc, found.lastDoc)),
        const SizedBox(height: 16),
        Card.outlined(
          margin: EdgeInsets.zero,
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: [
              for (final doc in found.docs)
                ListTile(
                  leading: Icon(Icons.description_outlined, color: scheme.onSurfaceVariant),
                  title: Text(S.doc(doc), style: textTheme.titleMedium),
                  trailing: switch (doc) {
                    _ when doc == found.firstDoc => _Tag(S.firstOnPage),
                    _ when doc == found.lastDoc => _Tag(S.lastOnPage),
                    _ => null,
                  },
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Tag extends StatelessWidget {
  const _Tag(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(color: scheme.secondaryContainer, borderRadius: BorderRadius.circular(8)),
      child: Text(text, style: Theme.of(context).textTheme.labelMedium?.copyWith(color: scheme.onSecondaryContainer)),
    );
  }
}
