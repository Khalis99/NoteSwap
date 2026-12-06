import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  static const _team = ['Khalis', 'Anas', 'Nis', 'Umairah'];

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SizedBox(height: 16),
          Icon(
            Icons.menu_book_outlined,
            size: 72,
            color: Theme.of(context).colorScheme.primary,
          ),
          const SizedBox(height: 8),
          Text(
            'NoteSwap',
            textAlign: TextAlign.center,
            style: text.headlineSmall,
          ),
          const Text(
            'Topic 22 · CSCI 4311 · v1.0',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          Text('Team', style: text.titleMedium),
          const SizedBox(height: 8),
          for (final name in _team)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.person_outline),
              title: Text(name),
            ),
        ],
      ),
    );
  }
}
