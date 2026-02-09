import 'dart:io';
import 'package:path_provider/path_provider.dart';

class AuthService {
  Future<String> get _localPath async {
    final directory = await getApplicationDocumentsDirectory();
    return directory.path;
  }

  Future<File> get _localFile async {
    final path = await _localPath;
    return File('$path/userdata.txt');
  }

  Future<int> registerUser(String username, String password) async {
    try {
      final file = await _localFile;

      if (!await file.exists()) await file.create(recursive: true);

      final lines = await file.readAsLines();

      for (var line in lines) {
        if (line.split(',')[0] == username) return 2; // Conflict
      }
      // $username,$Password,$Num,$Name,$Pic
      await file.writeAsString(
        '$username,$password,N/A,N/A,1\n',
        mode: FileMode.append,
      );
      return 1;
    } catch (e) {
      return 2;
    }
  }

  Future<bool> validateUser(String username, String password) async {
    try {
      final file = await _localFile;
      if (!await file.exists()) return false;

      final lines = await file.readAsLines();
      for (var line in lines) {
        final parts = line.split(',');
        if (parts[0] == username && parts[1] == password) return true;
      }
    } catch (e) {
      return false;
    }
    return false;
  }
}
