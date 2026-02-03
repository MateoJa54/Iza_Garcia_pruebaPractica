import 'package:flutter/material.dart';

import '../atoms/app_button.dart';
import '../molecules/labeled_field.dart';

class PalindromeForm extends StatefulWidget {
  const PalindromeForm({
    super.key,
    required this.onEvaluate,
    required this.onClear,
  });

  final void Function(String word) onEvaluate;
  final VoidCallback onClear;

  @override
  State<PalindromeForm> createState() => _PalindromeFormState();
}

class _PalindromeFormState extends State<PalindromeForm> {
  final _wordCtrl = TextEditingController();

  @override
  void dispose() {
    _wordCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    widget.onEvaluate(_wordCtrl.text);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        LabeledField(
          label: 'Palabra',
          controller: _wordCtrl,
          hint: 'Ej: reconocer',
          keyboardType: TextInputType.text,
          prefixIcon: Icons.text_fields,
          maxLength: 30,
        ),
        const SizedBox(height: 18),
        AppButton(
          text: 'Evaluar',
          icon: Icons.search,
          onPressed: _submit,
        ),
        const SizedBox(height: 10),
        AppButton(
          text: 'Limpiar',
          icon: Icons.refresh,
          isPrimary: false,
          onPressed: () {
            _wordCtrl.clear();
            widget.onClear();
          },
        ),
      ],
    );
  }
}
