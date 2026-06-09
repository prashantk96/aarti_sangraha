abstract class AudioEvent {}

class PlayAudio extends AudioEvent {
  final String url;

  PlayAudio(this.url);
}

class PauseAudio extends AudioEvent {}

class StopAudio extends AudioEvent {}
