import 'package:flutter/material.dart';
import '../../constants/design_system.dart';

/// Sidebar Footer Widget
/// Bottom branding section
class SidebarFooter extends StatelessWidget {
  final bool isExpanded;

  const SidebarFooter({
    super.key,
    required this.isExpanded,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(isExpanded ? 12 : 6),
      decoration: BoxDecoration(
        color: DesignSystem.sidebarBgColor,
        border: Border(
          top: BorderSide(
            color: DesignSystem.sidebarDividerColor,
            width: 1,
          ),
        ),
      ),
      child: isExpanded
          ? Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: DesignSystem.menuLabelColor.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Image.asset(
                    'assets/MarineGuard-Logo-light.jpg',
                    width: 10,
                    height: 10,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Icon(
                        Icons.anchor,
                        size: 10,
                        color: DesignSystem.menuLabelColor,
                      );
                    },
                  ),
                ),
                const SizedBox(width: 5),
                Text(
                  'Admin Panel v1.0',
                  style: TextStyle(
                    color: DesignSystem.menuLabelColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            )
          : Center(
              child: Container(
                padding: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: DesignSystem.menuLabelColor.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Image.asset(
                  'assets/MarineGuard-Logo-light.jpg',
                  width: 12,
                  height: 12,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Icon(
                      Icons.anchor,
                      size: 12,
                      color: DesignSystem.menuLabelColor,
                    );
                  },
                ),
              ),
            ),
    );
  }
}

