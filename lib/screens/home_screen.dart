import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../models/note.dart';
import '../services/auth_service.dart';
import '../services/notes_service.dart';
import '../widgets/note_editor_dialog.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({required this.user, super.key});

  final User user;
  final NotesService _notesService = NotesService(FirebaseFirestore.instance);

  Future<void> _createNote(BuildContext context) async {
    final result = await showDialog<NoteEditorResult>(
      context: context,
      builder: (_) => const NoteEditorDialog(),
    );
    if (result == null) return;

    await _notesService.createNote(
      uid: user.uid,
      title: result.title,
      body: result.body,
    );
  }

  Future<void> _editNote(BuildContext context, Note note) async {
    final result = await showDialog<NoteEditorResult>(
      context: context,
      builder: (_) => NoteEditorDialog(
        initialTitle: note.title,
        initialBody: note.body,
      ),
    );
    if (result == null) return;

    await _notesService.updateNote(
      uid: user.uid,
      noteId: note.id,
      title: result.title,
      body: result.body,
    );
  }

  Future<void> _deleteNote(Note note) async {
    await _notesService.deleteNote(uid: user.uid, noteId: note.id);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Notes'),
        actions: [
          IconButton(
            tooltip: 'Logout',
            onPressed: AuthService.signOut,
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _createNote(context),
        icon: const Icon(Icons.add),
        label: const Text('Add note'),
      ),
      body: StreamBuilder<List<Note>>(
        stream: _notesService.watchNotes(user.uid),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Text('Failed to load notes: ${snapshot.error}'),
            );
          }

          final notes = snapshot.data ?? <Note>[];
          if (notes.isEmpty) {
            return const Center(
              child: Text('No notes yet. Tap “Add note” to create one.'),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
            itemCount: notes.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final note = notes[index];
              return Card(
                child: ListTile(
                  title: Text(note.title.isEmpty ? '(Untitled)' : note.title),
                  subtitle: Text(
                    note.body,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  onTap: () => _editNote(context, note),
                  trailing: IconButton(
                    tooltip: 'Delete',
                    onPressed: () => _deleteNote(note),
                    icon: const Icon(Icons.delete_outline),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
