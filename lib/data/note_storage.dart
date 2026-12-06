import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:noteswap/models/note.dart';

// Saves the whole notes list as one JSON string so it survives a restart
class NoteStorage {
  static const _key = 'notes';

  // null = nothing saved yet (first launch), so the app uses the dummy notes
  static Future<List<Note>?> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw == null) return null;
    try {
      final list = jsonDecode(raw) as List;
      return list.map((e) => Note.fromJson(e as Map<String, dynamic>)).toList();
    } on FormatException {
      return null; // corrupted data: start again from the dummy notes
    }
  }

  static Future<void> save(List<Note> notes) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = jsonEncode(notes.map((n) => n.toJson()).toList());
    await prefs.setString(_key, raw);
  }
}
