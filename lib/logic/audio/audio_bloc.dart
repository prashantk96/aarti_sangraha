import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/services/audio_service.dart';

import 'audio_event.dart';
import 'audio_state.dart';

class AudioBloc extends Bloc<AudioEvent, AudioState> {
  final AudioService service;

  AudioBloc(this.service) : super(AudioInitial()) {
    on<PlayAudio>(_play);

    on<PauseAudio>(_pause);

    on<StopAudio>(_stop);
  }

  Future<void> _play(PlayAudio event, Emitter<AudioState> emit) async {
    await service.play(event.url);

    emit(AudioPlaying());
  }

  Future<void> _pause(PauseAudio event, Emitter<AudioState> emit) async {
    await service.pause();

    emit(AudioPaused());
  }

  Future<void> _stop(StopAudio event, Emitter<AudioState> emit) async {
    await service.stop();

    emit(AudioStopped());
  }
}
