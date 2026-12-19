# NoteSwap — CSCI 4311 Group Project

Section 2 · Group <number> · Topic 22 — Notes Exchange

NoteSwap lets KICT students share links to their lecture notes, tagged by course code, so classmates can find notes for a course in seconds.

**Twist:** filter the notes list by course code (e.g. CSCI 4311).

## Members

1. Muhammad Khalis Bin Mohd Zakaria (<matric no>) — built: Note model (toJson/fromJson), NoteStorage (shared_preferences), bottom-nav shell, README
2. Anas Imran Bin Ismail (<matric no>) — built: Notes List screen, search, course code filter (twist), NoteCard widget, E7 empty state
3. Adni Nisrina Binti Zailanee (<matric no>) — built: Add/Edit Note form, validation rules, create + update
4. Umairah Izzati Binti Badly Shah (<matric no>) — built: Note Detail screen, delete with confirm dialog, E1 favourites + Favs tab, E6 copy link, About screen

## How to run it

```bash
flutter pub get
flutter run
```

Developed with Flutter 3.47 (stable) / Dart 3.13. On first launch the app shows 5 sample notes. After that it loads whatever was saved on the device. Run `flutter test` for the widget and unit tests.

## Demo video (unlisted)

All four members are in one combined video: https://youtu.be/rQcOQkrAEoc

| Member | Demonstrates |
|---|---|
| Khalis | Note model, saving with shared_preferences, bottom navigation, restart (data is still there) |
| Anas | Notes list, search, course code filter (twist), E7 empty state |
| Adni | Add form + validation, edit a note |
| Umairah | Note detail, delete with confirm dialog, E1 favourites, E6 copy link, About |

## Features checklist

Core spec:
- [x] 1. Four screens — list, detail, add/edit form, About
- [x] 2. One model class with 5+ fields (`Note` has 8)
- [x] 3. Full CRUD — add, read, edit, delete with confirm dialog
- [x] 4. Data survives a restart (shared_preferences)
- [x] 5. Search / filter on the list
- [x] 6. Form validation — at least 2 rules (required fields, course code format, week 1–14, valid link)
- [x] 7. One custom widget reused in 2 places (`NoteCard` in the Notes and Favs tabs)

Extensions (required: members - 1 = 3):
- [x] E1 Favourite notes + "favourites only" view (Favs tab)
- [x] E6 Copy note link to clipboard
- [x] E7 Empty state

## Contribution table

| Member | Built |
|---|---|
| Khalis | `lib/models/note.dart`, `lib/data/note_storage.dart`, `lib/data/dummy_notes.dart`, `lib/shell_screen.dart`, `lib/main.dart`, README |
| Anas | `lib/screens/notes_list_screen.dart` (search + course filter), `lib/widgets/note_card.dart`, `lib/widgets/empty_state.dart` |
| Adni | `lib/screens/note_form_screen.dart` (add/edit form, validation, create + update) |
| Umairah | `lib/screens/note_detail_screen.dart` (detail, delete confirm, copy link), `lib/screens/favourites_screen.dart`, `lib/screens/about_screen.dart` |

## Project structure

```
lib/
├── main.dart                      # MaterialApp + theme
├── shell_screen.dart              # bottom-nav shell; owns the notes list, saves on every change
├── models/
│   └── note.dart                  # Note (8 fields), copyWith, toJson/fromJson, formatDate
├── data/
│   ├── dummy_notes.dart           # 5 sample notes for first launch
│   └── note_storage.dart          # NoteStorage: load/save via shared_preferences
├── screens/
│   ├── notes_list_screen.dart     # search, course filter, list, add button
│   ├── note_detail_screen.dart    # favourite, copy link, edit, delete
│   ├── note_form_screen.dart      # add / edit form with validation
│   ├── favourites_screen.dart     # starred notes only
│   └── about_screen.dart          # app info + team
└── widgets/
    ├── note_card.dart             # custom widget used by Notes and Favs
    └── empty_state.dart           # E7 empty state
```
