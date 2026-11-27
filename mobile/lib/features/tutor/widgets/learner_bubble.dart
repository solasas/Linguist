import 'package:flutter/material.dart';

import '../../../design/design.dart';
import '../chat_message.dart';
import 'correction_tile.dart';

/// The learner's message (right, ink), with the tutor's corrections as a dashed editor's note underneath.
class LearnerBubble extends StatelessWidget {
  const LearnerBubble({super.key, required this.message, this.pending = false});

  final ChatMessage message;
  final bool pending;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width * 0.82),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Opacity(
              opacity: pending ? 0.6 : 1,
              child: Container(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
                decoration: const BoxDecoration(
                  color: Palette.ink,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(26),
                    topRight: Radius.circular(26),
                    bottomLeft: Radius.circular(26),
                    bottomRight: Radius.circular(6),
                  ),
                ),
                child: Text(message.text, style: Typo.body.copyWith(color: Palette.onInk, fontSize: 18)),
              ),
            ),
            if (message.corrections.isNotEmpty)
              Container(
                key: Key('corrections-${message.id}'),
                margin: const EdgeInsets.only(top: 10),
                child: CustomPaint(
                  painter: _DashedBorder(),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(18, 10, 18, 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [for (final c in message.corrections) CorrectionTile(correction: c)],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _DashedBorder extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final rrect = RRect.fromRectAndRadius(Offset.zero & size, const Radius.circular(22));
    canvas.drawRRect(rrect, Paint()..color = Palette.paperRaised);
    final paint = Paint()
      ..color = Palette.ink
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;
    for (final metric in (Path()..addRRect(rrect)).computeMetrics()) {
      for (var d = 0.0; d < metric.length; d += 9) {
        canvas.drawPath(metric.extractPath(d, d + 5), paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
