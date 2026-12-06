# NoteSwap

**CSCI 4311 Mobile Application Development (Section 2), Topic 22: Notes Exchange**

NoteSwap lets KICT students share links to their lecture notes, tagged by course code, so classmates can find notes for a course in seconds.

**Twist:** filter the list by course code (e.g. CSCI 4311).

## Features

### Core
- **Notes list** with a custom `NoteCard` widget
- **Search as you type** across title, course code and who shared the note
- **Course code filter:** one chip per course, plus "All"
- **Add / edit a note**, with validation:
  - every field is required
  - course code must be 4 letters + 4 digits; `csci4311` is saved as `CSCI 4311`
  - week must be 1–14
  - the link must start with `http://` or `https://`
- **Note detail** page
- **Delete with a confirm dialog**
- **Data survives a restart:** notes are saved with `shared_preferences`
- **Bottom navigation:** Notes | Favs | About

### Extensions
| Code | Extension | Where |
|---|---|---|
| E1 | Favourite notes + "favourites only" view | Star on each `NoteCard` or on the detail page; **Favs** tab reuses `NoteCard` |
| E6 | Copy note link to clipboard | **Copy Link** on the detail page, ready to paste into a class WhatsApp group |
| E7 | Empty state | Friendly icon and message when no notes match the search/filter, when there are no notes, or when there are no favourites |

## Running the app

You need the Flutter SDK (stable channel; developed with Flutter 3.47 / Dart 3.13).

```bash
flutter pub get
flutter run            # pick an Android emulator, Chrome, etc.
flutter test           # widget + unit tests
```

On first launch the app shows 5 sample notes. After that it loads whatever was saved. To start fresh, uninstall the app or clear its storage.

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

### Note model

| Field | Type | Example |
|---|---|---|
| id | String | `1732600000000` (timestamp) |
| title | String | Week 4 notes |
| courseCode | String | CSCI 4311 |
| sharedBy | String | Khalis |
| week | int | 6 |
| link | String | https://drive.google.com/... |
| createdAt | DateTime | 2026-11-26 |
| isFavourite | bool | false |

### How data flows

`ShellScreen` holds the list of notes. It passes the notes down to the Notes and Favs tabs, together with `onAdd`, `onUpdate` and `onDelete` callbacks. Every callback updates the state and calls `NoteStorage.save()`, so any change is written to the device straight away.

## Team

| Member | Owns |
|---|---|
| Muhammad Khalis Bin Mohd Zakaria | Note model + toJson/fromJson, NoteStorage, bottom-nav shell, README |
| Anas Imran Bin Ismail | Notes List screen: search, course code filter, NoteCard, E7 empty state |
| Adni Nisrina Binti Zailanee | Add/Edit Note form: create + update, validation rules |
| Umairah Izzati Binti Badly Shah | Note Detail screen: delete with confirm dialog, E1 favourites + Favs tab, E6 copy link, About screen |
