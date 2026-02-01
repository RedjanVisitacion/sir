import 'package:flutter/material.dart';
import '../../constants/design_system.dart';

/// Static Notification Bell Widget
/// Simple bell icon without provider connections
class NotificationBell extends StatelessWidget {
  const NotificationBell({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Notifications - No functionality yet'),
              backgroundColor: DesignSystem.primaryBlue,
            ),
          );
        },
        borderRadius: BorderRadius.circular(DesignSystem.radiusM),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          padding: const EdgeInsets.all(8),
          child: Icon(
            Icons.notifications_outlined,
            color: Colors.grey[700],
            size: 22,
          ),
        ),
      ),
    );
  }
}

