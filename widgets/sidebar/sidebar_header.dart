import 'package:flutter/material.dart';
import '../../constants/design_system.dart';

/// Sidebar Header Widget
/// Contains logo and toggle button
class SidebarHeader extends StatelessWidget {
  final bool isExpanded;
  final VoidCallback onToggle;

  const SidebarHeader({
    super.key,
    required this.isExpanded,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120,
      padding: EdgeInsets.symmetric(horizontal: isExpanded ? 16 : 8),
      alignment: Alignment.centerLeft,
      decoration: BoxDecoration(
        color: DesignSystem.sidebarBgColor,
        border: Border(
          bottom: BorderSide(
            color: DesignSystem.neutralPale.withOpacity(0.8),
            width: 1.5,
          ),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: isExpanded
                ? MainAxisAlignment.spaceBetween
                : MainAxisAlignment.center,
            children: [
              if (isExpanded)
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: DesignSystem.pureWhite,
                          boxShadow: [
                            BoxShadow(
                              color: DesignSystem.primaryBlue.withOpacity(0.2),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                              spreadRadius: 1,
                            ),
                          ],
                        ),
                        child: Image.asset(
                          'assets/MarineGuard-Logo-launcher-icon.png',
                          height: 40,
                          width: 40,
                          errorBuilder: (context, error, stackTrace) {
                            return const Icon(
                              Icons.anchor,
                              size: 24,
                              color: DesignSystem.primaryBlue,
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Marine Guard',
                        style: TextStyle(
                          color: DesignSystem.neutralDark,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.2,
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.only(top: 6),
                        width: 120,
                        height: 2,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              DesignSystem.primaryBlue.withOpacity(0.1),
                              DesignSystem.primaryBlue.withOpacity(0.6),
                              DesignSystem.primaryBlue.withOpacity(0.1),
                            ],
                            stops: const [0.0, 0.5, 1.0],
                          ),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ],
                  ),
                )
              else
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: DesignSystem.pureWhite,
                    boxShadow: [
                      BoxShadow(
                        color: DesignSystem.primaryBlue.withOpacity(0.2),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                  child: Image.asset(
                    'assets/MarineGuard-Logo-launcher-icon.png',
                    height: 32,
                    width: 32,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(
                        Icons.anchor,
                        size: 20,
                        color: DesignSystem.primaryBlue,
                      );
                    },
                  ),
                ),
              if (isExpanded)
                IconButton(
                  icon: Icon(
                    isExpanded
                        ? Icons.menu_open_rounded
                        : Icons.menu_rounded,
                    color: DesignSystem.neutralDark,
                  ),
                  onPressed: onToggle,
                  tooltip: isExpanded ? 'Collapse sidebar' : 'Expand sidebar',
                ),
            ],
          ),
        ],
      ),
    );
  }
}

