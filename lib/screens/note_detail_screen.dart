import 'package:flutter/material.dart';
import 'package:noteswap/models/note.dart';
import 'package:noteswap/screens/note_form_screen.dart';

class NoteDetailScreen extends StatelessWidget {
  const NoteDetailScreen({super.key, required this.note});

  final Note note;

  // Favourite, copy link and delete are wired up in later milestones
  void _comingSoon(BuildContext context, String what) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text('$what is coming soon')));
  }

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
          const SizedBox(height: 24),
          FilledButton.icon(
            icon: Icon(note.isFavourite ? Icons.star : Icons.star_border),
            label: Text(note.isFavourite ? 'Favourited' : 'Favourite'),
            onPressed: () => _comingSoon(context, 'Favourite'),
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            icon: const Icon(Icons.copy),
            label: const Text('Copy Link'),
            onPressed: () => _comingSoon(context, 'Copy link'),
          ),
          const SizedBox(height: 8),
          Row(children: [
            Expanded(
              child: OutlinedButton.icon(
                icon: const Icon(Icons.edit_outlined),
                label: const Text('Edit'),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    fullscreenDialog: true,
                    builder: (_) => NoteFormScreen(note: note),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: OutlinedButton.icon(
                icon: const Icon(Icons.delete_outline),
                label: const Text('Delete'),
                style: OutlinedButton.styleFrom(
                    foregroundColor: scheme.error),
                onPressed: () => _comingSoon(context, 'Delete'),
              ),
            ),
          ]),
        ],
      ),
    );
  }
}
