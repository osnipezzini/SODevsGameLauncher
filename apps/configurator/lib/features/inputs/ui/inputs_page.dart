import 'package:flutter/material.dart';
import 'widgets/inputs_section.dart';

class InputsPage extends StatelessWidget {
  const InputsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.transparent,
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24),
        child: InputsSection(),
      ),
    );
  }
}
