import 'package:flutter/material.dart';
import 'package:noteswap/models/note.dart';

// Our custom widget: used by the Notes tab and the Favourites tab
class NoteCard extends StatelessWidget {
  const NoteCard({super.key, required this.note, this.onTap});

  final Note note;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: scheme.primaryContainer,
          child: Icon(Icons.description_outlined,
              color: scheme.onPrimaryContainer),
        ),
        title: Text(note.title,
            style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text('${note.courseCode} · Week ${note.week}'),
        trailing: note.isFavourite
            ? const Icon(Icons.star, color: Colors.amber)
            : null,
        onTap: onTap,
      ),
    );
  }
}
