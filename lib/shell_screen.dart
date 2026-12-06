import 'package:flutter/material.dart';
import 'package:noteswap/data/dummy_notes.dart';
import 'package:noteswap/data/note_storage.dart';
import 'package:noteswap/models/note.dart';
import 'package:noteswap/screens/about_screen.dart';
import 'package:noteswap/screens/favourites_screen.dart';
import 'package:noteswap/screens/notes_list_screen.dart';

// Bottom-nav shell: Notes | Favs | About.
// Owns the notes list and saves it with NoteStorage after every change.
class ShellScreen extends StatefulWidget {
  const ShellScreen({super.key});

  @override
  State<ShellScreen> createState() => _ShellScreenState();
}

class _ShellScreenState extends State<ShellScreen> {
  int _tab = 0;
  List<Note> _notes = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final saved = await NoteStorage.load();
    if (!mounted) return;
    setState(() {
      _notes = saved ?? List.of(dummyNotes); // first launch: dummy notes
      _loading = false;
    });
  }

  void _addNote(Note note) {
    setState(() => _notes.insert(0, note)); // newest on top
    NoteStorage.save(_notes);
  }

  void _updateNote(Note note) {
    final i = _notes.indexWhere((n) => n.id == note.id);
    if (i == -1) return;
    setState(() => _notes[i] = note);
    NoteStorage.save(_notes);
  }

  void _deleteNote(Note note) {
    setState(() => _notes.removeWhere((n) => n.id == note.id));
    NoteStorage.save(_notes);
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    return Scaffold(
      body: IndexedStack(
        index: _tab,
        children: [
          NotesListScreen(
            notes: _notes,
            onAdd: _addNote,
            onUpdate: _updateNote,
            onDelete: _deleteNote,
          ),
          FavouritesScreen(
            notes: _notes,
            onUpdate: _updateNote,
            onDelete: _deleteNote,
          ),
          const AboutScreen(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.description_outlined),
            selectedIcon: Icon(Icons.description),
            label: 'Notes',
          ),
          NavigationDestination(
            icon: Icon(Icons.star_border),
            selectedIcon: Icon(Icons.star),
            label: 'Favs',
          ),
          NavigationDestination(
            icon: Icon(Icons.info_outline),
            selectedIcon: Icon(Icons.info),
            label: 'About',
          ),
        ],
      ),
    );
  }
}
