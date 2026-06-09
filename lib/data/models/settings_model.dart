class SettingsModel {
  final bool darkMode;
  final double fontSize;

  const SettingsModel({required this.darkMode, required this.fontSize});

  factory SettingsModel.fromJson(Map<String, dynamic> json) {
    return SettingsModel(
      darkMode: json['darkMode'],
      fontSize: json['fontSize'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'darkMode': darkMode, 'fontSize': fontSize};
  }
}
