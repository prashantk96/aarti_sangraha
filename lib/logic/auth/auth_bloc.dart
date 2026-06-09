import 'package:aarti_sangraha/data/repositories/auth_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository repository;

  AuthBloc(this.repository) : super(AuthInitial()) {
    on<CheckAuth>(_check);
    on<SignOut>(_signOut);
  }

  void _check(CheckAuth event, Emitter<AuthState> emit) {
    if (repository.currentUser != null) {
      emit(Authenticated());
    } else {
      emit(Unauthenticated());
    }
  }

  Future<void> _signOut(SignOut event, Emitter<AuthState> emit) async {
    await repository.signOut();

    emit(Unauthenticated());
  }
}
