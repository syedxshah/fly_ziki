import 'dart:io';
import 'package:path_provider/path_provider.dart';

// 2 means login page
// 1 means home page

class check {
  Future<String> get _localPath async {
    final directory = await getApplicationDocumentsDirectory();
    return directory.path;
  }

  Future<File> get _localFile async {
    final path = await _localPath;
    return File('$path/checkstate.txt');
  }

  Future<int> value() async {
    final file = await _localFile;

    if (!await file.exists()) {
      return 2;
    }

    final line = await file.readAsLines();
    if (line.isEmpty) return 2;

    int a = int.tryParse(line[0]) ?? 0;
    return (a == 0) ? 2 : 1;
  }

  // login page
  Future<void> repvalue() async {
    final file = await _localFile;
    if (!await file.exists()) await file.create(recursive: true);
    await file.writeAsString('1');
  }

  // logout page
  Future<void> rpvalue() async {
    final file = await _localFile;
    if (!await file.exists()) await file.create(recursive: true);
    await file.writeAsString('0');
  }
}
