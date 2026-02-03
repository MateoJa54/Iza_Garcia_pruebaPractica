import 'package:flutter/material.dart';

import '../atoms/app_button.dart';
import '../molecules/labeled_field.dart';
import '../molecules/segmented_picker.dart';

class GrapesForm extends StatefulWidget {
  const GrapesForm({
    super.key,
    required this.onCalculate,
    required this.onClear,
  });

  final void Function({
    required double priceInitial,
    required String type,
    required int size,
    required int kilos,
  }) onCalculate;

  final VoidCallback onClear;

  @override
  State<GrapesForm> createState() => _GrapesFormState();
}

class _GrapesFormState extends State<GrapesForm> {
  final _priceCtrl = TextEditingController();
  final _kilosCtrl = TextEditingController();

  String _type = 'A';
  String _size = '1';

  @override
  void dispose() {
    _priceCtrl.dispose();
    _kilosCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    final price = double.tryParse(_priceCtrl.text.trim()) ?? 0.0;
    final kilos = int.tryParse(_kilosCtrl.text.trim()) ?? 0;

    widget.onCalculate(
      priceInitial: price,
      type: _type,
      size: int.parse(_size),
      kilos: kilos,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        LabeledField(
          label: 'Precio inicial por kilo',
          controller: _priceCtrl,
          hint: 'Ej: 2.00',
          keyboardType: TextInputType.number,
          prefixIcon: Icons.attach_money,
        ),
        const SizedBox(height: 14),
        LabeledField(
          label: 'Kilos del embarque',
          controller: _kilosCtrl,
          hint: 'Ej: 10',
          keyboardType: TextInputType.number,
          prefixIcon: Icons.scale_outlined,
        ),
        const SizedBox(height: 14),
        SegmentedPicker(
          label: 'Tipo de uva',
          options: const ['A', 'B'],
          value: _type,
          onChanged: (v) => setState(() => _type = v),
        ),
        const SizedBox(height: 14),
        SegmentedPicker(
          label: 'Tamaño',
          options: const ['1', '2'],
          value: _size,
          onChanged: (v) => setState(() => _size = v),
        ),
        const SizedBox(height: 18),
        AppButton(
          text: 'Calcular',
          icon: Icons.calculate_outlined,
          onPressed: _submit,
        ),
        const SizedBox(height: 10),
        AppButton(
          text: 'Limpiar',
          icon: Icons.refresh,
          isPrimary: false,
          onPressed: () {
            _priceCtrl.clear();
            _kilosCtrl.clear();
            setState(() {
              _type = 'A';
              _size = '1';
            });
            widget.onClear();
          },
        ),
      ],
    );
  }
}
