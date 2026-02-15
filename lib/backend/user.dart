import 'package:path_provider/path_provider.dart';
import 'dart:io';

class User {
  String user = "";
  String pass = "";
  String number = "";
  String name = "";
  int pic = 0;

  Future<String> get _localpath async {
    final Directory = await getApplicationDocumentsDirectory();
    return Directory.path;
  }

  Future<File> get _localfile async {
    final path = await _localpath;
    return File('$path/user.txt');
  }

  Future<File> get _localFile1 async {
    final path = await _localpath;
    return File('$path/userdata.txt');
  }

  Future<File> get _localFile2 async {
    final path = await _localpath;
    return File('$path/backup.txt');
  }

  Future<void> copydetails(String username, String Password) async {
    // copy data at the time of login
    String Name = "N/A";
    int pic = 1;
    String Num = "N/A";

    final file = await _localfile;
    final file1 = await _localFile1;
    final file2 = await _localFile2;

    final lines = await file1.readAsLines();

    for (var line in lines) {
      var part = [];
      part = line.split(',');
      if (part[0] == username || part[1] == Password) {
        Num = part[2];
        Name = part[3];
        pic = int.tryParse(part[4]) ?? 0;
      }
    }

    if (!await file.exists()) await file.create(recursive: true);

    await file.writeAsString('$username,$Password,$Num,$Name,$pic\n');
    await file2.writeAsString('$username,$Password,$Num,$Name,$pic\n');
  }

  Future<void> deldetails() async {
    // del data at the time of logout
    final file = await _localfile;
    final file1 = await _localFile1;
    final file2 = await _localFile2;

    if (!await file.exists()) return;

    // 1. Get the current user data from user.txt
    final lines = file.readAsLinesSync();
    final lines2 = file2.readAsLinesSync();
    if (lines.isEmpty) return;

    var part = lines[0].split(',');
    var part2 = lines2[0].split(','); // This is your current user data
    String currentUsername = part2[0];

    // 2. Get all users from the master file (userdata.txt)
    if (await file1.exists()) {
      final masterLines = file1.readAsLinesSync();
      List<String> updatedLines = [];

      // 3. Loop through and "Replace" the old data with the new data
      for (var line in masterLines) {
        var masterPart = line.split(',');

        if (masterPart.isNotEmpty && masterPart[0] == currentUsername) {
          // This is the "Old" one. We skip it and add the "New" version instead
          updatedLines.add(
            '${part[0]},${part[1]},${part[2]},${part[3]},${part[4]}',
          );
        } else {
          // This is a different user, keep them as they are
          updatedLines.add(line);
        }
      }

      // 4. Write the whole list back to the master file
      // This removes the old version because we replaced it in the list above
      await file1.writeAsString(updatedLines.join('\n') + '\n');
    }

    // 5. Clear the session file
    await file.writeAsString('');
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

  Future<File> get _localfile1 async {
    final path = await _localpath;
    return File('$path/userdata.txt');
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

  Future<String> ExtUser(
    String uname,
    String pass,
    String name,
    String num,
    String pic,
  ) async {
    final file = await _localfile1;
    if (!await file.exists()) {
      return "System Error";
    }
    final lines = await file.readAsLines();
    if (lines.isEmpty) {
      return "Success";
    }
    var part = [];
    for (var line in lines) {
      if (line.trim().isEmpty) continue;
      part = line.split(',');
      if (part[0].trim().toLowerCase() == uname.trim().toLowerCase()) {
        return "Username Already Exist";
      }
      if (part[2] == name) {
        return "Name Already Exist";
      }
      if (part[3] == num) {
        return "Number Already Exist";
      }
    }
    return "Success";
  }

  Future<int> upd(
    String uname,
    String pass,
    String name,
    String Num,
    String pic,
  ) async {
    final file = await _localfile;
    if (!await file.exists()) await file.create(recursive: true);

    try {
      String a, b, c, d;
      int p;
      final lines = await file.readAsLines();
      var part = [];
      for (var line in lines) {
        part = line.split(',');
      }

      // $username,$Password,$Num,$Name,$Pic

      if (uname.isEmpty) {
        a = part[0];
      } else {
        a = uname;
      }
      if (pass.isEmpty) {
        b = part[1];
      } else {
        b = pass;
      }
      if (Num.isEmpty) {
        c = part[2];
      } else {
        c = Num;
      }
      if (name.isEmpty) {
        d = part[3];
      } else {
        d = name;
      }
      if (pic.isEmpty) {
        p = part[4];
      } else {
        p = int.tryParse(pic) ?? 0;
      }

      await file.writeAsString('$a,$b,$c,$d,$p\n');

      return 0;
    } catch (e) {
      return 1;
    }
  }
}
