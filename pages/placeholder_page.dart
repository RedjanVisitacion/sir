import 'package:flutter/material.dart';

/// Placeholder page that shows "No functionality yet" message
/// This is displayed for all navigation items until functionality is implemented
class PlaceholderPage extends StatelessWidget {
  final String pageTitle;
  final int pageIndex;

  const PlaceholderPage({
    super.key,
    required this.pageTitle,
    required this.pageIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF8FAFC),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icon based on page
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: const Color(0xFF1976D2).withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                _getIconForPage(pageIndex),
                size: 64,
                color: const Color(0xFF1976D2),
              ),
            ),
            const SizedBox(height: 32),
            Text(
              pageTitle,
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Color(0xFF102A43),
                letterSpacing: -0.5,
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.orange.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: Colors.orange.withOpacity(0.3),
                  width: 1,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.info_outline_rounded,
                    color: Colors.orange.shade700,
                    size: 20,
                  ),
                  const SizedBox(width: 12),
                  Text(
                    'No functionality yet',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Colors.orange.shade700,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            Text(
              'This page is coming soon',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getIconForPage(int index) {
    switch (index) {
      case 0:
        return Icons.dashboard_rounded;
      case 1:
        return Icons.people_alt_rounded;
      case 2:
        return Icons.assessment_rounded;
      case 3:
        return Icons.videocam_rounded;
      case 4:
        return Icons.gavel_rounded;
      case 5:
        return Icons.school_rounded;
      case 6:
        return Icons.settings_rounded;
      case 7:
        return Icons.admin_panel_settings_rounded;
      default:
        return Icons.dashboard_rounded;
    }
  }
}

