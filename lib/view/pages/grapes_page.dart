import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/routes/app_routes.dart';
import '../../model/grape_input.dart';
import '../../viewmodel/grapes_viewmodel.dart';
import '../widgets/atoms/app_title.dart';
import '../widgets/molecules/result_card.dart';
import '../widgets/organisms/grapes_form.dart';

class GrapesPage extends StatelessWidget {
  const GrapesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<GrapesViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ejercicio 1 - Uvas'),
        actions: [
          IconButton(
            tooltip: 'Ir a Palíndromo',
            onPressed: () => Navigator.pushNamed(context, AppRoutes.palindrome),
            icon: const Icon(Icons.navigate_next),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const AppTitle(
              title: 'Cálculo de pago por embarque',
              subtitle:
                  'Ingresa el precio inicial, kilos, tipo y tamaño para calcular el total.',
              icon: Icons.local_florist_outlined,
            ),
            const SizedBox(height: 16),

            GrapesForm(
              onCalculate: ({
                required double priceInitial,
                required String type,
                required int size,
                required int kilos,
              }) {
                final input = GrapeInput(
                  priceInitial: priceInitial,
                  type: type,
                  size: size,
                  kilos: kilos,
                );
                context.read<GrapesViewModel>().calculate(input);
              },
              onClear: () => context.read<GrapesViewModel>().clear(),
            ),

            const SizedBox(height: 16),

            if (vm.error != null)
              ResultCard(
                title: 'Error',
                message: vm.error!,
                isError: true,
              ),

            if (vm.result != null)
              ResultCard(
                title: 'Resultado',
                message: vm.result!.message,
              ),
          ],
        ),
      ),
    );
  }
}
