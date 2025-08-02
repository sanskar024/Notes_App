import 'package:flutter/cupertino.dart';
import 'package:notes_app/db.dart';
import 'db.dart';
List<Map<String, dynamic>> _mdata = [];

class Dbprovider extends ChangeNotifier{
Dbprovider({required this.dbref});
  data? dbref;
void addnotes(String title,String desc)async {
  dbref = data.instance;
  bool? check = await dbref?.addNote(title: title, desc: desc);
  if (check==true) {
    _mdata = (await dbref?.getAllNotes())!;
    notifyListeners();
  }
}
List<Map<String, dynamic>> getNotes()=> _mdata;

void getinitialnotes() async{
  _mdata = (await dbref?.getAllNotes())!;
  notifyListeners();

}
  Future <void> update(int id,String title,String desc)async{
dbref=data.instance;
bool? check=await dbref?.update(id, title, desc);
if(check==true) {
  _mdata = (await dbref?.getAllNotes())!;
  notifyListeners();
}
}
void delete(int id)async{
  dbref=data.instance;
  dbref?.delete(id);
  _mdata = (await dbref?.getAllNotes())!;
  notifyListeners();

}
}