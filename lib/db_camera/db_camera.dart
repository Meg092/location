import 'package:sqflite/sqflite.dart';
import 'package:get/get.dart';
import 'package:path/path.dart';
import 'package:watermark_camera/db_camera/picture_entity.dart';
import 'package:watermark_camera/db_camera/work_entity.dart';


class DBCamera extends GetxService {
  late Database dbBase;

  Future<DBCamera> init() async {
    await createCameraDB();
    return this;
  }

  createCameraDB() async {
    var dbPath = await getDatabasesPath();
    String path = join(dbPath, 'camera.db');

    dbBase = await openDatabase(path, version: 1,
        onCreate: (Database db, int version) async {
          await createWorkTable(db);
          await createPictureTable(db);
        });
  }

  createWorkTable(Database db) async {
    await db.execute(
        'CREATE TABLE IF NOT EXISTS work (id INTEGER PRIMARY KEY, createdTime TEXT, image BLOB, address TEXT, content TEXT)');
  }

  createPictureTable(Database db) async {
    await db.execute(
        'CREATE TABLE IF NOT EXISTS picture (id INTEGER PRIMARY KEY, createdTime TEXT, image BLOB)');
  }

  insertWork(WorkEntity entity) async {
    final id = await dbBase.insert('work', {
      'createdTime': entity.createdTime.toIso8601String(),
      'image': entity.image,
      'address': entity.address,
      'content': entity.content,
    });
    return id;
  }

  insertPicture(PictureEntity entity) async {
    final id = await dbBase.insert('picture', {
      'createdTime': entity.createdTime.toIso8601String(),
      'image': entity.image,
    });
    return id;
  }

  cleanWorkData() async {
    await dbBase.delete('work');
  }

  cleanAlbum() async {
    await dbBase.delete('picture');
  }

  Future<List<WorkEntity>> getWorkAllData() async {
    var result = await dbBase.query('work', orderBy: 'createdTime DESC');
    return result.map((e) => WorkEntity.fromJson(e)).toList();
  }

  Future<List<PictureEntity>> getPictureAllData() async {
    var result = await dbBase.query('picture', orderBy: 'createdTime DESC');
    return result.map((e) => PictureEntity.fromJson(e)).toList();
  }
}
