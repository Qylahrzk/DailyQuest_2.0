import 'dart:convert';
import 'package:dailyquest_version2/data/note_cloud_service.dart';
import 'package:flutter/material.dart';
import 'package:zefyrka/zefyrka.dart';
import 'note_entry_screen.dart';

class NotebookDetailScreen extends StatefulWidget {
  final Map<String, dynamic> notebook;

  const NotebookDetailScreen({super.key, required this.notebook});

  @override
  State<NotebookDetailScreen> createState() => _NotebookDetailScreenState();
}

class _NotebookDetailScreenState extends State<NotebookDetailScreen> {
  List<Map<String, dynamic>> notes = [];

  @override
  void initState() {
    super.initState();
    loadNotes();
  }

  Future<void> loadNotes() async {
    final res = await supabase
        .from('notes')
        .select()
        .eq('notebook_id', widget.notebook['id'])
        .order('created_at', ascending: false);

    setState(() {
      notes = List<Map<String, dynamic>>.from(res);
    });
  }

  void openNoteEditor(Map<String, dynamic> note) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => NoteEntryScreen(
          notebookId: widget.notebook['id'],
          notebookTitle: widget.notebook['title'],
          notebookColor: Color(widget.notebook['color']),
          initialText: jsonEncode(note['content']),
        ),
      ),
    ).then((_) => loadNotes());
  }

  Future<void> createNote() async {
    final doc = NotusDocument()..insert(0, "New note...");
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => NoteEntryScreen(
          notebookId: widget.notebook['id'],
          notebookTitle: widget.notebook['title'],
          notebookColor: Color(widget.notebook['color']),
          initialText: jsonEncode(doc.toJson()),
        ),
      ),
    ).then((_) => loadNotes());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.notebook['title']),
        backgroundColor: Color(widget.notebook['color']),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: notes.length,
        itemBuilder: (_, i) {
          final note = notes[i];
          return Card(
            child: ListTile(
              title: Text(
                "Note ${i + 1}",
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(note['created_at']),
              onTap: () => openNoteEditor(note),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: createNote,
        backgroundColor: Color(widget.notebook['color']),
        child: const Icon(Icons.add),
      ),
    );
  }
}