import 'package:flutter/material.dart';
import 'package:noteswap/data/dummy_notes.dart';
import 'package:noteswap/models/note.dart';
import 'package:noteswap/screens/about_screen.dart';
import 'package:noteswap/screens/favourites_screen.dart';
import 'package:noteswap/screens/notes_list_screen.dart';

// Bottom-nav shell: Notes | Favs | About
class ShellScreen extends StatefulWidget {
  const ShellScreen({super.key});

  @override
  State<ShellScreen> createState() => _ShellScreenState();
}

class _ShellScreenState extends State<ShellScreen> {
  int _tab = 0;
  // our own copy, safe to change (NoteStorage takes over in Milestone 2)
  final List<Note> _notes = List.of(dummyNotes);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _tab,
        children: [
          NotesListScreen(notes: _notes),
          FavouritesScreen(notes: _notes),
          const AboutScreen(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: const [
          NavigationDestination(
              icon: Icon(Icons.description_outlined),
              selectedIcon: Icon(Icons.description),
              label: 'Notes'),
          NavigationDestination(
              icon: Icon(Icons.star_border),
              selectedIcon: Icon(Icons.star),
              label: 'Favs'),
          NavigationDestination(
              icon: Icon(Icons.info_outline),
              selectedIcon: Icon(Icons.info),
              label: 'About'),
        ],
      ),
    );
  }
}
