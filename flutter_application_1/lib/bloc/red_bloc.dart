import 'package:flutter_bloc/flutter_bloc.dart';

// Eventos
abstract class RedEvent {}

class SemRed extends RedEvent {}

class PoucoRed extends RedEvent {}

class NormalRed extends RedEvent {}

class MuitoRed extends RedEvent {}

// Estado
class RedState {
  final int amount;
  const RedState({this.amount = 0});
}

class RedBloc extends Bloc<RedEvent, RedState> {
  RedBloc() : super(RedState(amount: 75)) {
    on<SemRed>((event, emit) => emit(RedState(amount: 0)));
    on<PoucoRed>((event, emit) => emit(RedState(amount: 75)));
    on<NormalRed>((event, emit) => emit(RedState(amount: 150)));
    on<MuitoRed>((event, emit) => emit(RedState(amount: 255)));
  }
}
