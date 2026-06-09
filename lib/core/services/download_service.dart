import 'dart:io';

import 'package:dio/dio.dart';
import 'package:path_provider/path_provider.dart';

class DownloadService {
  Future<String> downloadAudio(String url, String fileName) async {
    final dir = await getApplicationDocumentsDirectory();

    final path = '${dir.path}/$fileName.mp3';

    await Dio().download(url, path);

    return path;
  }
}
