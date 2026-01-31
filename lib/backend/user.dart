import 'package:path_provider/path_provider.dart';
import 'dart:io';

class User {
  String user = "";
  String pass = "";
  String number = "";
  String name = "";
  int pic = -1;

  Future<String> get _localpath async {
    final Directory = await getApplicationDocumentsDirectory();
    return Directory.path;
  }

  Future<File> get _localfile async {
    final path = await _localpath;
    return File('$path/user.txt');
  }

  Future<void> copydetails(String username, String Password) async {
    String Name = "N/A";
    int Pic = 1;
    String Num = "N/A";
    final file = await _localfile;

    if (!await file.exists()) await file.create(recursive: true);

    await file.writeAsString('$username,$Password,$Num,$Name,$Pic\n');
  }

  Future<void> deldetails() async {
    final file = await _localfile;
    if (!await file.exists()) await file.create(recursive: true);

    await file.writeAsString('N/A,N/A,N/A,N/A,N/A\n');
  }
}

class Setd {
  Future<String> get _localpath async {
    final Directory = await getApplicationDocumentsDirectory();
    return Directory.path;
  }

  Future<File> get _localfile async {
    final path = await _localpath;
    return File('$path/user.txt');
  }

  Future<List<dynamic>> set() async {
    final file = await _localfile;
    if (!await file.exists()) {
      await file.create(recursive: true);

      await file.writeAsString('N/A,N/A,N/A,N/A,N/A\n');
    }

    final lines = await file.readAsLines();
    var part = [];
    for (var line in lines) {
      part = line.split(',');
    }
    return part;
  }
}
