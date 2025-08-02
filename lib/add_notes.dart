import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:notes_app/provider.dart';
import 'package:provider/provider.dart';

class AddNotes extends StatelessWidget {
  final int? noteId; // null = add, not null = update
  final String? initialTitle;
  final String? initialDesc;
  AddNotes({
    super.key,
    this.noteId,
    this.initialTitle,
    this.initialDesc,
  });




  @override
  Widget build(BuildContext context) {
    TextEditingController titleController=TextEditingController( text: initialTitle??" " );
    TextEditingController descController=TextEditingController( text: initialDesc??" ");

    return Scaffold(
        appBar: AppBar(
          title: Text(noteId == null ? "Add Notes" : "Update Notes"),
          centerTitle: true,
        ),
      body: Container(
    width: double.infinity,
    padding: EdgeInsets.all(16),
    child: Column(
    mainAxisSize: MainAxisSize.min,
    children: [
 Center(
 child: Text(
 noteId == null ? "Add Note" : "Update Note",
 style: TextStyle(
 fontSize: 21,
 fontWeight: FontWeight.bold,
 ),
 ),
 ),
    SizedBox(height: 20,),
    TextFormField(
    controller: titleController,
    decoration: InputDecoration(
    hintText: "Enter Title here",
    label: Text("Title"),
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(11)),
    ),
    ),
    SizedBox(height: 20,),
    TextFormField(
    controller: descController,
    maxLines: 4,
    decoration: InputDecoration(
    hintText: "Enter description here",
    label: Text("Description"),
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(11)),
    ),
    ),
    SizedBox(height: 12,),
       ElevatedButton(onPressed: () async {
         if (noteId != null){
           context.read<Dbprovider>().update(noteId!, titleController.text, descController.text);
         }
         else {
           context.read<Dbprovider>().addnotes(titleController.text, descController.text);
           titleController.clear();
           descController.clear();
         }
         Navigator.pop(context);
      }, child: Text( noteId != null ? "Update" : "Add")),
    ],
    ) ,
      )  );
  }
}
