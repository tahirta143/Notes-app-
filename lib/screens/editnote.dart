import 'dart:io';
import 'package:flutter/material.dart';
import '../model/note.dart';
import '../model/dbhelper.dart';
import 'package:image_picker/image_picker.dart';

class EditNoteScreen extends StatefulWidget {
  final Note note;
  EditNoteScreen(this.note);
  @override
  _EditNoteScreenState createState() =>_EditNoteScreenState();
}

class _EditNoteScreenState extends State<EditNoteScreen> {
   late TextEditingController title, desc;
  List<String> images = [];
  final picker = ImagePicker();
  final db = DBHelper();

  @override
  void initState(){
    super.initState();
    title = TextEditingController(text: widget.note.title);
    desc = TextEditingController(text: widget.note.description);
    images = List.from(widget.note.images);
  }

  Future<void> pickImage(){
    return picker.pickImage(source: ImageSource.gallery).then((p){
      if(p!=null) setState(()=>images.add(p.path));
    });
  }

  Future<void> updateNote(){
    final n = Note(
      id: widget.note.id,
      title: title.text.trim(),
      description: desc.text.trim(),
      date: widget.note.date,
      images: images,
    );
    return db.updateNote(n).then((_)=>Navigator.pop(context));
  }

  Future<void> deleteNote(){
    return db.deleteNote(widget.note.id!).then((_)=>Navigator.pop(context));
  }

  @override
  Widget build(BuildContext ctx)=>Scaffold(
    appBar: AppBar(title: Text('Edit Note',
      style: TextStyle(color: Colors.white),),
      backgroundColor: Color(0xFF4e010b),
      iconTheme: IconThemeData(color: Colors.white),
    ),
    body: Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          TextField(controller: title, decoration: InputDecoration(labelText:'Title')),
          SizedBox(height:8),
          TextField(controller: desc, decoration: InputDecoration(labelText:'Description'), maxLines:5),
          SizedBox(height:8),
          Align(
              alignment: Alignment.topLeft,
              child: ElevatedButton.icon(onPressed: pickImage, icon: Icon(Icons.photo,color: Colors.white,),
                  label: Text('Add Image',style: TextStyle(color: Colors.white),),
                  style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF4e010b)))),
          Wrap(children: images.map((p)=>Image.file(File(p),
              height:80,
              width:80,fit:BoxFit.cover)).toList()),
          // Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children:[
              ElevatedButton.icon(onPressed: deleteNote,
                  icon:Icon(Icons.delete,color: Colors.white,),
                  label:Text('Delete',style: TextStyle(color: Colors.white),),
                  style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF4e010b))),
              ElevatedButton.icon(onPressed: updateNote,
                  icon:Icon(Icons.save,color: Colors.white,),
                  label:Text('Update',
                    style: TextStyle(color: Colors.white),
                  ),
                  style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF4e010b))),
            ],
          )
        ],
      ),
    ),
  );
}
