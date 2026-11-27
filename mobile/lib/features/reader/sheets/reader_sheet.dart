import 'package:flutter/material.dart';

import '../../../design/design.dart';

/// Opens a scrollable ink sheet (the word card, sentence explanation, summary, reading settings).
Future<void> showReaderSheet(BuildContext context, Widget child) => showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      useSafeArea: true,
      builder: (_) => ConstrainedBox(
        constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.75),
        child: DefaultTextStyle.merge(
          style: Typo.body.copyWith(color: Palette.onInk),
          child: IconTheme.merge(
            data: const IconThemeData(color: Palette.onInk),
            child: SingleChildScrollView(padding: const EdgeInsets.fromLTRB(26, 0, 26, 28), child: child),
          ),
        ),
      ),
    );
