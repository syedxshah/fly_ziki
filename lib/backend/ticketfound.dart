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
}
