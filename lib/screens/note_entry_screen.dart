import 'dart:convert';
import 'package:dailyquest_version2/data/note_cloud_service.dart';
import 'package:flutter/material.dart';
import 'package:zefyrka/zefyrka.dart';

// ignore: unused_import
import '../data/supabase_service.dart';

class NoteEntryScreen extends StatefulWidget {
  final String? notebookId;
  final String notebookTitle;
  final Color notebookColor;
  final String? initialText;

  const NoteEntryScreen({
    super.key,
    required this.notebookId,
    required this.notebookTitle,
    required this.notebookColor,
    this.initialText,
  });

  @override
  State<NoteEntryScreen> createState() => _NoteEntryScreenState();
}

class _NoteEntryScreenState extends State<NoteEntryScreen> {
  late ZefyrController controller;
  final focusNode = FocusNode();

  @override
  void initState() {
    super.initState();

    NotusDocument doc;
    if (widget.initialText != null) {
      doc = NotusDocument.fromJson(jsonDecode(widget.initialText!));
    } else {
      doc = NotusDocument();
    }

    controller = ZefyrController(doc);
  }

  Future<void> saveNote() async {
    if (controller.document.length == 0) return;

    await supabase.from('notes').insert({
      'notebook_id': widget.notebookId,
      'content': controller.document.toJson(),
    });

    if (!mounted) return;
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.notebookTitle),
        backgroundColor: widget.notebookColor,
      ),
      body: Column(
        children: [
          ZefyrToolbar.basic(controller: controller),
          Expanded(
            child: ZefyrEditor(
              controller: controller,
              focusNode: focusNode,
              padding: const EdgeInsets.all(16),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: ElevatedButton(
              onPressed: saveNote,
              child: const Text("Save"),
            ),
          )
        ],
      ),
    );
  }
}