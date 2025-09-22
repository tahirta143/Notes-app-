import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../model/dbhelper.dart';
import '../model/note.dart';
// import '../model//profile.dart';

class ProfileScreen extends StatefulWidget {

  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>{
  TextEditingController nameC=TextEditingController(),
      emailC=TextEditingController();
  String? imagePath;
  final picker=ImagePicker(), db=DBHelper();

  @override
  void initState(){
    super.initState();
    db.getProfile().then((p){
      if(p!=null) setState((){nameC.text=p.name; emailC.text=p.email; imagePath=p.imagePath;});
    });
  }

  Future<void> pickImage(){
    return picker.pickImage(source: ImageSource.gallery).then((p){
      if(p!=null) setState(()=>imagePath=p.path);
    });
  }

  Future<void> save()async {
    final p=Profile(id:1,name:nameC.text,email:emailC.text,imagePath:imagePath);
    db.saveProfile(p).then((_){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text('Profile saved')));
    });
  }
  Future<void> logoutUser() async {
    final db = await DBHelper().database;

    // Make sure this is awaited and not nested inside another transaction
    await db.update(
      'users',
      {'isLoggedIn': 0},
      where: 'isLoggedIn = ?',
      whereArgs: [1],
    );
  }

  @override
  Widget build(BuildContext ctx)=>Scaffold(
    appBar: AppBar(title:Text('Profile',style: TextStyle(color: Colors.white),), backgroundColor:Color(0xFF4e010b),
      iconTheme: IconThemeData(color: Colors.white),),
    body:Padding(
      padding:EdgeInsets.all(16),
      child:Column(children:[
        GestureDetector(onTap:pickImage, child:CircleAvatar(radius:50,
            backgroundImage:imagePath!=null?FileImage(File(imagePath!)):null,
            backgroundColor:Colors.grey[300],
            child:imagePath==null?Icon(Icons.person,size:50):null)),
        SizedBox(height:10),
        TextField(controller:nameC, decoration:InputDecoration(labelText:'Name ')),
        SizedBox(height:10),
        TextField(controller:emailC, decoration:InputDecoration(labelText:'Email')),
        SizedBox(height:20),
        ElevatedButton.icon(onPressed:save, icon:Icon(Icons.save,color: Colors.white,),
            label:Text('Save',style: TextStyle(color: Colors.white),),
            style:ElevatedButton.styleFrom(backgroundColor:Color(0xFF4e010b))),
        Spacer(),
        ElevatedButton.icon(

          icon: Icon(Icons.logout,color: Colors.white,),

            label:Text ('logout',style: TextStyle(color: Colors.white),),
            style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF4e010b)),
            onPressed: () async {
            await logoutUser();
            Navigator.pushReplacementNamed(context, '/login');

               })
      ]
      ),
    ),
  );
}
