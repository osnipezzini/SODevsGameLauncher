import 'package:flutter/material.dart';
import 'package:configurator/l10n/app_localizations.dart';
import 'package:shared_frontend/shared_frontend.dart';
import 'package:configurator/shared/theme/app_text_styles.dart';

class TorqueIndicator extends StatelessWidget {
  final int torque;
  final int powerLimit;
  final int effectStrength;

  const TorqueIndicator({
    super.key,
    required this.torque,
    this.powerLimit = 100,
    this.effectStrength = 100,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = AppLocalizations.of(context)!;

    // Scale torque: 10000 = 100%
    final double torquePercent = (torque.abs() / 10000.0).clamp(0.0, 1.0) * 100;

    // Convert to Nm
    // Motor max: 15 Nm
    const double motorMaxTorqueNm = 15.0;
    final double powerScale = powerLimit / 100.0;
    final double effectScale = effectStrength / 100.0;
    final double combinedScale = powerScale * effectScale;
    final double maxTorque = combinedScale * motorMaxTorqueNm;
    final double torqueNm = (torquePercent / 100.0) * maxTorque;

    final bool isNegative = torque < 0;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.bgCard,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: colors.border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.monitorTorqueTitle.toUpperCase(),
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: colors.textDim,
                  letterSpacing: 1.2,
                  fontWeight: FontWeight.w800,
                  fontSize: 10,
                ),
              ),
              Icon(
                isNegative
                    ? Icons.subdirectory_arrow_left
                    : Icons.subdirectory_arrow_right,
                size: 14,
                color: colors.textDim.withValues(alpha: 0.5),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Bidirectional or just positive?
          // Vue version has a "meter" that fills from left.
          // Let's use a dual-colored bar or a nice gradient.
          Stack(
            children: [
              // Background track
              Container(
                height: 12,
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(
                    color: colors.border.withValues(alpha: 0.2),
                  ),
                ),
              ),

              // Active Fill
              FractionallySizedBox(
                alignment: Alignment.centerLeft,
                widthFactor: torquePercent / 100.0,
                child: Container(
                  height: 12,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        colors.accent.withValues(alpha: 0.8),
                        colors.accent,
                      ],
                    ),
                    borderRadius: BorderRadius.circular(6),
                    boxShadow: [
                      BoxShadow(
                        color: colors.accent.withValues(alpha: 0.4),
                        blurRadius: 10,
                        spreadRadius: -2,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${torqueNm.toStringAsFixed(2)} Nm',
                    style: AppTextStyles.monoDisplay.copyWith(
                      fontSize: 22,
                      color: colors.accent,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(
                    l10n.monitorTorqueTitle.toUpperCase(),
                    style: TextStyle(
                      color: colors.textDim,
                      fontSize: 9,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '${torquePercent.toStringAsFixed(1)}%',
                    style: AppTextStyles.monoSmall.copyWith(
                      fontSize: 16,
                      color: colors.textMain,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    "LOAD",
                    style: TextStyle(
                      color: colors.textDim,
                      fontSize: 9,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
