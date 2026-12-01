import 'package:flutter/material.dart';
import 'package:noteswap/models/note.dart';

// Add (note == null) or Edit (note != null).
// Milestone 1: layout only. Validation + create/update come in Milestone 2.
class NoteFormScreen extends StatefulWidget {
  const NoteFormScreen({super.key, this.note});

  final Note? note;

  @override
  State<NoteFormScreen> createState() => _NoteFormScreenState();
}

class _NoteFormScreenState extends State<NoteFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleCtrl;
  late final TextEditingController _courseCtrl;
  late final TextEditingController _weekCtrl;
  late final TextEditingController _sharedByCtrl;
  late final TextEditingController _linkCtrl;

  bool get _isEdit => widget.note != null;

  @override
  void initState() {
    super.initState();
    final n = widget.note;
    _titleCtrl = TextEditingController(text: n?.title);
    _courseCtrl = TextEditingController(text: n?.courseCode);
    _weekCtrl = TextEditingController(text: n == null ? '' : '${n.week}');
    _sharedByCtrl = TextEditingController(text: n?.sharedBy);
    _linkCtrl = TextEditingController(text: n?.link);
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _courseCtrl.dispose();
    _weekCtrl.dispose();
    _sharedByCtrl.dispose();
    _linkCtrl.dispose();
    super.dispose();
  }

  void _save() {
    // TODO(Milestone 2): validate and return the created/updated Note
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_isEdit ? 'Edit Note' : 'Add Note')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _titleCtrl,
              decoration: const InputDecoration(
                  labelText: 'Title', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _courseCtrl,
              textCapitalization: TextCapitalization.characters,
              decoration: const InputDecoration(
                  labelText: 'Course code',
                  hintText: 'CSCI 4311',
                  border: OutlineInputBorder()),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _weekCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                  labelText: 'Week (1-14)',
                  helperText: 'Enter a number 1-14',
                  border: OutlineInputBorder()),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _sharedByCtrl,
              decoration: const InputDecoration(
                  labelText: 'Shared by', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _linkCtrl,
              keyboardType: TextInputType.url,
              decoration: const InputDecoration(
                  labelText: 'Link',
                  hintText: 'https://...',
                  border: OutlineInputBorder()),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FilledButton(onPressed: _save, child: const Text('Save')),
        ),
      ),
    );
  }
}
