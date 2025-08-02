import 'dart:io';

import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
class data{
  data._init();
  static final data instance = data._init();
  static Database? _database;
 Future<Database> getdatabase() async{
   if(_database!=null)return _database!;
   _database= await _initDb('notes.db');
   return _database!;
 }
 Future<Database> _initDb(String filePath ) async{
 Directory dbpath=await getApplicationDocumentsDirectory();
   String path = join(dbpath.path, filePath);
   return await openDatabase(path,version: 1,onCreate: _createDB);
 }
 Future <void>_createDB(Database db,int version) async{
  await db.execute('''
    CREATE TABLE notes (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      title TEXT NOT NULL,
      desc TEXT NOT NULL
    )
  ''');
}
Future<bool> addNote({ required String title, required String desc})async {
  var db = await getdatabase();
  int result = await db.insert("notes", {
    "title": title,
    "desc": desc,
  });
  return result != 0;
}
  Future<List<Map<String, dynamic>>> getAllNotes() async{
   var db = await getdatabase();
  var result = await db.query("notes");
return result;

 }
Future<void> delete(int id)async{
   var db = await getdatabase();
    db.delete("notes",where: "id=?",whereArgs: [id]);
}
Future<bool> update(int id,String title,String desc)async{
   var db= await getdatabase();
  int result=await db.update("notes", {"title":title,"desc":desc},where: "id=?",whereArgs: [id]);
return result>0;
}


}