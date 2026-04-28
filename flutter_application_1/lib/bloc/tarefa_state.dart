import '../model/tarefa.dart';

// Estados
abstract class TarefaState {
  const TarefaState();
}

class TarefaInitial extends TarefaState {
  const TarefaInitial();
}

class TarefaCarregado extends TarefaState {
  final List<Tarefa> tarefas;
  final double progresso;

  const TarefaCarregado({
    required this.tarefas,
    required this.progresso,
  });

  TarefaCarregado copyWith({List<Tarefa>? tarefas, double? progresso}) {
    return TarefaCarregado(
      tarefas: tarefas ?? this.tarefas,
      progresso: progresso ?? this.progresso,
    );
  }
}

class TarefaErro extends TarefaState {
  final String mensagem;
  const TarefaErro(this.mensagem);
}
