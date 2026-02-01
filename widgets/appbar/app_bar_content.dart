import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../admin_web_mirror_provider.dart';
import '../../constants/design_system.dart';
import 'notification_bell.dart';
import '../profile/profile_menu.dart';

/// AppBar Content Widget
/// Contains the title, subtitle, and action buttons
class AppBarContent extends StatelessWidget {
  final VoidCallback onToggleVisibility;

  const AppBarContent({
    super.key,
    required this.onToggleVisibility,
  });

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AdminWebMirrorProvider>(context);
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 800;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 8.0),
      child: Row(
        children: [
          // Page title and subtitle
          _buildPageTitle(provider),
          const Spacer(),
          // Action buttons section
          Row(
            children: [
              _buildCollapseButton(onToggleVisibility),
              const SizedBox(width: 12),
              const NotificationBell(),
              const SizedBox(width: 12),
              // Profile menu - responsive
              isMobile
                  ? ProfileMenu.mobile(context: context, provider: provider)
                  : ProfileMenu.desktop(context: context, provider: provider),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPageTitle(AdminWebMirrorProvider provider) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            _getIconForCurrentPage(provider.currentIndex),
            const SizedBox(width: 8),
            Text(
              provider.currentPageTitle,
              style: const TextStyle(
                color: DesignSystem.pureWhite,
                fontSize: 20,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
        const SizedBox(height: 2),
        Text(
          provider.currentPageSubtitle,
          style: TextStyle(
            color: DesignSystem.pureWhite.withOpacity(0.8),
            fontSize: 12,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }

  Widget _getIconForCurrentPage(int index) {
    IconData iconData;
    switch (index) {
      case 0:
        iconData = Icons.dashboard_rounded;
        break;
      case 1:
        iconData = Icons.people_alt_rounded;
        break;
      case 2:
        iconData = Icons.assessment_rounded;
        break;
      case 3:
        iconData = Icons.videocam_rounded;
        break;
      case 4:
        iconData = Icons.gavel_rounded;
        break;
      case 5:
        iconData = Icons.school_rounded;
        break;
      case 6:
        iconData = Icons.settings_rounded;
        break;
      case 7:
        iconData = Icons.admin_panel_settings_rounded;
        break;
      default:
        iconData = Icons.dashboard_rounded;
    }
    return Icon(iconData, color: DesignSystem.pureWhite, size: 26);
  }

  Widget _buildCollapseButton(VoidCallback onTap) {
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(DesignSystem.radiusRound),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(DesignSystem.radiusRound),
        child: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: DesignSystem.pureWhite.withOpacity(0.15),
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.expand_less_rounded,
            color: DesignSystem.pureWhite,
            size: 20,
          ),
        ),
      ),
    );
  }
}

