import 'package:flutter/material.dart';

import '../../core/widgets/coming_soon.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) => const ComingSoon(title: 'Progress', icon: Icons.insights_outlined);
}
