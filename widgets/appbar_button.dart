import 'package:flutter/material.dart';
import '../constants/design_system.dart';

/// Restore AppBar Button Widget
/// Floating button to restore hidden AppBar
class RestoreAppBarButton extends StatelessWidget {
  final VoidCallback onTap;

  const RestoreAppBarButton({
    super.key,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 8,
      right: 8,
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(DesignSystem.radiusRound),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(DesignSystem.radiusRound),
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  DesignSystem.appBarStartColor,
                  DesignSystem.appBarEndColor,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: DesignSystem.neutralDark.withOpacity(0.2),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: const Icon(
              Icons.expand_more_rounded,
              color: DesignSystem.pureWhite,
              size: 20,
            ),
          ),
        ),
      ),
    );
  }
}

