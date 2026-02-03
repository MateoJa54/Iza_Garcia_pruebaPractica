import 'package:flutter/material.dart';
import '../atoms/app_text_field.dart';

class LabeledField extends StatelessWidget {
  const LabeledField({
    super.key,
    required this.label,
    required this.controller,
    required this.hint,
    this.keyboardType,
    this.prefixIcon,
    this.maxLength,
  });

  final String label;
  final TextEditingController controller;
  final String hint;
  final TextInputType? keyboardType;
  final IconData? prefixIcon;
  final int? maxLength;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: theme.labelLarge?.copyWith(fontWeight: FontWeight.w600)),
        const SizedBox(height: 8),
        AppTextField(
          controller: controller,
          hint: hint,
          keyboardType: keyboardType,
          prefixIcon: prefixIcon,
          maxLength: maxLength,
        ),
      ],
    );
  }
}
