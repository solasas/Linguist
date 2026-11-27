import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/progress/progress_repository.dart';
import 'floating_nav.dart';

/// The four main tabs under a floating ink nav; each tab keeps its own navigation stack.
/// Opening the Progress tab reloads its figures.
class AppShell extends ConsumerWidget {
  const AppShell({super.key, required this.shell});

  final StatefulNavigationShell shell;

  static const progressTab = 2;
  static const items = [
    NavItem('Edition', Icons.newspaper_outlined, 'nav-home'),
    NavItem('Words', Icons.filter_none, 'nav-vocabulary'),
    NavItem('Progress', Icons.bar_chart, 'nav-progress'),
    NavItem('Profile', Icons.person_outline, 'nav-profile'),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      extendBody: true, // content scrolls under the floating nav
      body: shell,
      bottomNavigationBar: FloatingNav(
        items: items,
        selected: shell.currentIndex,
        onSelected: (i) {
          if (i == progressTab) ref.invalidate(progressProvider); // fresh figures after learning
          shell.goBranch(i, initialLocation: i == shell.currentIndex);
        },
      ),
    );
  }
}
