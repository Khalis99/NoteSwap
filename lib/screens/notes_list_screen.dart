import 'package:flutter/material.dart';
import 'package:noteswap/models/note.dart';
import 'package:noteswap/screens/note_detail_screen.dart';
import 'package:noteswap/screens/note_form_screen.dart';
import 'package:noteswap/widgets/note_card.dart';

class NotesListScreen extends StatelessWidget {
  const NotesListScreen({super.key, required this.notes});

  final List<Note> notes;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notes')),
      body: ListView.builder(
        padding: const EdgeInsets.only(top: 8, bottom: 88), // room for the FAB
        itemCount: notes.length,
        itemBuilder: (context, index) {
          final note = notes[index];
          return NoteCard(
            note: note,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => NoteDetailScreen(note: note),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: 'Add note',
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(
            fullscreenDialog: true, // gives the X close button from the sketch
            builder: (_) => const NoteFormScreen(),
          ),
        ),
        child: const Icon(Icons.add),
      ),
    );
  }
}
