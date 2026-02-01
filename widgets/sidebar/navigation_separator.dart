import 'package:flutter/material.dart';
import '../../constants/design_system.dart';

/// Navigation Separator Widget
/// Divider between menu sections
class NavigationSeparator extends StatelessWidget {
  const NavigationSeparator({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      height: 1,
      color: DesignSystem.sidebarDividerColor,
    );
  }
}

