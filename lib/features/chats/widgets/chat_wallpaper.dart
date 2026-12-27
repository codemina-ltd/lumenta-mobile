import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';

/// The thread's background. The design system draws the thread on the plain
/// surface colour (no pattern), so this is a flat box.
class ChatWallpaper extends StatelessWidget {
  const ChatWallpaper({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(color: context.lm.surface, child: child);
  }
}
