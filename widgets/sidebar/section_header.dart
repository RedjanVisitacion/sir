import 'package:flutter/material.dart';
import '../../constants/design_system.dart';

/// Section Header Widget
/// Header text for menu sections
class SectionHeader extends StatelessWidget {
  final String title;

  const SectionHeader(this.title, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 20, bottom: 8, left: 4, right: 4),
      child: Text(
        title,
        style: TextStyle(
          color: DesignSystem.neutralMid.withOpacity(0.7),
          fontSize: 11,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.8,
        ),
      ),
    );
  }
}

