import 'dart:io';
import 'package:flutter/material.dart';
import 'package:note/screens/addnote.dart';
import 'package:note/screens/editnote.dart';
import 'package:note/screens/profile.dart';
import '../model/note.dart';
import '../model/dbhelper.dart';
// import './addnote.dart';
// import 'edit_note.dart';
// import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final db = DBHelper();
  List<Note> allNotes = [];
  List<Note> filteredNotes = [];
  final TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _fetchNotes();
    searchController.addListener(_onSearch);
  }

  Future<void> _fetchNotes() async {
    allNotes = await db.getNotes();
    setState(() => filteredNotes = allNotes);
  }

  void _onSearch() {
    final q = searchController.text.toLowerCase();
    setState(() {
      filteredNotes = allNotes.where((n) =>
      n.title.toLowerCase().contains(q) ||
          n.description.toLowerCase().contains(q)
      ).toList();
    });
  }

  Future<void> _handleAdd() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => AddNoteScreen()),
    );
    _fetchNotes();
  }

  Future<void> _handleEdit(Note note) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => EditNoteScreen(note)),
    );
    _fetchNotes();
  }

  Future<void> _handleDelete(int id) async {
    await db.deleteNote(id);
    _fetchNotes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFfefefe),
      appBar: AppBar(
        backgroundColor: Color(0xFF4e010b),
        title: Text('My Notes',style: TextStyle(color: Colors.white),),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.person,color: Colors.white,),
            onPressed: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => ProfileScreen()));
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(10),
              child: TextField(
                controller: searchController,
                decoration: InputDecoration(
                  hintText: 'Search notes...',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12)

                  ),
                ),
              ),
            ),

            Expanded(
              child: filteredNotes.isEmpty
                  ? Center(
                child: Text(
                  'No notes found.',
                  style: TextStyle(color: Colors.grey),
                ),
              )
                  : ListView.builder(
                itemCount: filteredNotes.length,
                itemBuilder: (c, i) {
                  final n = filteredNotes[i];
                  return Card(
                    margin: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    elevation: 3,
                    child: ListTile(
                      leading: n.images.isNotEmpty && File(n.images[0]).existsSync()
                          ? ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.file(
                          File(n.images[0]),
                          width: 50,
                          height: 50,
                          fit: BoxFit.cover,
                        ),
                      )
                          : CircleAvatar(
                        backgroundColor: Colors.grey[300],
                        child: Icon(Icons.note, color: Colors.black),
                      ),
                      title: Text(n.title),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            n.description.length > 50
                                ? '${n.description.substring(0, 50)}...'
                                : n.description,
                            style: TextStyle(color: Colors.black87),
                          ),
                          SizedBox(height: 4),
                          Text(
                            n.date,
                            style: TextStyle(color: Colors.grey, fontSize: 12),
                          ),
                        ],
                      ),
                      onTap: () => _handleEdit(n),
                      trailing: IconButton(
                        icon: Icon(Icons.delete),
                        onPressed: () => _handleDelete(n.id!),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Color(0xFF4e010b),
        onPressed: _handleAdd,
        child: Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
