import 'package:flutter/material.dart';

import '../../../design/design.dart';

/// Opens a paper sheet at the bottom, full width, that scrolls when long.
Future<void> showReaderSheet(BuildContext context, Widget child) => showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => ConstrainedBox(
        constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.8),
        child: DefaultTextStyle.merge(
          style: Typo.body(16, color: Signal.textOnPaper),
          child: IconTheme.merge(
            data: const IconThemeData(color: Signal.textOnPaper),
            child: SingleChildScrollView(padding: const EdgeInsets.fromLTRB(Space.screen, 22, Space.screen, 26), child: child),
          ),
        ),
      ),
    );

/// A sheet's top row: a label on the left and a close button on the right.
class SheetHeader extends StatelessWidget {
  const SheetHeader(this.label, {super.key});

  final String label;

  @override
  Widget build(BuildContext context) => Row(children: [
        Expanded(child: Label(label, color: Signal.textOnPaperMuted)),
        SizedBox(
          width: Space.minTouch,
          height: Space.minTouch,
          child: IconButton(
            tooltip: 'Close',
            padding: EdgeInsets.zero,
            alignment: Alignment.centerRight,
            onPressed: () => Navigator.of(context).maybePop(),
            icon: const Icon(Icons.close, color: Signal.textOnPaper),
          ),
        ),
      ]);
}
