abstract class SettingsEvent {}

class ChangeFontSize extends SettingsEvent {
  final double size;

  ChangeFontSize(this.size);
}
