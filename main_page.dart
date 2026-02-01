import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'admin_web_mirror_provider.dart';
import 'pages/placeholder_page.dart';
import 'constants/design_system.dart';
import 'widgets/sidebar/sidebar_widget.dart';
import 'widgets/appbar/app_bar_widget.dart';
import 'widgets/appbar_button.dart';

/// Mirrored Admin Web UI - Main Page
/// This mirrors the exact UI/UX of the admin web side navigation and appbar
///
/// Architecture:
/// - Separated into widgets/ folder for reusability
/// - Constants in constants/ folder
/// - Pages in pages/ folder
/// - Provider for state management
class AdminWebMirrorPage extends StatefulWidget {
  const AdminWebMirrorPage({super.key});

  @override
  State<AdminWebMirrorPage> createState() => _AdminWebMirrorPageState();
}

class _AdminWebMirrorPageState extends State<AdminWebMirrorPage> {
  bool _isAppBarVisible = true;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AdminWebMirrorProvider(),
      child: Scaffold(
        backgroundColor: DesignSystem.neutralWhite,
        body: Consumer<AdminWebMirrorProvider>(
          builder: (context, provider, child) {
            return Row(
              children: [
                // Sidebar
                SidebarWidget(provider: provider),
                // Main content area
                Expanded(
                  child: Stack(
                    children: [
                      Column(
                        children: [
                          // AppBar with waves
                          AppBarWidget(
                            isVisible: _isAppBarVisible,
                            onToggleVisibility: () {
                              setState(() {
                                _isAppBarVisible = !_isAppBarVisible;
                              });
                            },
                          ),
                          // Main content
                          Expanded(
                            child: PlaceholderPage(
                              pageTitle: provider.currentPageTitle,
                              pageIndex: provider.currentIndex,
                            ),
                          ),
                        ],
                      ),
                      // Restore AppBar button when hidden
                      if (!_isAppBarVisible)
                        RestoreAppBarButton(
                          onTap: () {
                            setState(() {
                              _isAppBarVisible = true;
                            });
                          },
                        ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
