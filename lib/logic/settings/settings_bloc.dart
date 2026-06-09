import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/repositories/settings_repository.dart';

import 'settings_event.dart';
import 'settings_state.dart';

class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  final SettingsRepository repository;

  SettingsBloc(this.repository) : super(SettingsState(18)) {
    on<ChangeFontSize>(_changeFont);
  }

  Future<void> _changeFont(
    ChangeFontSize event,
    Emitter<SettingsState> emit,
  ) async {
    await repository.saveFontSize(event.size);

    emit(SettingsState(event.size));
  }
}
