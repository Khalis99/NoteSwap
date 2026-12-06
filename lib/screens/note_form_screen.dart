import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:noteswap/models/note.dart';

// Add (note == null) or Edit (note != null).
// Pops with the created/updated Note, or null if the user closes it.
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
    final n = widget.note; // pre-fill when editing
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

  // ---- validation rules ----

  static String? _required(String? v, String field) =>
      (v?.trim().isEmpty ?? true) ? '$field is required' : null;

  static String? _validateCourse(String? v) {
    final t = v?.trim().toUpperCase() ?? '';
    if (t.isEmpty) return 'Course code is required';
    if (!RegExp(r'^[A-Z]{4}\s?\d{4}$').hasMatch(t)) {
      return 'Format: 4 letters + 4 digits (e.g. CSCI 4311)';
    }
    return null;
  }

  static String? _validateWeek(String? v) {
    final week = int.tryParse(v?.trim() ?? '');
    if (week == null || week < 1 || week > 14) return 'Enter a number 1-14';
    return null;
  }

  static String? _validateLink(String? v) {
    final t = v?.trim() ?? '';
    if (t.isEmpty) return 'Link is required';
    final uri = Uri.tryParse(t);
    final ok =
        uri != null &&
        (uri.scheme == 'http' || uri.scheme == 'https') &&
        uri.host.isNotEmpty;
    return ok ? null : 'Enter a valid link starting with https://';
  }

  // 'csci4311' / 'CSCI  4311' -> 'CSCI 4311', so the filter chips match
  static String _normalizeCourse(String v) {
    final t = v.trim().toUpperCase().replaceAll(RegExp(r'\s'), '');
    return '${t.substring(0, 4)} ${t.substring(4)}';
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    final title = _titleCtrl.text.trim();
    final courseCode = _normalizeCourse(_courseCtrl.text);
    final week = int.parse(_weekCtrl.text.trim());
    final sharedBy = _sharedByCtrl.text.trim();
    final link = _linkCtrl.text.trim();

    final old = widget.note;
    final note = old == null
        ? Note(
            id: DateTime.now().millisecondsSinceEpoch.toString(),
            title: title,
            courseCode: courseCode,
            sharedBy: sharedBy,
            week: week,
            link: link,
            createdAt: DateTime.now(),
          )
        : old.copyWith(
            title: title,
            courseCode: courseCode,
            sharedBy: sharedBy,
            week: week,
            link: link,
          );
    Navigator.pop(context, note);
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
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'Title',
                border: OutlineInputBorder(),
              ),
              validator: (v) => _required(v, 'Title'),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _courseCtrl,
              textCapitalization: TextCapitalization.characters,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'Course code',
                hintText: 'CSCI 4311',
                border: OutlineInputBorder(),
              ),
              validator: _validateCourse,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _weekCtrl,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'Week (1-14)',
                helperText: 'Enter a number 1-14',
                border: OutlineInputBorder(),
              ),
              validator: _validateWeek,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _sharedByCtrl,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'Shared by',
                border: OutlineInputBorder(),
              ),
              validator: (v) => _required(v, 'Shared by'),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _linkCtrl,
              keyboardType: TextInputType.url,
              textInputAction: TextInputAction.done,
              onFieldSubmitted: (_) => _save(),
              decoration: const InputDecoration(
                labelText: 'Link',
                hintText: 'https://...',
                border: OutlineInputBorder(),
              ),
              validator: _validateLink,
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
