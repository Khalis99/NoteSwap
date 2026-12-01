import 'package:flutter/material.dart';
import 'package:noteswap/models/note.dart';
import 'package:noteswap/screens/note_detail_screen.dart';
import 'package:noteswap/widgets/note_card.dart';

// Reuses NoteCard; only shows starred notes
class FavouritesScreen extends StatelessWidget {
  const FavouritesScreen({super.key, required this.notes});

  final List<Note> notes;

  @override
  Widget build(BuildContext context) {
    final favs = notes.where((n) => n.isFavourite).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Favourites')),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: favs.length,
        itemBuilder: (context, index) => NoteCard(
          note: favs[index],
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => NoteDetailScreen(note: favs[index]),
            ),
          ),
        ),
      ),
    );
  }
}
