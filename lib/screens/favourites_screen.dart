import 'package:flutter/material.dart';
import 'package:noteswap/models/note.dart';
import 'package:noteswap/screens/note_detail_screen.dart';
import 'package:noteswap/widgets/empty_state.dart';
import 'package:noteswap/widgets/note_card.dart';

// E1: "favourites only" view. Reuses NoteCard.
class FavouritesScreen extends StatelessWidget {
  const FavouritesScreen({
    super.key,
    required this.notes,
    required this.onUpdate,
    required this.onDelete,
  });

  final List<Note> notes;
  final ValueChanged<Note> onUpdate;
  final ValueChanged<Note> onDelete;

  @override
  Widget build(BuildContext context) {
    final favs = notes.where((n) => n.isFavourite).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Favourites')),
      body: favs.isEmpty
          ? const EmptyState(
              icon: Icons.star_border,
              title: 'No favourites yet',
              message:
                  'Tap the star on a note to save it here '
                  'for revision later.',
            )
          : ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: favs.length,
              itemBuilder: (context, index) {
                final note = favs[index];
                return NoteCard(
                  note: note,
                  onTap: () => openNoteDetail(
                    context,
                    note,
                    onUpdate: onUpdate,
                    onDelete: onDelete,
                  ),
                  onFavouriteToggle: () =>
                      onUpdate(note.copyWith(isFavourite: !note.isFavourite)),
                );
              },
            ),
    );
  }
}
