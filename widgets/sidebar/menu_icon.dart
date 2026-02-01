import 'package:flutter/material.dart';
import '../../constants/design_system.dart';

/// Menu Icon Widget
/// Icon container for menu items with selection state
class MenuIcon extends StatelessWidget {
  final IconData icon;
  final bool isSelected;
  final double size;

  const MenuIcon({
    super.key,
    required this.icon,
    required this.isSelected,
    this.size = 18,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      decoration: BoxDecoration(
        color: isSelected ? DesignSystem.selectedItemColor : DesignSystem.pureWhite,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: isSelected
              ? DesignSystem.selectedItemColor.withOpacity(0.2)
              : DesignSystem.sidebarDividerColor,
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: isSelected
                ? DesignSystem.selectedItemColor.withOpacity(0.4)
                : DesignSystem.neutralDark.withOpacity(0.08),
            blurRadius: isSelected ? 8 : 5,
            spreadRadius: isSelected ? 1 : 0,
            offset: isSelected ? const Offset(0, 3) : const Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.all(10),
      child: Icon(
        icon,
        size: size,
        color: isSelected ? Colors.white : DesignSystem.selectedItemColor,
      ),
    );
  }
}

