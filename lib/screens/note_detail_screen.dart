import 'package:flutter/material.dart';
import 'package:noteswap/models/note.dart';

// Milestone 1: read-only details of one note
class NoteDetailScreen extends StatelessWidget {
  const NoteDetailScreen({super.key, required this.note});

  final Note note;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Note Detail')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(note.title, style: text.headlineSmall),
          const SizedBox(height: 8),
          Text('${note.courseCode} · Week ${note.week}',
              style: text.titleMedium?.copyWith(color: scheme.primary)),
          const SizedBox(height: 16),
          Row(children: [
            const Icon(Icons.person_outline, size: 20),
            const SizedBox(width: 8),
            Text('Shared by ${note.sharedBy}'),
          ]),
          const SizedBox(height: 8),
          Row(children: [
            const Icon(Icons.calendar_today_outlined, size: 20),
            const SizedBox(width: 8),
            Text('Added ${formatDate(note.createdAt)}'),
          ]),
          const SizedBox(height: 8),
          Row(children: [
            const Icon(Icons.link, size: 20),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                note.link,
                style: TextStyle(
                  color: scheme.primary,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
          ]),
        ],
      ),
    );
  }
}
