import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/repositories/settings_repository.dart';

import 'theme_event.dart';
import 'theme_state.dart';

class ThemeBloc extends Bloc<ThemeEvent, ThemeState> {
  final SettingsRepository repository;

  ThemeBloc(this.repository) : super(ThemeState(isDark: false)) {
    on<ToggleTheme>(_toggle);
  }

  Future<void> _toggle(ToggleTheme event, Emitter<ThemeState> emit) async {
    final value = !state.isDark;

    await repository.saveDarkMode(value);

    emit(ThemeState(isDark: value));
  }
}
