import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:noteswap/models/note.dart';
import 'package:noteswap/screens/note_form_screen.dart';

// Opens a note's detail page from any tab. Favourite / edit changes are
// saved straight away through onUpdate; a delete comes back as `true`.
Future<void> openNoteDetail(
  BuildContext context,
  Note note, {
  required ValueChanged<Note> onUpdate,
  required ValueChanged<Note> onDelete,
}) async {
  final deleted = await Navigator.push<bool>(
    context,
    MaterialPageRoute(
      builder: (_) => NoteDetailScreen(note: note, onChanged: onUpdate),
    ),
  );
  if (deleted != true) return;
  onDelete(note);
  if (context.mounted) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text('"${note.title}" deleted')));
  }
}

class NoteDetailScreen extends StatefulWidget {
  const NoteDetailScreen({
    super.key,
    required this.note,
    required this.onChanged,
  });

  final Note note;
  final ValueChanged<Note> onChanged;

  @override
  State<NoteDetailScreen> createState() => _NoteDetailScreenState();
}

class _NoteDetailScreenState extends State<NoteDetailScreen> {
  late Note _note = widget.note; // our own copy, updated after changes

  void _update(Note note) {
    setState(() => _note = note);
    widget.onChanged(note); // the shell saves it
  }

  void _showMessage(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  // E1
  void _toggleFavourite() {
    _update(_note.copyWith(isFavourite: !_note.isFavourite));
  }

  // E6
  Future<void> _copyLink() async {
    await Clipboard.setData(ClipboardData(text: _note.link));
    if (mounted) _showMessage('Link copied to clipboard');
  }

  Future<void> _edit() async {
    final edited = await Navigator.push<Note>(
      context,
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (_) => NoteFormScreen(note: _note),
      ),
    );
    // back = null = cancelled, so only an edited Note goes on
    if (edited == null || !mounted) return;
    _update(edited);
    _showMessage('Note updated');
  }

  Future<void> _delete() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete note?'),
        content: Text(
          '"${_note.title}" will be removed. '
          'This cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(ctx).colorScheme.error,
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed == true && mounted) {
      Navigator.pop(context, true); // the answer
    }
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final note = _note;

    return Scaffold(
      appBar: AppBar(title: const Text('Note Detail')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(note.title, style: text.headlineSmall),
          const SizedBox(height: 8),
          Text(
            '${note.courseCode} · Week ${note.week}',
            style: text.titleMedium?.copyWith(color: scheme.primary),
          ),
          const SizedBox(height: 16),
          _InfoRow(
            icon: Icons.person_outline,
            text: 'Shared by ${note.sharedBy}',
          ),
          _InfoRow(
            icon: Icons.calendar_today_outlined,
            text: 'Added ${formatDate(note.createdAt)}',
          ),
          _InfoRow(
            icon: Icons.link,
            text: note.link,
            style: TextStyle(
              color: scheme.primary,
              decoration: TextDecoration.underline,
            ),
          ),
          const SizedBox(height: 24),
          FilledButton.icon(
            icon: Icon(note.isFavourite ? Icons.star : Icons.star_border),
            label: Text(
              note.isFavourite ? 'Remove from favourites' : 'Add to favourites',
            ),
            onPressed: _toggleFavourite,
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            icon: const Icon(Icons.copy),
            label: const Text('Copy Link'),
            onPressed: _copyLink,
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  icon: const Icon(Icons.edit_outlined),
                  label: const Text('Edit'),
                  onPressed: _edit,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton.icon(
                  icon: const Icon(Icons.delete_outline),
                  label: const Text('Delete'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: scheme.error,
                  ),
                  onPressed: _delete,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.text, this.style});

  final IconData icon;
  final String text;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20),
          const SizedBox(width: 8),
          Expanded(child: Text(text, style: style)),
        ],
      ),
    );
  }
}
