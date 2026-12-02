import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import '../models/lab_record.dart';

class LabRepository {
  static const _fileName = 'lab_records.json';

  // --- Ambil path direktori dokumen ---
  Future<String> get _localPath async {
    final directory = await getApplicationDocumentsDirectory();
    return directory.path;
  }

  // --- Referensi file ---
  Future<File> get _localFile async {
    final path = await _localPath;
    return File('$path/$_fileName');
  }

  // --- Simpan daftar record ke file (JSON) ---
  Future<void> saveRecords(List<LabRecord> records) async {
    final file = await _localFile;
    final jsonList = records.map((r) => r.toJson()).toList();
    await file.writeAsString(jsonEncode(jsonList));
  }

  // --- Baca daftar record dari file ---
  Future<List<LabRecord>> loadRecords() async {
    try {
      final file = await _localFile;
      if (!await file.exists()) return [];
      final content = await file.readAsString();
      final List<dynamic> jsonList = jsonDecode(content);
      return jsonList.map((e) => LabRecord.fromJson(e)).toList();
    } catch (_) {
      return [];
    }
  }
}