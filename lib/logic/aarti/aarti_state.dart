import '../../data/models/aarti_model.dart';

abstract class AartiState {}

class AartiInitial extends AartiState {}

class AartiLoading extends AartiState {}

class AartiLoaded extends AartiState {
  final List<AartiModel> aartis;

  AartiLoaded(this.aartis);
}

class AartiError extends AartiState {
  final String message;

  AartiError(this.message);
}
