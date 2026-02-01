import 'package:flutter/material.dart';
import '../../constants/design_system.dart';
import '../wave_painter.dart';
import 'app_bar_content.dart';

/// AppBar Widget with wave decoration
/// Matches the exact design of the admin web AppBar
class AppBarWidget extends StatelessWidget {
  final bool isVisible;
  final VoidCallback onToggleVisibility;

  const AppBarWidget({
    super.key,
    required this.isVisible,
    required this.onToggleVisibility,
  });

  @override
  Widget build(BuildContext context) {
    if (!isVisible) return const SizedBox.shrink();

    return Container(
      height: DesignSystem.appBarHeight,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            DesignSystem.appBarStartColor,
            DesignSystem.appBarEndColor,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: DesignSystem.neutralDark.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Wave decoration (custom painter)
          Positioned.fill(
            child: CustomPaint(
              painter: WavePainter(),
            ),
          ),
          // AppBar content
          AppBarContent(onToggleVisibility: onToggleVisibility),
        ],
      ),
    );
  }
}

