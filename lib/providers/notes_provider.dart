import 'package:flutter/material.dart';
import '../models/note.dart';
import '../services/db_helper.dart';

class NotesProvider extends ChangeNotifier {
  List<Note> _notes = [];
  List<Note> _filteredNotes = [];
  final DBHelper _dbHelper = DBHelper();

  List<Note> get notes => _filteredNotes.isEmpty ? _notes : _filteredNotes;

  Future<void> fetchNotes() async {
    _notes = await _dbHelper.getNotes();

    // Sort pinned notes on top
    _notes.sort((a, b) {
      if (a.isPinned && !b.isPinned) return -1;
      if (!a.isPinned && b.isPinned) return 1;
      return b.id!.compareTo(a.id!); // latest first
    });

    notifyListeners();
  }

  Future<void> addNote(Note note) async {
    await _dbHelper.insert(note);
    await fetchNotes();
  }

  Future<void> updateNote(Note note) async {
    await _dbHelper.update(note);
    await fetchNotes();
  }

  Future<void> deleteNote(int id) async {
    await _dbHelper.delete(id);
    await fetchNotes();
  }

  ///  Toggle Pin/Unpin
  Future<void> togglePin(Note note) async {
    note.isPinned = !note.isPinned;
    await _dbHelper.update(note);
    await fetchNotes();
  }
}
