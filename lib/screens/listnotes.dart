import 'dart:io';
import 'package:flutter/material.dart';
import 'package:path/path.dart';
import '../model/note.dart';
import '../model/dbhelper.dart';
import './editnote.dart';

class ListNotesScreen extends StatelessWidget {
  final db = DBHelper();
  @override
  Widget build(BuildContext ctx)=>Scaffold(
    appBar: AppBar(title:Text('All Notes'), backgroundColor: Color(0xFF4e010b)),
    body: FutureBuilder<List<Note>>(
      future: db.getNotes(),
      builder:(c,s){
        if(!s.hasData) return Center(child:CircularProgressIndicator());
        final notes=s.data!;
        return ListView.builder(
            itemCount: notes.length,
            itemBuilder:(_,i){
              final n=notes[i];
              return Card(
                  margin: EdgeInsets.all(8),
                  child: ListTile(
                      leading:n.images.isNotEmpty && File(n.images[0]).existsSync()
                          ? Image.file(File(n.images[0]),width:50,height:50,fit:BoxFit.cover)
                          : Icon(Icons.note),
                      title:Text(n.title),
                      subtitle:Text(n.date),
                      onTap:()async{
                        await Navigator.push(ctx,MaterialPageRoute(builder: (context) =>EditNoteScreen(n)));
                        (ctx as Element).markNeedsBuild();
                      }
                  )
              );
            }
        );
      },
    ),
  );
}
