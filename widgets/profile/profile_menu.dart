import 'package:flutter/material.dart';
import '../../admin_web_mirror_provider.dart';
import '../../constants/design_system.dart';

/// Profile Menu Widget
/// Handles both mobile and desktop profile menu displays
class ProfileMenu {
  /// Mobile Profile Icon - Simple circular avatar
  static Widget mobile(
      {required BuildContext context, required AdminWebMirrorProvider provider}) {
    return PopupMenuButton<String>(
      offset: const Offset(0, 45),
      color: DesignSystem.pureWhite,
      elevation: 8,
      tooltip: 'Account',
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(DesignSystem.radiusM),
        side: BorderSide(
          color: DesignSystem.neutralPale.withOpacity(0.7),
          width: 1,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: DesignSystem.pureWhite,
          shape: BoxShape.circle,
          border: Border.all(
            color: DesignSystem.pureWhite.withOpacity(0.3),
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: DesignSystem.neutralDark.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        padding: const EdgeInsets.all(2),
        child: const CircleAvatar(
          radius: 18,
          backgroundColor: DesignSystem.primaryBlue,
          child: Icon(
            Icons.person_rounded,
            color: DesignSystem.pureWhite,
            size: 20,
          ),
        ),
      ),
      itemBuilder: (context) => _buildMenuItems(context),
      onSelected: (value) => _handleMenuAction(context, value),
    );
  }

  /// Desktop Profile Menu - Full profile menu with name
  static Widget desktop(
      {required BuildContext context, required AdminWebMirrorProvider provider}) {
    return PopupMenuButton<String>(
      offset: const Offset(0, 45),
      color: DesignSystem.pureWhite,
      elevation: 4,
      tooltip: 'Account Settings',
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(DesignSystem.radiusM),
        side: BorderSide(
          color: DesignSystem.neutralPale.withOpacity(0.7),
          width: 1,
        ),
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: DesignSystem.pureWhite.withOpacity(0.15),
          borderRadius: BorderRadius.circular(DesignSystem.radiusL),
        ),
        child: Row(
          children: [
            const CircleAvatar(
              radius: 16,
              backgroundColor: DesignSystem.primaryBlue,
              child: Icon(
                Icons.person_rounded,
                color: DesignSystem.pureWhite,
                size: 18,
              ),
            ),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'User Account',
                  style: TextStyle(
                    color: DesignSystem.pureWhite,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  'View Profile',
                  style: TextStyle(
                    color: DesignSystem.pureWhite.withOpacity(0.8),
                    fontSize: 11,
                  ),
                ),
              ],
            ),
            const SizedBox(width: 4),
            const Icon(
              Icons.arrow_drop_down,
              color: DesignSystem.pureWhite,
              size: 20,
            ),
          ],
        ),
      ),
      itemBuilder: (context) => _buildMenuItems(context),
      onSelected: (value) => _handleMenuAction(context, value),
    );
  }

  static List<PopupMenuItem<String>> _buildMenuItems(BuildContext context) {
    return [
      PopupMenuItem<String>(
        enabled: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const CircleAvatar(
                  radius: 20,
                  backgroundColor: DesignSystem.primaryBlue,
                  child: Icon(Icons.person_rounded, color: DesignSystem.pureWhite),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'User Account',
                        style: TextStyle(
                          color: DesignSystem.neutralDark,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Account Settings',
                        style: TextStyle(
                          color: DesignSystem.neutralDark,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Divider(
              color: DesignSystem.neutralPale.withOpacity(0.5),
              height: 1,
            ),
          ],
        ),
      ),
      PopupMenuItem<String>(
        value: 'profile',
        child: Row(
          children: [
            Icon(Icons.person_outline_rounded,
                color: DesignSystem.neutralDark, size: 20),
            const SizedBox(width: 12),
            const Text('Profile',
                style: TextStyle(color: DesignSystem.neutralDark)),
          ],
        ),
      ),
      PopupMenuItem<String>(
        value: 'settings',
        child: Row(
          children: [
            Icon(Icons.settings_outlined,
                color: DesignSystem.neutralDark, size: 20),
            const SizedBox(width: 12),
            const Text('Settings',
                style: TextStyle(color: DesignSystem.neutralDark)),
          ],
        ),
      ),
      PopupMenuItem<String>(
        value: 'logout',
        child: Row(
          children: [
            Icon(Icons.logout_rounded, color: Colors.red, size: 20),
            const SizedBox(width: 12),
            const Text('Logout', style: TextStyle(color: Colors.red)),
          ],
        ),
      ),
    ];
  }

  static void _handleMenuAction(BuildContext context, String value) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$value action - No functionality yet'),
        backgroundColor: DesignSystem.primaryBlue,
      ),
    );
  }
}

