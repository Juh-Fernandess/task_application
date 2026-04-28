class Tarefa {
  String titulo;
  bool concluida;

  Tarefa({required this.titulo, this.concluida = false});

  // Cria uma cópia da tarefa com propriedades modificadas
  Tarefa copyWith({String? titulo, bool? concluida}) {
    return Tarefa(
      titulo: titulo ?? this.titulo,
      concluida: concluida ?? this.concluida,
    );
  }
}
