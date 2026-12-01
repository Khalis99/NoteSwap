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
    // distinct course codes for the filter chips
    final codes = notes.map((n) => n.courseCode).toSet().toList()..sort();

    return Scaffold(
      appBar: AppBar(title: const Text('Notes')),
      body: Column(
        children: [
          // Search box: layout only, search-as-you-type comes in Milestone 2
          const Padding(
            padding: EdgeInsets.fromLTRB(12, 8, 12, 4),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search notes...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
                isDense: true,
              ),
            ),
          ),
          // Course code chips: layout only, filtering comes in Milestone 2
          SizedBox(
            height: 48,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              children: [
                const Padding(
                  padding: EdgeInsets.only(right: 8),
                  child: ChoiceChip(label: Text('All'), selected: true),
                ),
                for (final code in codes)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(label: Text(code), selected: false),
                  ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.only(bottom: 88), // room for the FAB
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
          ),
        ],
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
