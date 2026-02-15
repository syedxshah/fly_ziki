import 'dart:async';
import 'dart:io';
import 'package:path_provider/path_provider.dart';

class TicketFound {
  Future<String> get _localPath async {
    final directory = await getApplicationDocumentsDirectory();
    return directory.path;
  }

  Future<File> get _localFile async {
    final path = await _localPath;
    return File('$path/uflightdata.txt');
  }

  Future<List<dynamic>> ticketfound(String id) async {
    final file = await _localFile;

    if (!await file.exists()) {
      return ['N/A', 'N/A', 'N/A', 'N/A', 'N/A', 'N/A'];
    }

    final content = await file.readAsString();

    List<String> lines = content
        .split('\n')
        .map((line) => line.trim())
        .where((line) => line.isNotEmpty)
        .toList();
    // "$name,$number,${date.day}/${date.month}/${date.year},$f,$seatClass,$id\n"

    for (var line in lines) {
      final List<String> part = line.split(',');
      print("Checking Line: $line | Parts found: ${part.length}"); // DEBUG LINE

      if (part.length >= 6 && part[5].trim() == id.trim()) {
        print("MATCH FOUND: ${part[5]}");
        return part;
      }
    }

    return ['N/A', 'N/A', 'N/A', 'N/A', 'N/A', 'N/A'];
  }

  Future<List<String>> id() async {
    final file = await _localFile;
    List<String> id = [];

    if (!await file.exists()) {
      return id;
    }

    final content = await file.readAsString();

    List<String> lines = content
        .split('\n')
        .map((line) => line.trim())
        .where((line) => line.isNotEmpty)
        .toList();

    for (var line in lines) {
      final part = line.split(',');
      if (part.length >= 6) {
        id.add(part[5].trim());
      }
    }

    return id;
  }

  Future<String> dataticket(String id) async {
    final file = await _localFile;

    if (!await file.exists()) {
      return id;
    }

    final content = await file.readAsString();

    List<String> lines = content
        .split('\n')
        .map((line) => line.trim())
        .where((line) => line.isNotEmpty)
        .toList();

    for (var line in lines) {
      final part = line.split(',');
      if (part.length >= 6) {
        return id = (part[5].trim());
      }
    }

    return id;
  }

  Future<String> del(String id) async {
    final file = await _localFile;

    if (!await file.exists()) {
      return 'N/A';
    }
    bool check = true;

    final content = await file.readAsString();

    List<String> lines = content
        .split('\n')
        .map((line) => line.trim())
        .where((line) => line.isNotEmpty)
        .toList();

    List<String> newLines = [];

    for (var line in lines) {
      final part = line.split(',');
      if (part.length >= 6 && part[5].trim() != id.trim()) {
        newLines.add(line);
      } else {
        check = false;
      }
    }

    if (newLines.isEmpty) {
      await file.delete();
      return 'Deleted';
    }

    await file.writeAsString(newLines.join('\n'));

    if (!await file.exists()) {
      return 'N/A';
    }

    return check == false ? 'Deleted' : 'Not Found';
  }

  Future<String> cname(String id, String name) async {
    final file = await _localFile;

    if (!await file.exists()) {
      return 'N/A';
    }
    bool check = true;

    final content = await file.readAsString();

    List<String> lines = content
        .split('\n')
        .map((line) => line.trim())
        .where((line) => line.isNotEmpty)
        .toList();

    List<String> newLines = [];

    for (var line in lines) {
      final part = line.split(',');
      if (part.length >= 6 && part[5].trim() != id.trim()) {
        newLines.add(line);
      } else {
        newLines.add(
          name +
              ',' +
              part[1] +
              ',' +
              part[2] +
              ',' +
              part[3] +
              ',' +
              part[4] +
              ',' +
              part[5],
        );
        check = false;
      }
    }

    if (newLines.isEmpty) {
      await file.delete();
      return 'Not Valid';
    }

    await file.writeAsString(newLines.join('\n'));

    if (!await file.exists()) {
      return 'N/A';
    }

    return check == false ? 'Name Changed' : 'Not Found';
  }

  Future<String> cnum(String id, String number) async {
    final file = await _localFile;

    if (!await file.exists()) {
      return 'N/A';
    }
    bool check = true;

    final content = await file.readAsString();

    List<String> lines = content
        .split('\n')
        .map((line) => line.trim())
        .where((line) => line.isNotEmpty)
        .toList();

    List<String> newLines = [];

    for (var line in lines) {
      final part = line.split(',');
      if (part.length >= 6 && part[5].trim() != id.trim()) {
        newLines.add(line);
      } else {
        newLines.add(
          part[0] +
              ',' +
              number +
              ',' +
              part[2] +
              ',' +
              part[3] +
              ',' +
              part[4] +
              ',' +
              part[5],
        );
        check = false;
      }
    }

    if (newLines.isEmpty) {
      await file.delete();
      return 'Not Valid';
    }

    await file.writeAsString(newLines.join('\n'));

    if (!await file.exists()) {
      return 'N/A';
    }

    return check == false ? 'Number Changed' : 'Not Found';
  }
}
