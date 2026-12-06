import 'package:flutter/material.dart';
import 'package:noteswap/models/note.dart';
import 'package:noteswap/screens/note_detail_screen.dart';
import 'package:noteswap/screens/note_form_screen.dart';
import 'package:noteswap/widgets/empty_state.dart';
import 'package:noteswap/widgets/note_card.dart';

class NotesListScreen extends StatefulWidget {
  const NotesListScreen({
    super.key,
    required this.notes,
    required this.onAdd,
    required this.onUpdate,
    required this.onDelete,
  });

  final List<Note> notes;
  final ValueChanged<Note> onAdd;
  final ValueChanged<Note> onUpdate;
  final ValueChanged<Note> onDelete;

  @override
  State<NotesListScreen> createState() => _NotesListScreenState();
}

class _NotesListScreenState extends State<NotesListScreen> {
  final _searchCtrl = TextEditingController();
  String _query = '';
  String? _courseFilter; // null = All

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  // search-as-you-type (title, course code or name) + course code filter
  List<Note> _visibleNotes(String? filter) {
    final q = _query.trim().toLowerCase();
    return widget.notes.where((n) {
      final matchesCourse = filter == null || n.courseCode == filter;
      final matchesSearch =
          q.isEmpty ||
          n.title.toLowerCase().contains(q) ||
          n.courseCode.toLowerCase().contains(q) ||
          n.sharedBy.toLowerCase().contains(q);
      return matchesCourse && matchesSearch;
    }).toList();
  }

  Future<void> _addNote() async {
    final note = await Navigator.push<Note>(
      context,
      MaterialPageRoute(
        fullscreenDialog: true, // gives the X close button from the sketch
        builder: (_) => const NoteFormScreen(),
      ),
    );
    if (note == null) return; // the user cancelled, so do nothing
    widget.onAdd(note);
    if (mounted) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text('"${note.title}" added')));
    }
  }

  void _clearFilters() {
    _searchCtrl.clear();
    setState(() {
      _query = '';
      _courseFilter = null;
    });
  }

  Widget _buildList(List<Note> notes) {
    // E7: empty states
    if (widget.notes.isEmpty) {
      return const EmptyState(
        icon: Icons.note_add_outlined,
        title: 'No notes yet',
        message: 'Tap + to share a link to your lecture notes.',
      );
    }
    if (notes.isEmpty) {
      return EmptyState(
        icon: Icons.search_off,
        title: 'No notes found',
        message: 'No notes match your search or course filter.',
        actionLabel: 'Clear search & filter',
        onAction: _clearFilters,
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.only(bottom: 88), // room for the FAB
      itemCount: notes.length,
      itemBuilder: (context, index) {
        final note = notes[index];
        return NoteCard(
          note: note,
          onTap: () => openNoteDetail(
            context,
            note,
            onUpdate: widget.onUpdate,
            onDelete: widget.onDelete,
          ),
          onFavouriteToggle: () =>
              widget.onUpdate(note.copyWith(isFavourite: !note.isFavourite)),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // distinct course codes for the filter chips
    final codes = widget.notes.map((n) => n.courseCode).toSet().toList()
      ..sort();
    // if the filtered course no longer has notes, fall back to All
    final filter = codes.contains(_courseFilter) ? _courseFilter : null;
    final notes = _visibleNotes(filter);

    return Scaffold(
      appBar: AppBar(title: const Text('Notes')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
            child: TextField(
              controller: _searchCtrl,
              onChanged: (v) => setState(() => _query = v),
              decoration: InputDecoration(
                hintText: 'Search notes...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _query.isEmpty
                    ? null
                    : IconButton(
                        icon: const Icon(Icons.clear),
                        tooltip: 'Clear search',
                        onPressed: () {
                          _searchCtrl.clear();
                          setState(() => _query = '');
                        },
                      ),
                border: const OutlineInputBorder(),
                isDense: true,
              ),
            ),
          ),
          SizedBox(
            height: 48,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: const Text('All'),
                    selected: filter == null,
                    onSelected: (_) => setState(() => _courseFilter = null),
                  ),
                ),
                for (final code in codes)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(code),
                      selected: filter == code,
                      onSelected: (_) => setState(() => _courseFilter = code),
                    ),
                  ),
              ],
            ),
          ),
          Expanded(child: _buildList(notes)),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: 'Add note',
        onPressed: _addNote,
        child: const Icon(Icons.add),
      ),
    );
  }
}
