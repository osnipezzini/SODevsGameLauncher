import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:configurator/shared/state/hardware_state.dart';
import 'widgets/license_info_card.dart';
import 'widgets/license_activation_card.dart';

class LicensePage extends StatelessWidget {
  const LicensePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Consumer<HardwareState>(
        builder: (context, hwState, child) {
          return const SingleChildScrollView(
            padding: EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                LicenseInfoCard(),
                SizedBox(height: 24),
                LicenseActivationCard(),
              ],
            ),
          );
        },
      ),
    );
  }
}
