import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/tarefa_bloc.dart';
import '../bloc/tarefa_event.dart';
import '../bloc/tarefa_state.dart';
import '../repository/tarefa_repository.dart';


class MyScreenTarefasDiarias extends StatelessWidget {
  const MyScreenTarefasDiarias({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => TarefaBloc(repository: TarefaRepository())
        ..add(const CarregarTarefasEvent()),
      child: const TarefasContent(),
    );
  }
}

class TarefasContent extends StatelessWidget {
  const TarefasContent({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TarefaBloc, TarefaState>(
      builder: (context, state) {
        if (state is TarefaInitial) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is TarefaCarregado) {
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                // --- CABEÇALHO: PROGRESSO ---
                Text(
                  "Progresso do dia: ${(state.progresso * 100).toInt()}%",
                  style: const TextStyle(
                      fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),

                // Slider somente leitura (IgnorePointer bloqueia o toque do usuário)
                IgnorePointer(
                  child: Slider(
                    min: 0,
                    max: 1,
                    value: state.progresso,
                    onChanged: (double value) {
                      // Não faz nada pois está ignorando o ponteiro
                    },
                  ),
                ),

                const Divider(height: 30, thickness: 2),

                // --- CAMPO DE ENTRADA ---
                const CampoEntradaTarefa(),

                const SizedBox(height: 20),

                // --- LISTA DE TAREFAS DINÂMICA ---
                Expanded(
                  child: state.tarefas.isEmpty
                      ? const Center(
                          child: Text(
                            "Nenhuma tarefa adicionada ainda.\nVamos ser produtivos hoje?",
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.grey, fontSize: 16),
                          ),
                        )
                      : ListView.builder(
                          itemCount: state.tarefas.length,
                          itemBuilder: (context, index) {
                            return Card(
                              elevation: 2,
                              margin: const EdgeInsets.symmetric(vertical: 4),
                              child: CheckboxListTile(
                                title: Text(
                                  state.tarefas[index].titulo,
                                  style: TextStyle(
                                    fontSize: 16,
                                    // Risco no texto se estiver concluída
                                    decoration:
                                        state.tarefas[index].concluida
                                            ? TextDecoration.lineThrough
                                            : TextDecoration.none,
                                    color: state.tarefas[index].concluida
                                        ? Colors.grey
                                        : Colors.black,
                                  ),
                                ),
                                value: state.tarefas[index].concluida,
                                onChanged: (bool? value) {
                                  context.read<TarefaBloc>().add(
                                        AtualizarTarefaEvent(index, value ?? false),
                                      );
                                },
                              ),
                            );
                          },
                        ),
                )
              ],
            ),
          );
        }

        if (state is TarefaErro) {
          return Center(child: Text('Erro: ${state.mensagem}'));
        }

        return const Center(child: Text('Estado desconhecido'));
      },
    );
  }
}

class CampoEntradaTarefa extends StatefulWidget {
  const CampoEntradaTarefa({Key? key}) : super(key: key);

  @override
  State<CampoEntradaTarefa> createState() => _CampoEntradaTarefaState();
}

class _CampoEntradaTarefaState extends State<CampoEntradaTarefa> {
  late TextEditingController controller;

  @override
  void initState() {
    super.initState();
    controller = TextEditingController();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void _adicionarTarefa() {
    String texto = controller.text.trim();
    if (texto.isNotEmpty) {
      context.read<TarefaBloc>().add(AdicionarTarefaEvent(texto));
      controller.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: controller,
            decoration: const InputDecoration(
              labelText: "O que você precisa fazer hoje?",
              border: OutlineInputBorder(),
            ),
            // Adiciona a tarefa ao pressionar "Enter" no teclado
            onSubmitted: (value) => _adicionarTarefa(),
          ),
        ),
        const SizedBox(width: 10),
        ElevatedButton(
          onPressed: _adicionarTarefa,
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
          ),
          child: const Text("Adicionar"),
        ),
      ],
    );
  }
}
