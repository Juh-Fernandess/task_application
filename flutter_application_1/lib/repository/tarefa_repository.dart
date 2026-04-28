import '../model/tarefa.dart';

class TarefaRepository {
  final List<Tarefa> _tarefas = [];

  List<Tarefa> obterTodas() => List.from(_tarefas);

  void adicionarTarefa(String titulo) {
    if (titulo.isNotEmpty) {
      _tarefas.add(Tarefa(titulo: titulo));
    }
  }

  void atualizarTarefa(int index, Tarefa tarefa) {
    if (index >= 0 && index < _tarefas.length) {
      _tarefas[index] = tarefa;
    }
  }

  void removerTarefa(int index) {
    if (index >= 0 && index < _tarefas.length) {
      _tarefas.removeAt(index);
    }
  }

  double calcularProgresso() {
    if (_tarefas.isEmpty) return 0.0;
    int tarefasConcluidas = _tarefas.where((t) => t.concluida).length;
    return tarefasConcluidas / _tarefas.length;
  }
}
