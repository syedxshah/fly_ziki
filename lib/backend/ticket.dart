import 'dart:io';
import 'package:path_provider/path_provider.dart';

class Ticket {
  Future<String> get _localPath async {
    final directory = await getApplicationDocumentsDirectory();
    return directory.path;
  }

  Future<File> get _localFile async {
    final path = await _localPath;
    return File('$path/flightdata.txt');
  }

  Future<String> ticket(int f, int c, int s) async {
    final file = await _localFile;

    if (!await file.exists()) {
      await file.create(recursive: true);
      String initialData = "";

      for (int i = 0; i < 6; i++)
        initialData += "B${i + 1},0,0,0,0,0,0,0,0,0\n";
      for (int i = 0; i < 8; i++)
        initialData += "F${i + 1},0,0,0,0,0,0,0,0,0\n";
      for (int i = 0; i < 16; i++)
        initialData += "E${i + 1},0,0,0,0,0,0,0,0,0\n";
      await file.writeAsString(initialData);
    }

    final content = await file.readAsString();

    List<String> lines = content
        .split('\n')
        .where((line) => line.isNotEmpty)
        .toList();

    for (int i = 0; i < lines.length; i++) {
      final part = lines[i].split(',');
      var a = await sclass(c, s);

      if (part[0].trim() == a) {
        int columnIndex = f;

        if (columnIndex < part.length) {
          if (part[columnIndex].trim() == "0") {
            part[columnIndex] = "1";
            lines[i] = part.join(',');

            await file.writeAsString(lines.join('\n') + '\n');
            return "Sucess";
          } else {
            return "Already Booked";
          }
        }
      }
    }
    return "Seat Not Found";
  }

  Future<String> sclass(int c, int s) async {
    if (c == 1) return s <= 6 ? "B$s" : "Error";
    if (c == 2) return s <= 8 ? "F$s" : "Error";
    if (c == 3) return s <= 16 ? "E$s" : "Error";
    return "Error";
  }
}

class FutTicket {
  Future<String> get _localPath async {
    final directory = await getApplicationDocumentsDirectory();
    return directory.path;
  }

  Future<File> get _localFile async {
    final path = await _localPath;
    return File('$path/uflightdata.txt');
  }

  Future<void> ticket(
    String name,
    String number,
    DateTime date,
    int f,
    int c,
    int s,
    String id,
  ) async {
    final file = await _localFile;

    if (!await file.exists()) {
      await file.create(recursive: true);
    }

    String seatClass = await sclass(c, s);
    String dataLine =
        "$name,$number,${date.day}/${date.month}/${date.year},$f,$seatClass,$id\n";

    await file.writeAsString(dataLine, mode: FileMode.append);
  }

  Future<String> sclass(int c, int s) async {
    if (c == 1) return s <= 6 ? "B$s" : "Error";
    if (c == 2) return s <= 8 ? "F$s" : "Error";
    if (c == 3) return s <= 16 ? "E$s" : "Error";
    return "Error";
  }
}
