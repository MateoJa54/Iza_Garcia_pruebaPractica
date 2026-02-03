import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/routes/app_routes.dart';
import '../../model/palindrome_input.dart';
import '../../viewmodel/palindrome_viewmodel.dart';
import '../widgets/atoms/app_title.dart';
import '../widgets/molecules/result_card.dart';
import '../widgets/organisms/palindrome_form.dart';

class PalindromePage extends StatelessWidget {
  const PalindromePage({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<PalindromeViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ejercicio 2 - Palíndromo'),
        actions: [
          IconButton(
            tooltip: 'Ir a Uvas',
            onPressed: () => Navigator.pushNamed(context, AppRoutes.grapes),
            icon: const Icon(Icons.navigate_before),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const AppTitle(
              title: 'Evaluar palabra palíndroma',
              subtitle: 'Escribe una palabra y verifica si se lee igual al revés.',
              icon: Icons.spellcheck_outlined,
            ),
            const SizedBox(height: 16),

            PalindromeForm(
              onEvaluate: (word) {
                final input = PalindromeInput(word: word);
                context.read<PalindromeViewModel>().evaluate(input);
              },
              onClear: () => context.read<PalindromeViewModel>().clear(),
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
