import 'dart:developer' as dev;
import 'dart:io';
import 'package:path_provider/path_provider.dart';

class AppLogger {
  static Future<File> _getLogFile() async {
    final directory = await getApplicationDocumentsDirectory();
    return File('${directory.path}/app_logs.txt');
  }

  static void info(String message) {
    final log = "[INFO] $message";
    dev.log(log);
    _saveToFile(log);
  }

  static void error(String message) {
    final log = "[ERROR] $message";
    dev.log(log);
    _saveToFile(log);
  }

  static void success(String message) {
    final log = "[SUCCESS] $message";
    dev.log(log);
    _saveToFile(log);
  }

  static Future<void> _saveToFile(String log) async {
    final file = await _getLogFile();
    final timestamp = DateTime.now().toIso8601String();
    await file.writeAsString("$timestamp $log\n", mode: FileMode.append);
  }
}
