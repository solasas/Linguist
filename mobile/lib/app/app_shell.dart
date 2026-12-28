import 'package:flutter/cupertino.dart' show CupertinoIcons;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../design/design.dart';
import '../features/progress/progress_repository.dart';

/// Today / Words / Tutor / Progress under a bottom bar; each tab keeps its own navigation stack.
/// The active tab has a filled icon and bright text. Opening the Progress tab reloads its figures.
class AppShell extends ConsumerWidget {
  const AppShell({super.key, required this.shell});

  final StatefulNavigationShell shell;

  static const progressTab = 3;
  static const _items = [
    (label: 'Today', icon: CupertinoIcons.book, activeIcon: CupertinoIcons.book_fill, key: 'nav-home'),
    (label: 'Words', icon: CupertinoIcons.bookmark, activeIcon: CupertinoIcons.bookmark_fill, key: 'nav-vocabulary'),
    (label: 'Tutor', icon: CupertinoIcons.chat_bubble, activeIcon: CupertinoIcons.chat_bubble_fill, key: 'nav-tutor'),
    (label: 'Progress', icon: CupertinoIcons.chart_bar, activeIcon: CupertinoIcons.chart_bar_fill, key: 'nav-progress'),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: shell,
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(color: Signal.ink, border: Border(top: BorderSide(color: Signal.rule))),
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: Space.navHeight,
            child: Row(children: [
              for (var i = 0; i < _items.length; i++)
                Expanded(child: _NavItem(
                  label: _items[i].label,
                  icon: shell.currentIndex == i ? _items[i].activeIcon : _items[i].icon,
                  itemKey: _items[i].key,
                  active: shell.currentIndex == i,
                  onTap: () {
                    if (i == progressTab) ref.invalidate(progressProvider); // fresh figures after learning
                    shell.goBranch(i, initialLocation: i == shell.currentIndex);
                  },
                )),
            ]),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({required this.label, required this.icon, required this.itemKey, required this.active,
      required this.onTap});

  final String label;
  final IconData icon;
  final String itemKey;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = active ? Signal.text : Signal.textMuted;
    return Semantics(
      button: true,
      selected: active,
      label: label,
      excludeSemantics: true,
      child: InkWell(
        key: Key(itemKey),
        onTap: onTap,
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(icon, size: 21, color: color),
          const SizedBox(height: 3),
          Text(label, maxLines: 1, style: Typo.nav.copyWith(color: color)),
        ]),
      ),
    );
  }
}
