import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../model/note.dart';
import '../model/dbhelper.dart';

class AddNoteScreen extends StatefulWidget {
  @override
  _AddNoteScreenState createState() => _AddNoteScreenState();
}

class _AddNoteScreenState extends State<AddNoteScreen> {
  TextEditingController titleC = TextEditingController();
  TextEditingController descC = TextEditingController();
  List<String> images = [];
  final picker = ImagePicker();
  final db = DBHelper();

  Future<void> pickImage() async {
    final p = await picker.pickImage(source: ImageSource.gallery);
    if (p != null) setState(() => images.add(p.path));
  }

  Future<void> save() async {
    if (titleC.text.trim().isEmpty) return;
    final note = Note(
      title: titleC.text.trim(),
      description: descC.text.trim(),
      date: DateTime.now().toString().split(' ')[0],
      images: images,
    );
    await db.insertNote(note);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext ctx) => Scaffold(
    appBar: AppBar(title: Text('Add Note',
      style: TextStyle(color: Colors.white),),
        backgroundColor: Color(0xFF4e010b),
        iconTheme: IconThemeData(color: Colors.white),
    ),

    body: Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          TextField(controller: titleC,
              decoration: InputDecoration(labelText: 'Title',),),
          SizedBox(height:8),
          TextField(controller: descC,
              maxLines:5,
              decoration: InputDecoration(labelText: 'Description',)),
          SizedBox(height:8),
          Align(
            alignment: Alignment.topLeft,
            child: ElevatedButton.icon(
              onPressed: pickImage,

              icon: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Icon(Icons.photo,color: Colors.white,),
                ],
              ),

              label: Text('Add Image',style: TextStyle(color: Colors.white),),

              style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF4e010b)),
            ),
          ),
          // Wrap(children: images.map((p)=>Image.file(File(p),height:80,width:80,fit:BoxFit.cover)).toList()),
          // Spacer(),
          ElevatedButton.icon(
            onPressed: save,
            icon: Icon(Icons.save),
            label: Text('Save',style: TextStyle(color: Colors.white),),
            style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF4e010b), iconColor:Colors.white),
          ),
        ],
      ),
    ),
  );
}
