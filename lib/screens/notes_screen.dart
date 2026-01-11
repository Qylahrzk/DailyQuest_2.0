import 'dart:convert';
import 'package:dailyquest_version2/data/note_cloud_service.dart';
import 'package:dailyquest_version2/screens/note_entry_screen.dart';
import 'package:dailyquest_version2/screens/notebook_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:zefyrka/zefyrka.dart';
// ignore: unused_import
import '../screens/scan_note_util.dart';

class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  List<Map<String, dynamic>> notebooks = [];
  List<Map<String, dynamic>> filtered = [];
  final searchController = TextEditingController();
  int xp = 0;

  @override
  void initState() {
    super.initState();
    loadNotebooks();
    searchController.addListener(filterNotebooks);
  }

  Future<void> loadNotebooks() async {
    final res = await supabase
        .from('notebooks')
        .select()
        .order('created_at');

    setState(() {
      notebooks = List<Map<String, dynamic>>.from(res);
      filtered = notebooks;
    });
  }

  void filterNotebooks() {
    final q = searchController.text.toLowerCase();
    setState(() {
      filtered = notebooks
          .where((n) => n['title'].toLowerCase().contains(q))
          .toList();
    });
  }

  Future<void> createNotebook() async {
    final controller = TextEditingController();

    await showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("New Notebook"),
        content: TextField(controller: controller),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          ElevatedButton(
            onPressed: () async {
              await supabase.from('notebooks').insert({
                'title': controller.text.trim(),
                'color': Colors.primaries[notebooks.length % Colors.primaries.length].value,
              });
              Navigator.pop(context);
              loadNotebooks();
            },
            child: const Text("Create"),
          )
        ],
      ),
    );
  }

  void openNotebook(Map<String, dynamic> notebook) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => NotebookDetailScreen(notebook: notebook),
      ),
    ).then((_) => loadNotebooks());
  }

  Future<void> writeNote() async {
    final doc = NotusDocument()..insert(0, "What’s on your mind today?");
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => NoteEntryScreen(
          notebookId: null,
          notebookTitle: "New Note",
          notebookColor: Colors.grey,
          initialText: jsonEncode(doc.toJson()),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("YOUR NOTE"),
        actions: [
          IconButton(icon: const Icon(Icons.add), onPressed: createNotebook),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: searchController,
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: "Search notebooks...",
              ),
            ),
          ),
          SizedBox(
            height: 160,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: filtered.length,
              itemBuilder: (_, i) {
                final nb = filtered[i];
                return GestureDetector(
                  onTap: () => openNotebook(nb),
                  child: Container(
                    width: 140,
                    margin: const EdgeInsets.only(right: 12),
                    decoration: BoxDecoration(
                      color: Color(nb['color']),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Center(
                      child: Text(
                        nb['title'],
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.all(16),
            child: ElevatedButton.icon(
              icon: const Icon(Icons.edit),
              label: const Text("Write Note"),
              onPressed: writeNote,
            ),
          )
        ],
      ),
    );
  }
}