import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/repositories/aarti_repository.dart';

import 'aarti_event.dart';
import 'aarti_state.dart';

class AartiBloc extends Bloc<AartiEvent, AartiState> {
  final AartiRepository repository;

  AartiBloc(this.repository) : super(AartiInitial()) {
    on<LoadAartis>(_load);
    on<RefreshAartis>(_refresh);
  }

  Future<void> _load(LoadAartis event, Emitter<AartiState> emit) async {
    emit(AartiLoading());
    //
    try {
      final aartis = await repository.getAartis();

      emit(AartiLoaded(aartis));
    } catch (e) {
      emit(AartiError(e.toString()));
    }
  }

  Future<void> _refresh(RefreshAartis event, Emitter<AartiState> emit) async {
    add(LoadAartis());
  }
}
