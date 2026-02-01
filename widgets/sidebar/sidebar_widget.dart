import 'package:flutter/material.dart';
import '../../admin_web_mirror_provider.dart';
import '../../constants/design_system.dart';
import 'sidebar_header.dart';
import 'sidebar_menu.dart';
import 'sidebar_footer.dart';

/// Sidebar Widget
/// Main sidebar container with header, menu, and footer
class SidebarWidget extends StatelessWidget {
  final AdminWebMirrorProvider provider;

  const SidebarWidget({
    super.key,
    required this.provider,
  });

  @override
  Widget build(BuildContext context) {
    final bool isExpanded = provider.isExpanded;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOutQuart,
      width: isExpanded
          ? DesignSystem.sidebarExpandedWidth
          : DesignSystem.sidebarCollapsedWidth,
      child: Container(
        width: isExpanded
            ? DesignSystem.sidebarExpandedWidth
            : DesignSystem.sidebarCollapsedWidth,
        decoration: BoxDecoration(
          color: DesignSystem.sidebarBgColor,
          border: Border(
            right: BorderSide(
              color: DesignSystem.neutralPale.withOpacity(0.8),
              width: 1.5,
            ),
          ),
        ),
        child: Column(
          children: [
            // Sidebar header with logo
            SidebarHeader(
              isExpanded: isExpanded,
              onToggle: () => provider.toggleSidebar(),
            ),
            // Menu items
            Expanded(
              child: SidebarMenu(provider: provider),
            ),
            // Footer branding
            SidebarFooter(isExpanded: isExpanded),
          ],
        ),
      ),
    );
  }
}

