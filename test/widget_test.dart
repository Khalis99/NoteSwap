import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:noteswap/main.dart';
import 'package:noteswap/models/note.dart';

void main() {
  testWidgets('Milestone 1: list shows dummy notes and navigation works',
      (tester) async {
    await tester.pumpWidget(const NoteSwapApp());

    // Notes list with dummy notes
    expect(find.text('Week 4 notes'), findsOneWidget);
    expect(find.text('Flutter setup'), findsOneWidget);

    // Tap a note -> Note Detail
    await tester.tap(find.text('Week 4 notes'));
    await tester.pumpAndSettle();
    expect(find.text('Note Detail'), findsOneWidget);
    expect(find.text('Shared by Khalis'), findsOneWidget);

    // Edit -> form prefilled
    await tester.tap(find.text('Edit'));
    await tester.pumpAndSettle();
    expect(find.text('Edit Note'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.close));
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();

    // FAB -> Add Note form
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();
    expect(find.text('Add Note'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.close));
    await tester.pumpAndSettle();

    // Bottom nav -> About
    await tester.tap(find.text('About'));
    await tester.pumpAndSettle();
    expect(find.text('Topic 22 · CSCI 4311 · v1.0'), findsOneWidget);
  });

  test('Note toJson/fromJson round trip', () {
    final note = Note(
      id: '1',
      title: 'T',
      courseCode: 'CSCI 4311',
      sharedBy: 'Khalis',
      week: 6,
      link: 'https://example.com',
      createdAt: DateTime(2026, 11, 26),
      isFavourite: true,
    );
    final copy = Note.fromJson(note.toJson());
    expect(copy.toJson(), note.toJson());
  });
}
