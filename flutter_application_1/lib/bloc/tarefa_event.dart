// Eventos
abstract class TarefaEvent {
  const TarefaEvent();
}

class AdicionarTarefaEvent extends TarefaEvent {
  final String titulo;
  const AdicionarTarefaEvent(this.titulo);
}

class AtualizarTarefaEvent extends TarefaEvent {
  final int index;
  final bool concluida;
  const AtualizarTarefaEvent(this.index, this.concluida);
}

class RemoverTarefaEvent extends TarefaEvent {
  final int index;
  const RemoverTarefaEvent(this.index);
}

class CarregarTarefasEvent extends TarefaEvent {
  const CarregarTarefasEvent();
}
