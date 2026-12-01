import 'package:flutter/material.dart';

// Milestone 1: Add Note form layout only.
// Validation and actually saving the note come in Milestone 2.
class NoteFormScreen extends StatelessWidget {
  const NoteFormScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Note')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          TextField(
            decoration: InputDecoration(
                labelText: 'Title', border: OutlineInputBorder()),
          ),
          SizedBox(height: 16),
          TextField(
            textCapitalization: TextCapitalization.characters,
            decoration: InputDecoration(
                labelText: 'Course code',
                hintText: 'CSCI 4311',
                border: OutlineInputBorder()),
          ),
          SizedBox(height: 16),
          TextField(
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
                labelText: 'Week (1-14)',
                helperText: 'Enter a number 1-14',
                border: OutlineInputBorder()),
          ),
          SizedBox(height: 16),
          TextField(
            decoration: InputDecoration(
                labelText: 'Shared by', border: OutlineInputBorder()),
          ),
          SizedBox(height: 16),
          TextField(
            keyboardType: TextInputType.url,
            decoration: InputDecoration(
                labelText: 'Link',
                hintText: 'https://...',
                border: OutlineInputBorder()),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          // Milestone 1: just closes the form
          child: FilledButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Save'),
          ),
        ),
      ),
    );
  }
}
