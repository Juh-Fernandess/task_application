import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/red_bloc.dart';

class RedScreen extends StatelessWidget {
  const RedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Um BLoC controlando vermelho')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            BlocBuilder<RedBloc, RedState>(
              builder: (context, state) {
                return AnimatedContainer(
                  duration: const Duration(seconds: 1),
                  height: 140,
                  width: double.infinity,
                  color: Color.fromRGBO(state.amount, 0, 0, 1),
                );
              },
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                ElevatedButton(
                  onPressed: () => context.read<RedBloc>().add(SemRed()),
                  child: const Text('Sem Red'),
                ),
                ElevatedButton(
                  onPressed: () => context.read<RedBloc>().add(PoucoRed()),
                  child: const Text('Pouco Red'),
                ),
                ElevatedButton(
                  onPressed: () => context.read<RedBloc>().add(NormalRed()),
                  child: const Text('Normal Red'),
                ),
                ElevatedButton(
                  onPressed: () => context.read<RedBloc>().add(MuitoRed()),
                  child: const Text('Muito Red'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
