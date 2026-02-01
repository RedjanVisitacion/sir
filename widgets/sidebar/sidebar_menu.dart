import 'package:flutter/material.dart';
import '../../admin_web_mirror_provider.dart';
import 'menu_item_widget.dart';
import 'section_header.dart';
import 'navigation_separator.dart';

/// Sidebar Menu Widget
/// Contains all navigation menu items
class SidebarMenu extends StatelessWidget {
  final AdminWebMirrorProvider provider;

  const SidebarMenu({
    super.key,
    required this.provider,
  });

  @override
  Widget build(BuildContext context) {
    final bool isExpanded = provider.isExpanded;

    return ListView(
      padding: EdgeInsets.symmetric(
        vertical: 8,
        horizontal: isExpanded ? 16 : 8,
      ),
      children: [
        if (isExpanded) const SectionHeader('Navigation Group A'),
        MenuItemWidget(
          title: 'Project Overview',
          icon: Icons.dashboard_outlined,
          index: 0,
          provider: provider,
        ),
        MenuItemWidget(
          title: 'Team Members',
          icon: Icons.people_outline_rounded,
          index: 1,
          provider: provider,
        ),
        const NavigationSeparator(),
        if (isExpanded) const SectionHeader('Navigation Group B'),
        MenuItemWidget(
          title: 'Analytics Hub',
          icon: Icons.assessment_outlined,
          index: 2,
          provider: provider,
        ),
        MenuItemWidget(
          title: 'Live Feed',
          icon: Icons.videocam_outlined,
          index: 3,
          provider: provider,
        ),
        const NavigationSeparator(),
        if (isExpanded) const SectionHeader('Navigation Group C'),
        MenuItemWidget(
          title: 'Content Moderation',
          icon: Icons.gavel_rounded,
          index: 4,
          provider: provider,
        ),
        MenuItemWidget(
          title: 'Learning Center',
          icon: Icons.school_outlined,
          index: 5,
          provider: provider,
        ),
        MenuItemWidget(
          title: 'System Preferences',
          icon: Icons.settings_outlined,
          index: 6,
          provider: provider,
        ),
        MenuItemWidget(
          title: 'Access Control',
          icon: Icons.admin_panel_settings_outlined,
          index: 7,
          provider: provider,
        ),
        SizedBox(height: isExpanded ? 12 : 8),
      ],
    );
  }
}

