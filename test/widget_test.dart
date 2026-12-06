import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:noteswap/data/note_storage.dart';
import 'package:noteswap/main.dart';
import 'package:noteswap/models/note.dart';

Finder field(String label) => find.widgetWithText(TextFormField, label);

Future<void> startApp(WidgetTester tester) async {
  await tester.pumpWidget(const NoteSwapApp());
  await tester.pumpAndSettle();
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets('search, course code filter and E7 empty state', (tester) async {
    await startApp(tester);
    expect(find.text('Week 4 notes'), findsOneWidget);

    // search-as-you-type
    await tester.enterText(find.byType(TextField).first, 'flutter');
    await tester.pump();
    expect(find.text('Flutter setup'), findsOneWidget);
    expect(find.text('Week 4 notes'), findsNothing);
    await tester.tap(find.byIcon(Icons.clear));
    await tester.pump();

    // course code chip
    await tester.tap(find.widgetWithText(ChoiceChip, 'CSCI 4311'));
    await tester.pump();
    expect(find.text('Week 4 notes'), findsOneWidget);
    expect(find.text('Flutter setup'), findsOneWidget);
    expect(find.text('Subnetting practice'), findsNothing);

    // E7: nothing matches -> empty state, and its button clears everything
    await tester.enterText(find.byType(TextField).first, 'zzz');
    await tester.pump();
    expect(find.text('No notes found'), findsOneWidget);
    await tester.tap(find.text('Clear search & filter'));
    await tester.pump();
    expect(find.text('Subnetting practice'), findsOneWidget);
  });

  testWidgets('add with validation, edit, delete, and data is saved', (
    tester,
  ) async {
    await startApp(tester);

    // Add: empty form shows errors
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save'));
    await tester.pump();
    expect(find.text('Title is required'), findsOneWidget);

    await tester.enterText(field('Title'), 'Exam tips');
    await tester.enterText(field('Course code'), 'csci4311');
    await tester.enterText(field('Week (1-14)'), '15');
    await tester.enterText(field('Shared by'), 'Adni');
    await tester.enterText(field('Link'), 'drive.google.com');
    await tester.tap(find.text('Save'));
    await tester.pump();
    expect(find.text('Enter a number 1-14'), findsWidgets);
    expect(
      find.text('Enter a valid link starting with https://'),
      findsOneWidget,
    );

    await tester.enterText(field('Week (1-14)'), '9');
    await tester.enterText(field('Link'), 'https://drive.google.com/x');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.text('Exam tips'), findsOneWidget);
    expect(find.text('CSCI 4311 · Week 9'), findsOneWidget); // normalized

    // Edit: detail page updates in place
    await tester.tap(find.text('Exam tips'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Edit'));
    await tester.pumpAndSettle();
    expect(find.text('Edit Note'), findsOneWidget);
    await tester.enterText(field('Title'), 'Final exam tips');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.text('Note Detail'), findsOneWidget);
    expect(find.text('Final exam tips'), findsOneWidget);

    // Delete: cancel first, then confirm
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.text('Note Detail'), findsOneWidget);
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Delete'));
    await tester.pumpAndSettle();
    expect(find.text('Notes'), findsWidgets);
    expect(find.text('Final exam tips'), findsNothing);

    final saved = await NoteStorage.load();
    expect(saved!.map((n) => n.title), isNot(contains('Final exam tips')));
    expect(saved.length, 5);
  });

  testWidgets('E1 favourites tab and E6 copy link', (tester) async {
    String? copied;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'Clipboard.setData') {
          copied = (call.arguments as Map)['text'] as String;
        }
        return null;
      },
    );
    await startApp(tester);

    // Favs tab starts with the one starred dummy note
    await tester.tap(find.text('Favs'));
    await tester.pumpAndSettle();
    expect(find.text('Week 4 notes'), findsOneWidget);
    expect(find.text('Flutter setup'), findsNothing);

    // un-star it from the card -> empty state
    await tester.tap(find.byIcon(Icons.star).first);
    await tester.pumpAndSettle();
    expect(find.text('No favourites yet'), findsOneWidget);

    // star "Flutter setup" from its detail page
    await tester.tap(find.text('Notes'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Flutter setup'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add to favourites'));
    await tester.pump();
    expect(find.text('Remove from favourites'), findsOneWidget);

    // E6 copy link
    await tester.tap(find.text('Copy Link'));
    await tester.pump();
    expect(copied, 'https://drive.google.com/file/d/flutter-setup');
    expect(find.text('Link copied to clipboard'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Favs'));
    await tester.pumpAndSettle();
    expect(find.text('Flutter setup'), findsOneWidget);

    final saved = await NoteStorage.load();
    expect(saved!.where((n) => n.isFavourite).map((n) => n.title), [
      'Flutter setup',
    ]);
  });

  testWidgets('saved notes are loaded on restart', (tester) async {
    await NoteStorage.save([
      Note(
        id: '1',
        title: 'Saved before restart',
        courseCode: 'CSCI 4311',
        sharedBy: 'Khalis',
        week: 2,
        link: 'https://example.com',
        createdAt: DateTime(2026, 12, 1),
      ),
    ]);
    await startApp(tester);
    expect(find.text('Saved before restart'), findsOneWidget);
    expect(find.text('Week 4 notes'), findsNothing); // no dummy notes
  });

  testWidgets('E7 empty state when there are no notes at all', (tester) async {
    await NoteStorage.save([]);
    await startApp(tester);
    expect(find.text('No notes yet'), findsOneWidget);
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
