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

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colors.bgCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colors.border),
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
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Bar container
          Container(
            height: 8,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(4),
            ),
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: torquePercent / 100.0,
              child: Container(
                decoration: BoxDecoration(
                  color: colors.accent,
                  borderRadius: BorderRadius.circular(4),
                  boxShadow: [
                    BoxShadow(
                      color: colors.accent.withValues(alpha: 0.5),
                      blurRadius: 8,
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Column(
            children: [
              Text(
                '${torquePercent.toStringAsFixed(1)}%',
                style: AppTextStyles.monoDisplay.copyWith(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                '${torqueNm.toStringAsFixed(2)} Nm',
                style: AppTextStyles.monoSmall.copyWith(
                  color: colors.accent,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
