import 'package:share_plus/share_plus.dart';

class ShareService {
  static Future<void> shareAarti(String title, String lyrics) async {
    await Share.share('$title\n\n$lyrics');
  }
}
