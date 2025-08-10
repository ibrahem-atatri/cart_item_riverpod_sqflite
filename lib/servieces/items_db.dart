import 'package:cart_item_riverpod_sqflite/model/item_model.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class ItemsDB {
  static Database? _database;

  static Future<Database> get database async {
    if (_database != null) return _database!;
    return await initDB();
  }

  static Future<Database> initDB() async {
    // final dbPath = ;
    // final path = ;

    return await openDatabase(
      join(await getDatabasesPath(), 'app_database.db'),
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE items (
            id INTEGER PRIMARY KEY,
            title TEXT,
            r INTEGER,
            g INTEGER,
            b INTEGER,
            favorite int
          )
        ''');

        await db.execute('''
          INSERT INTO items (id, title, r, g, b, favorite) VALUES (0, 'Card 0', 100, 150, 200, 0);
        ''');
        await db.execute('''
          INSERT INTO items (id, title, r, g, b, favorite) VALUES (1, 'Card 1', 123, 50, 60, 0);
        ''');
        await db.execute('''
          INSERT INTO items (id, title, r, g, b, favorite) VALUES (2, 'Card 2', 200, 100, 150, 0);
        ''');
        await db.execute('''
          INSERT INTO items (id, title, r, g, b, favorite) VALUES (3, 'Card 3', 75, 135, 255, 0);
        ''');
        await db.execute('''
          INSERT INTO items (id, title, r, g, b, favorite) VALUES (4, 'Card 4', 30, 200, 180, 0);
        ''');
        await db.execute('''
          INSERT INTO items (id, title, r, g, b, favorite) VALUES (5, 'Card 5', 180, 75, 100, 0);
        ''');
        await db.execute('''
          INSERT INTO items (id, title, r, g, b, favorite) VALUES (6, 'Card 6', 220, 100, 40, 0);
        ''');
        await db.execute('''
          INSERT INTO items (id, title, r, g, b, favorite) VALUES (7, 'Card 7', 90, 180, 200, 0);
        ''');
        await db.execute('''
          INSERT INTO items (id, title, r, g, b, favorite) VALUES (8, 'Card 8', 110, 90, 170, 0);
        ''');
        await db.execute('''
          INSERT INTO items (id, title, r, g, b, favorite) VALUES (9, 'Card 9', 255, 160, 90, 0);
        ''');
        await db.execute('''
          INSERT INTO items (id, title, r, g, b, favorite) VALUES (10, 'Card 10', 135, 75, 220, 0);
        ''');
        await db.execute('''
          INSERT INTO items (id, title, r, g, b, favorite) VALUES (11, 'Card 11', 60, 100, 240, 0);
        ''');
        await db.execute('''
          INSERT INTO items (id, title, r, g, b, favorite) VALUES (12, 'Card 12', 200, 200, 80, 0);
        ''');
        await db.execute('''
          INSERT INTO items (id, title, r, g, b, favorite) VALUES (13, 'Card 13', 160, 90, 255, 0);
        ''');
        await db.execute('''
          INSERT INTO items (id, title, r, g, b, favorite) VALUES (14, 'Card 14', 120, 200, 140, 0);
        ''');
        await db.execute('''
          INSERT INTO items (id, title, r, g, b, favorite) VALUES (15, 'Card 15', 255, 100, 100, 0);
        ''');
        await db.execute('''
          INSERT INTO items (id, title, r, g, b, favorite) VALUES (16, 'Card 16', 140, 220, 100, 0);
        ''');
        await db.execute('''
          INSERT INTO items (id, title, r, g, b, favorite) VALUES (17, 'Card 17', 80, 190, 160, 0);
        ''');
        await db.execute('''
          INSERT INTO items (id, title, r, g, b, favorite) VALUES (18, 'Card 18', 110, 150, 255, 0);
        ''');
        await db.execute('''
          INSERT INTO items (id, title, r, g, b, favorite) VALUES (19, 'Card 19', 210, 100, 130, 0);
        ''');
        await db.execute('''
          INSERT INTO items (id, title, r, g, b, favorite) VALUES (20, 'Card 20', 180, 220, 50, 0);
        ''');
        await db.execute('''
          INSERT INTO items (id, title, r, g, b, favorite) VALUES (21, 'Card 21', 75, 255, 130, 0);
        ''');
        await db.execute('''
          INSERT INTO items (id, title, r, g, b, favorite) VALUES (22, 'Card 22', 130, 90, 230, 0);
        ''');
        await db.execute('''
          INSERT INTO items (id, title, r, g, b, favorite) VALUES (23, 'Card 23', 90, 140, 100, 0);
        ''');
        await db.execute('''
          INSERT INTO items (id, title, r, g, b, favorite) VALUES (24, 'Card 24', 255, 190, 120, 0);
        ''');
        await db.execute('''
          INSERT INTO items (id, title, r, g, b, favorite) VALUES (25, 'Card 25', 70, 200, 250, 0);
        ''');
        await db.execute('''
          INSERT INTO items (id, title, r, g, b, favorite) VALUES (26, 'Card 26', 200, 130, 70, 0);
        ''');
        await db.execute('''
          INSERT INTO items (id, title, r, g, b, favorite) VALUES (27, 'Card 27', 150, 150, 150, 0);
        ''');
        await db.execute('''
          INSERT INTO items (id, title, r, g, b, favorite) VALUES (28, 'Card 28', 100, 255, 190, 0);
        ''');
        await db.execute('''
          INSERT INTO items (id, title, r, g, b, favorite) VALUES (29, 'Card 29', 170, 100, 220, 0);
        ''');
      },
    );
  }

  static Future<List<Item>> getItems() async {
    final db = await database;
    List<Map<String, dynamic>> itemMaps = await db.query('items');
    return [
      for (final {
            'id': id as int,
            'title': title as String,
            'r': r as int,
            'g': g as int,
            'b': b as int,
            'favorite': favorite as int,
          }
          in itemMaps)
        Item(id: id, title: title, r: r, g: g, b: b, favorite: favorite),
    ];
  }

  Future<void> updateItem(Item item) async {
    final db = await database;

    await db.update(
      'items',
      item.toMap(),
      where: 'id = ?',
      whereArgs: [item.id],
    );
  }
}
