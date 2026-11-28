import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../design/design.dart';
import '../features/progress/progress_repository.dart';

/// Today / Words / Tutor / Progress under a bottom bar; each tab keeps its own navigation stack.
/// Opening the Progress tab reloads its figures.
class AppShell extends ConsumerWidget {
  const AppShell({super.key, required this.shell});

  final StatefulNavigationShell shell;

  static const progressTab = 3;
  static const _items = [
    (label: 'Today', icon: Icons.space_dashboard_outlined, key: 'nav-home'),
    (label: 'Words', icon: Icons.filter_none, key: 'nav-vocabulary'),
    (label: 'Tutor', icon: Icons.chat_bubble_outline, key: 'nav-tutor'),
    (label: 'Progress', icon: Icons.bar_chart, key: 'nav-progress'),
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
            height: 64,
            child: Row(children: [
              for (var i = 0; i < _items.length; i++)
                Expanded(child: _NavItem(
                  label: _items[i].label,
                  icon: _items[i].icon,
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
        child: Stack(children: [
          if (active)
            const Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: FractionallySizedBox(widthFactor: 0.4, child: SizedBox(height: 3, child: ColoredBox(color: Signal.signal))),
            ),
          Center(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Icon(icon, size: 24, color: color),
              const SizedBox(height: 4),
              Text(label, style: Typo.nav.copyWith(fontSize: 12, color: color)),
            ]),
          ),
        ]),
      ),
    );
  }
}
