import 'package:flutter_bloc/flutter_bloc.dart';
import '../repository/tarefa_repository.dart';
import 'tarefa_event.dart';
import 'tarefa_state.dart';

class TarefaBloc extends Bloc<TarefaEvent, TarefaState> {
  final TarefaRepository repository;

  TarefaBloc({required this.repository})
      : super(const TarefaInitial()) {
    on<CarregarTarefasEvent>(_onCarregarTarefas);
    on<AdicionarTarefaEvent>(_onAdicionarTarefa);
    on<AtualizarTarefaEvent>(_onAtualizarTarefa);
    on<RemoverTarefaEvent>(_onRemoverTarefa);
  }

  Future<void> _onCarregarTarefas(
    CarregarTarefasEvent event,
    Emitter<TarefaState> emit,
  ) async {
    final tarefas = repository.obterTodas();
    final progresso = repository.calcularProgresso();
    emit(TarefaCarregado(tarefas: tarefas, progresso: progresso));
  }

  Future<void> _onAdicionarTarefa(
    AdicionarTarefaEvent event,
    Emitter<TarefaState> emit,
  ) async {
    if (state is TarefaCarregado) {
      repository.adicionarTarefa(event.titulo);
      final tarefas = repository.obterTodas();
      final progresso = repository.calcularProgresso();
      emit(TarefaCarregado(tarefas: tarefas, progresso: progresso));
    }
  }

  Future<void> _onAtualizarTarefa(
    AtualizarTarefaEvent event,
    Emitter<TarefaState> emit,
  ) async {
    if (state is TarefaCarregado) {
      final tarefaAtual = repository.obterTodas()[event.index];
      repository.atualizarTarefa(
        event.index,
        tarefaAtual.copyWith(concluida: event.concluida),
      );
      final tarefas = repository.obterTodas();
      final progresso = repository.calcularProgresso();
      emit(TarefaCarregado(tarefas: tarefas, progresso: progresso));
    }
  }

  Future<void> _onRemoverTarefa(
    RemoverTarefaEvent event,
    Emitter<TarefaState> emit,
  ) async {
    if (state is TarefaCarregado) {
      repository.removerTarefa(event.index);
      final tarefas = repository.obterTodas();
      final progresso = repository.calcularProgresso();
      emit(TarefaCarregado(tarefas: tarefas, progresso: progresso));
    }
  }
}
