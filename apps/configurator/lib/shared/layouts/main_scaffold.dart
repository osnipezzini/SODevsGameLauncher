import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_frontend/shared_frontend.dart';
import 'package:go_router/go_router.dart';
import 'package:configurator/shared/state/hardware_state.dart';
import 'package:configurator/l10n/app_localizations.dart';
import 'widgets/nav_item.dart';

class MainScaffold extends StatefulWidget {
  final Widget child;
  final String currentPath;

  const MainScaffold({
    super.key,
    required this.child,
    required this.currentPath,
  });

  @override
  State<MainScaffold> createState() => _MainScaffoldState();
}

class _MainScaffoldState extends State<MainScaffold> {
  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: colors.bgMain,
      body: Row(
        children: [
          // Sidebar
          Container(
            width: 200,
            decoration: BoxDecoration(
              color: colors.bgSidebar,
              border: Border(right: BorderSide(color: colors.border)),
            ),
            child: Column(
              children: [
                _buildBrand(colors),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(
                      vertical: 12,
                      horizontal: 12,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        NavItem(
                          icon: Icons.bar_chart_rounded,
                          label: l10n.tabsMonitor,
                          isSelected: widget.currentPath.startsWith('/monitor'),
                          onTap: () => context.go('/monitor'),
                        ),
                        NavItem(
                          icon: Icons.bolt_rounded,
                          label: l10n.tabsEffects,
                          isSelected: widget.currentPath.startsWith('/effects'),
                          onTap: () => context.go('/effects'),
                        ),
                        NavItem(
                          icon: Icons.settings_applications_rounded,
                          label: l10n.tabsHardware,
                          isSelected: widget.currentPath.startsWith(
                            '/hardware',
                          ),
                          onTap: () => context.go('/hardware'),
                        ),
                        NavItem(
                          icon: Icons.electrical_services_rounded,
                          label: l10n.tabsProtocol,
                          isSelected: widget.currentPath.startsWith(
                            '/protocol',
                          ),
                          onTap: () => context.go('/protocol'),
                        ),
                        NavItem(
                          icon: Icons.push_pin_rounded,
                          label: l10n.tabsPins,
                          isSelected: widget.currentPath.startsWith('/pins'),
                          onTap: () => context.go('/pins'),
                        ),
                        NavItem(
                          icon: Icons.radio_button_checked_rounded,
                          label: l10n.tabsButtons,
                          isSelected: widget.currentPath.startsWith('/buttons'),
                          onTap: () => context.go('/buttons'),
                        ),
                        NavItem(
                          icon: Icons.gamepad_rounded,
                          label: l10n.tabsInputs,
                          isSelected: widget.currentPath.startsWith('/inputs'),
                          onTap: () => context.go('/inputs'),
                        ),
                        NavItem(
                          icon: Icons.vpn_key_rounded,
                          label: l10n.tabsLicense,
                          isSelected: widget.currentPath.startsWith('/license'),
                          onTap: () => context.go('/license'),
                        ),
                        NavItem(
                          icon: Icons.build_rounded,
                          label: l10n.tabsTools,
                          isSelected: widget.currentPath.startsWith('/tools'),
                          onTap: () => context.go('/tools'),
                        ),
                        NavItem(
                          icon: Icons.receipt_long_rounded,
                          label: l10n.tabsLogs,
                          isSelected: widget.currentPath.startsWith('/logs'),
                          onTap: () => context.go('/logs'),
                        ),
                        const SizedBox(height: 16),
                        NavItem(
                          icon: Icons.settings_rounded,
                          label: l10n.tabsSettings,
                          isSelected: widget.currentPath.startsWith(
                            '/settings',
                          ),
                          onTap: () => context.go('/settings'),
                        ),
                      ],
                    ),
                  ),
                ),
                _buildFooter(colors, l10n),
              ],
            ),
          ),

          // Main Content
          Expanded(child: widget.child),
        ],
      ),
    );
  }

  Widget _buildBrand(AppColors colors) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: colors.border)),
      ),
      child: Column(
        children: [
          Image.asset(
            'assets/images/logo_app.png',
            width: 48,
            height: 48,
            filterQuality: FilterQuality.medium,
          ),
          const SizedBox(height: 12),
          Text(
            'FFBeast UI',
            style: TextStyle(
              fontFamily: 'Outfit',
              fontWeight: FontWeight.w800,
              color: colors.accent,
              fontSize: 18,
              letterSpacing: 1,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooter(AppColors colors, AppLocalizations l10n) {
    return Consumer<HardwareState>(
      builder: (context, hwState, child) {
        final isConnected = hwState.isConnected;
        final color = isConnected ? colors.success : colors.danger;
        final text = isConnected
            ? l10n.statusConnected
            : l10n.statusDisconnected;

        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            border: Border(top: BorderSide(color: colors.border)),
          ),
          child: Row(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                  boxShadow: [BoxShadow(color: color, blurRadius: 4)],
                ),
              ),
              const SizedBox(width: 10),
              Text(
                text,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: colors.textDim,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
