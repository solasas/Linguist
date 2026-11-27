import 'package:flutter/material.dart';

import '../design/design.dart';

class NavItem {
  const NavItem(this.label, this.icon, this.key);

  final String label;
  final IconData icon;
  final String key;
}

/// Floating ink pill navigation: the active tab is a highlighter pill with icon and label,
/// the others are icons only (with a semantic label).
class FloatingNav extends StatelessWidget {
  const FloatingNav({super.key, required this.items, required this.selected, required this.onSelected});

  final List<NavItem> items;
  final int selected;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.paddingOf(context).bottom;
    return Padding(
      padding: EdgeInsets.fromLTRB(Space.navInset, 0, Space.navInset, bottom > 0 ? bottom : Space.navBottom),
      child: Container(
        height: Space.navHeight,
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Palette.ink,
          borderRadius: BorderRadius.circular(Radii.navPill),
          boxShadow: const [BoxShadow(color: Color(0x47121212), blurRadius: 40, offset: Offset(0, 18))],
        ),
        child: Row(children: [
          for (var i = 0; i < items.length; i++)
            Expanded(
              flex: i == selected ? 14 : 10,
              child: _NavButton(item: items[i], active: i == selected, onTap: () => onSelected(i)),
            ),
        ]),
      ),
    );
  }
}

class _NavButton extends StatelessWidget {
  const _NavButton({required this.item, required this.active, required this.onTap});

  final NavItem item;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: active,
      label: item.label,
      excludeSemantics: true,
      child: InkWell(
        key: Key(item.key),
        borderRadius: BorderRadius.circular(Radii.navPill),
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          decoration: BoxDecoration(
            gradient: active ? Palette.highlighter : null,
            borderRadius: BorderRadius.circular(Radii.navPill),
          ),
          child: Center(
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              Icon(item.icon, size: 22, color: active ? Palette.ink : Palette.onInkMuted),
              if (active) ...[
                const SizedBox(width: 8),
                Flexible(
                  child: Text(item.label, overflow: TextOverflow.fade, softWrap: false,
                      style: Typo.button.copyWith(fontWeight: FontWeight.w700, color: Palette.ink)),
                ),
              ],
            ]),
          ),
        ),
      ),
    );
  }
}
