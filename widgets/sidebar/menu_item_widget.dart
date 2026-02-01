import 'package:flutter/material.dart';
import '../../admin_web_mirror_provider.dart';
import '../../constants/design_system.dart';
import 'menu_icon.dart';

/// Menu Item Widget
/// Individual navigation menu item with icon and text
class MenuItemWidget extends StatelessWidget {
  final String title;
  final IconData icon;
  final int index;
  final AdminWebMirrorProvider provider;

  const MenuItemWidget({
    super.key,
    required this.title,
    required this.icon,
    required this.index,
    required this.provider,
  });

  @override
  Widget build(BuildContext context) {
    final bool isSelected = provider.currentIndex == index;
    final bool isExpanded = provider.isExpanded;

    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: 4,
        horizontal: isExpanded ? 0 : 5,
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(DesignSystem.radiusM),
        child: InkWell(
          onTap: () => provider.setCurrentIndex(index),
          borderRadius: BorderRadius.circular(DesignSystem.radiusM),
          splashColor: DesignSystem.selectedItemColor.withOpacity(0.1),
          highlightColor: Colors.transparent,
          hoverColor: DesignSystem.selectedItemColor.withOpacity(0.05),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOutCirc,
            padding: EdgeInsets.symmetric(
              vertical: 10,
              horizontal: isExpanded ? 12 : 0,
            ),
            decoration: BoxDecoration(
              color: isSelected
                  ? DesignSystem.selectedItemColor.withOpacity(0.1)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(DesignSystem.radiusM),
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: DesignSystem.selectedItemColor.withOpacity(0.15),
                        blurRadius: 6,
                        spreadRadius: 1,
                        offset: const Offset(0, 2),
                      ),
                    ]
                  : null,
            ),
            child: isExpanded
                ? Row(
                    children: [
                      MenuIcon(icon: icon, isSelected: isSelected),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              title,
                              style: TextStyle(
                                color: isSelected
                                    ? DesignSystem.selectedItemColor
                                    : DesignSystem.sidebarTextColor,
                                fontSize: 14,
                                fontWeight: isSelected
                                    ? FontWeight.w600
                                    : FontWeight.normal,
                              ),
                            ),
                            if (isSelected)
                              Text(
                                'Active',
                                style: TextStyle(
                                  color: DesignSystem.selectedItemColor
                                      .withOpacity(0.6),
                                  fontSize: 10,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                          ],
                        ),
                      ),
                      if (isSelected)
                        Icon(
                          Icons.arrow_forward_ios_rounded,
                          size: 12,
                          color: DesignSystem.selectedItemColor.withOpacity(0.7),
                        ),
                    ],
                  )
                : MenuIcon(icon: icon, isSelected: isSelected, size: 22),
          ),
        ),
      ),
    );
  }
}

