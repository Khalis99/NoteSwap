import 'package:noteswap/models/note.dart';

// 5 dummy notes for Milestone 1 (replaced by NoteStorage in Milestone 2)
final List<Note> dummyNotes = [
  Note(
    id: '1732600000000',
    title: 'Week 4 notes',
    courseCode: 'CSCI 4311',
    sharedBy: 'Khalis',
    week: 4,
    link: 'https://drive.google.com/file/d/week4-mad',
    createdAt: DateTime(2026, 10, 26),
    isFavourite: true,
  ),
  Note(
    id: '1732600000001',
    title: 'Flutter setup',
    courseCode: 'CSCI 4311',
    sharedBy: 'Anas',
    week: 1,
    link: 'https://drive.google.com/file/d/flutter-setup',
    createdAt: DateTime(2026, 9, 28),
  ),
  Note(
    id: '1732600000002',
    title: 'Normalization cheat sheet',
    courseCode: 'INFO 3305',
    sharedBy: 'Nis',
    week: 6,
    link: 'https://drive.google.com/file/d/normalization',
    createdAt: DateTime(2026, 11, 2),
  ),
  Note(
    id: '1732600000003',
    title: 'Sorting algorithms summary',
    courseCode: 'CSCI 2315',
    sharedBy: 'Umairah',
    week: 5,
    link: 'https://drive.google.com/file/d/sorting',
    createdAt: DateTime(2026, 10, 19),
    isFavourite: true,
  ),
  Note(
    id: '1732600000004',
    title: 'Subnetting practice',
    courseCode: 'CSCI 3300',
    sharedBy: 'Khalis',
    week: 7,
    link: 'https://drive.google.com/file/d/subnetting',
    createdAt: DateTime(2026, 11, 16),
  ),
];
