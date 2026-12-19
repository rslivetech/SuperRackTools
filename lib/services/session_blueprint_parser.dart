import '../l10n/app_i18n.dart';
import '../models/session_tools.dart';
import 'session_service.dart';

class SessionBlueprintParser {
  const SessionBlueprintParser();

  SessionBlueprint plainText(String channels, String snapshots) {
    final rackNames = _lines(channels);
    _validateRackCount(rackNames.length);
    if (rackNames.any((name) => name.isEmpty)) {
      throw SessionException(tr('通道名称不能为空。', 'Channel names cannot be empty.'));
    }
    final snapshotNames = _lines(
      snapshots,
    ).where((e) => e.isNotEmpty && e.toLowerCase() != 'active').toList();
    _validateSnapshots(snapshotNames);
    final namesBySnapshot = <String, List<String>>{
      'Active': rackNames,
      for (final name in snapshotNames) name: rackNames,
    };
    return SessionBlueprint(
      rackNames: rackNames,
      snapshotNames: snapshotNames,
      namesBySnapshot: namesBySnapshot,
    );
  }

  List<String> singleColumnCsv(String content) {
    final rows = _parseCsv(content.replaceFirst('\uFEFF', ''));
    if (rows.isEmpty) {
      throw SessionException(
        tr('CSV 文件中没有名称。', 'No names found in the CSV file.'),
      );
    }
    if (rows.any((row) => row.length != 1)) {
      throw SessionException(
        tr(
          '请导入只有一列的 CSV，每行填写一个名称。',
          'Import a single-column CSV with one name per row.',
        ),
      );
    }
    return rows.map((row) => row.single.trim()).toList();
  }

  List<String> _lines(String input) {
    final lines = input
        .replaceAll('\r\n', '\n')
        .replaceAll('\r', '\n')
        .split('\n');
    while (lines.isNotEmpty && lines.last.trim().isEmpty) {
      lines.removeLast();
    }
    return lines.map((line) => line.trim()).toList();
  }

  void _validateRackCount(int count) {
    if (count == 0 || count > 64) {
      throw SessionException(
        tr('请输入 1 到 64 个通道名称。', 'Enter between 1 and 64 channel names.'),
      );
    }
  }

  void _validateSnapshots(List<String> names) {
    final values = names.map((e) => e.trim()).toList();
    if (values.any((e) => e.isEmpty)) {
      throw SessionException(
        tr('Snapshot 名称不能为空。', 'Snapshot names cannot be empty.'),
      );
    }
    if (values.map((e) => e.toLowerCase()).toSet().length != values.length) {
      throw SessionException(
        tr('Snapshot 名称不能重复。', 'Snapshot names must be unique.'),
      );
    }
  }

  List<List<String>> _parseCsv(String input) {
    final rows = <List<String>>[];
    var row = <String>[];
    final cell = StringBuffer();
    var quoted = false;
    for (var i = 0; i < input.length; i++) {
      final char = input[i];
      if (quoted) {
        if (char == '"' && i + 1 < input.length && input[i + 1] == '"') {
          cell.write('"');
          i++;
        } else if (char == '"') {
          quoted = false;
        } else {
          cell.write(char);
        }
      } else if (char == '"' && cell.isEmpty) {
        quoted = true;
      } else if (char == ',') {
        row.add(cell.toString());
        cell.clear();
      } else if (char == '\n' || char == '\r') {
        row.add(cell.toString());
        cell.clear();
        if (row.any((value) => value.trim().isNotEmpty)) rows.add(row);
        row = <String>[];
        if (char == '\r' && i + 1 < input.length && input[i + 1] == '\n') i++;
      } else {
        cell.write(char);
      }
    }
    if (quoted) {
      throw SessionException(
        tr('CSV 中有未闭合的引号。', 'Unclosed quote in CSV file.'),
      );
    }
    if (cell.isNotEmpty || row.isNotEmpty) {
      row.add(cell.toString());
      if (row.any((value) => value.trim().isNotEmpty)) rows.add(row);
    }
    return rows;
  }
}
