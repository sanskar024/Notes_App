import 'package:flutter/material.dart';
import 'package:notes_app/provider.dart';
import 'package:provider/provider.dart';
import 'add_notes.dart';
import 'db.dart'; // Imports your database helper

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  // A variable for your database helper class
  //data? dbRef;
  TextEditingController titleController=TextEditingController();
  TextEditingController descController=TextEditingController();
  // The list that holds the notes and is used by the UI
 // List<Map<String, dynamic>> noteList = [];

  @override
  void initState() {
    super.initState();
    context.read<Dbprovider>().getinitialnotes();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      // Set the title of the app bar
      appBar: AppBar(
        title: Center(child: const Text("Notes")),
      ),
      body: Consumer<Dbprovider>(
        builder: (ctx, provider, _) {
          List<Map<String, dynamic>> noteList = provider.getNotes();
          return noteList.isNotEmpty
              // If the list has notes, build the list view
              ? ListView.builder(
                  itemCount: noteList.length,
                  itemBuilder: (_, index) {
                    return Card(
                      color: Color(0xFFFFA6C9),
                      margin: const EdgeInsets.symmetric(
                          vertical: 4, horizontal: 8),
                      child: ListTile(
                        title: Text(
                          noteList[index]["title"].toString(),
                          style: TextStyle(color: Colors.black),
                        ),
                        subtitle: Text(
                          noteList[index]["desc"].toString(),
                          style: TextStyle(color: Color(0xffffecef)),
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                                onPressed: () {
                                  var id = noteList[index]["id"];
                                   titleController.text = noteList[index]["title"].toString();
                                   descController.text = noteList[index]["desc"].toString();
                                   Navigator.push(context, MaterialPageRoute(builder: (context)=> AddNotes( noteId: id,initialTitle: noteList[index]["title"].toString(),initialDesc: noteList[index]["desc"].toString(),)));
                                },
                                icon: Icon(Icons.edit, color: Colors.black)),
                            IconButton(onPressed: (){
                              context.read<Dbprovider>().delete(noteList[index]["id"]);

                            }, icon: Icon(Icons.delete,color: Colors.black,))
                          ],
                        ),
                      ),
                    );
                  },
                )
              // If the list is empty, show a message
              : const Center(child: Text("NO NOTES YET!!"));
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          // Navigate to AddNotesScreen for adding a new note
          // Clear controllers for a new note
          titleController.clear();
          descController.clear();
          Navigator.push(context, MaterialPageRoute(builder: (context)=> AddNotes()),); // Refresh on return
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
