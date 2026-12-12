import 'package:sqflite/sqflite.dart';
import '../models/MemberModel.dart';
import '../models/CountryModel.dart';
import '../models/StateModel.dart';
import '../models/CityModel.dart';
import '../models/UserModel.dart';

class DatabaseHelper {
  static UserModel? currentUser;

  Future<Database> getDatabase() async {
    return await openDatabase(
      '${await getDatabasesPath()}/MatrimonyApp.db',
      version: 4,
      onConfigure: (db) async {
        await db.execute('PRAGMA foreign_keys = ON');
      },
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE users(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            email TEXT,
            phone TEXT,
            password TEXT,
            gender TEXT,
            dob TEXT,
            country TEXT,
            state TEXT,
            city TEXT,
            hobbies TEXT
          )
        ''');

        await db.execute('''
          CREATE TABLE members(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            email TEXT,
            phone TEXT,
            dob TEXT,
            country TEXT,
            state TEXT,
            city TEXT,
            gender TEXT,
            hobbies TEXT,
            isFavorite INTEGER
          )
        ''');

        await db.execute('CREATE TABLE countries(id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT)');

        await db.execute('''
          CREATE TABLE states(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            country_id INTEGER,
            name TEXT,
            FOREIGN KEY (country_id) REFERENCES countries(id)
          )
        ''');

        await db.execute('''
          CREATE TABLE cities(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            state_id INTEGER,
            name TEXT,
            FOREIGN KEY (state_id) REFERENCES states(id)
          )
        ''');

        await insertData(db);
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        await db.execute('''
          CREATE TABLE IF NOT EXISTS users(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            email TEXT,
            phone TEXT,
            password TEXT,
            gender TEXT,
            dob TEXT,
            country TEXT,
            state TEXT,
            city TEXT,
            hobbies TEXT
          )
        ''');

        await db.execute('CREATE TABLE IF NOT EXISTS countries(id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT)');

        await db.execute('''
          CREATE TABLE IF NOT EXISTS states(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            country_id INTEGER,
            name TEXT,
            FOREIGN KEY (country_id) REFERENCES countries(id)
          )
        ''');

        await db.execute('''
          CREATE TABLE IF NOT EXISTS cities(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            state_id INTEGER,
            name TEXT,
            FOREIGN KEY (state_id) REFERENCES states(id)
          )
        ''');

        await db.delete('cities');
        await db.delete('states');
        await db.delete('countries');

        await insertData(db);
      },
    );
  }

  Future<void> insertData(Database db) async {
    final existingUser = await db.query('users', where: 'name = ?', whereArgs: ['jainish']);
    if (existingUser.isEmpty) {
      await db.insert('users', {
        'name': 'jainish',
        'email': 'jainish@gmail.com',
        'phone': '9876543210',
        'password': 'jainish123',
        'gender': 'Male',
        'dob': '15/08/1998',
        'country': 'India',
        'state': 'Gujarat',
        'city': 'Rajkot',
        'hobbies': 'Cricket, Reading',
      });
    }

    await db.insert('countries', {'id': 1, 'name': 'India'});
    await db.insert('countries', {'id': 2, 'name': 'USA'});
    await db.insert('countries', {'id': 3, 'name': 'Canada'});
    await db.insert('countries', {'id': 4, 'name': 'Australia'});
    await db.insert('countries', {'id': 5, 'name': 'United Kingdom'});

    await db.insert('states', {'id': 1, 'country_id': 1, 'name': 'Gujarat'});
    await db.insert('states', {'id': 2, 'country_id': 1, 'name': 'Maharashtra'});
    await db.insert('states', {'id': 3, 'country_id': 1, 'name': 'Rajasthan'});
    await db.insert('states', {'id': 4, 'country_id': 1, 'name': 'Punjab'});
    await db.insert('states', {'id': 5, 'country_id': 1, 'name': 'Karnataka'});

    await db.insert('states', {'id': 6, 'country_id': 2, 'name': 'California'});
    await db.insert('states', {'id': 7, 'country_id': 2, 'name': 'Texas'});
    await db.insert('states', {'id': 8, 'country_id': 2, 'name': 'New York'});
    await db.insert('states', {'id': 9, 'country_id': 2, 'name': 'Florida'});

    await db.insert('states', {'id': 10, 'country_id': 3, 'name': 'Ontario'});
    await db.insert('states', {'id': 11, 'country_id': 3, 'name': 'Quebec'});
    await db.insert('states', {'id': 12, 'country_id': 3, 'name': 'British Columbia'});

    await db.insert('states', {'id': 13, 'country_id': 4, 'name': 'New South Wales'});
    await db.insert('states', {'id': 14, 'country_id': 4, 'name': 'Victoria'});
    await db.insert('states', {'id': 15, 'country_id': 4, 'name': 'Queensland'});

    await db.insert('states', {'id': 16, 'country_id': 5, 'name': 'England'});
    await db.insert('states', {'id': 17, 'country_id': 5, 'name': 'Scotland'});
    await db.insert('states', {'id': 18, 'country_id': 5, 'name': 'Wales'});

    await db.insert('cities', {'id': 1, 'state_id': 1, 'name': 'Ahmedabad'});
    await db.insert('cities', {'id': 2, 'state_id': 1, 'name': 'Surat'});
    await db.insert('cities', {'id': 3, 'state_id': 1, 'name': 'Vadodara'});
    await db.insert('cities', {'id': 4, 'state_id': 1, 'name': 'Rajkot'});

    await db.insert('cities', {'id': 5, 'state_id': 2, 'name': 'Mumbai'});
    await db.insert('cities', {'id': 6, 'state_id': 2, 'name': 'Pune'});
    await db.insert('cities', {'id': 7, 'state_id': 2, 'name': 'Nagpur'});

    await db.insert('cities', {'id': 8, 'state_id': 3, 'name': 'Jaipur'});
    await db.insert('cities', {'id': 9, 'state_id': 3, 'name': 'Udaipur'});
    await db.insert('cities', {'id': 10, 'state_id': 3, 'name': 'Jodhpur'});

    await db.insert('cities', {'id': 11, 'state_id': 4, 'name': 'Amritsar'});
    await db.insert('cities', {'id': 12, 'state_id': 4, 'name': 'Ludhiana'});

    await db.insert('cities', {'id': 13, 'state_id': 5, 'name': 'Bengaluru'});
    await db.insert('cities', {'id': 14, 'state_id': 5, 'name': 'Mysuru'});

    await db.insert('cities', {'id': 15, 'state_id': 6, 'name': 'Los Angeles'});
    await db.insert('cities', {'id': 16, 'state_id': 6, 'name': 'San Francisco'});
    await db.insert('cities', {'id': 17, 'state_id': 6, 'name': 'San Diego'});

    await db.insert('cities', {'id': 18, 'state_id': 7, 'name': 'Houston'});
    await db.insert('cities', {'id': 19, 'state_id': 7, 'name': 'Austin'});
    await db.insert('cities', {'id': 20, 'state_id': 7, 'name': 'Dallas'});

    await db.insert('cities', {'id': 21, 'state_id': 8, 'name': 'New York City'});
    await db.insert('cities', {'id': 22, 'state_id': 8, 'name': 'Buffalo'});

    await db.insert('cities', {'id': 23, 'state_id': 9, 'name': 'Miami'});
    await db.insert('cities', {'id': 24, 'state_id': 9, 'name': 'Orlando'});

    await db.insert('cities', {'id': 25, 'state_id': 10, 'name': 'Toronto'});
    await db.insert('cities', {'id': 26, 'state_id': 10, 'name': 'Ottawa'});

    await db.insert('cities', {'id': 27, 'state_id': 11, 'name': 'Montreal'});
    await db.insert('cities', {'id': 28, 'state_id': 11, 'name': 'Quebec City'});

    await db.insert('cities', {'id': 29, 'state_id': 12, 'name': 'Vancouver'});
    await db.insert('cities', {'id': 30, 'state_id': 12, 'name': 'Victoria'});

    await db.insert('cities', {'id': 31, 'state_id': 13, 'name': 'Sydney'});
    await db.insert('cities', {'id': 32, 'state_id': 13, 'name': 'Newcastle'});

    await db.insert('cities', {'id': 33, 'state_id': 14, 'name': 'Melbourne'});
    await db.insert('cities', {'id': 34, 'state_id': 14, 'name': 'Geelong'});

    await db.insert('cities', {'id': 35, 'state_id': 15, 'name': 'Brisbane'});
    await db.insert('cities', {'id': 36, 'state_id': 15, 'name': 'Gold Coast'});

    await db.insert('cities', {'id': 37, 'state_id': 16, 'name': 'London'});
    await db.insert('cities', {'id': 38, 'state_id': 16, 'name': 'Manchester'});
    await db.insert('cities', {'id': 39, 'state_id': 16, 'name': 'Birmingham'});

    await db.insert('cities', {'id': 40, 'state_id': 17, 'name': 'Edinburgh'});
    await db.insert('cities', {'id': 41, 'state_id': 17, 'name': 'Glasgow'});

    await db.insert('cities', {'id': 42, 'state_id': 18, 'name': 'Cardiff'});
    await db.insert('cities', {'id': 43, 'state_id': 18, 'name': 'Swansea'});
  }

  Future<List<Country>> getCountries() async {
    final db = await getDatabase();
    final data = await db.query('countries');
    return data.map((e) => Country.fromMap(e)).toList();
  }

  Future<List<StateModel>> getStatesByCountry(int countryId) async {
    final db = await getDatabase();
    final data = await db.query('states', where: 'country_id = ?', whereArgs: [countryId]);
    return data.map((e) => StateModel.fromMap(e)).toList();
  }

  Future<List<City>> getCitiesByState(int stateId) async {
    final db = await getDatabase();
    final data = await db.query('cities', where: 'state_id = ?', whereArgs: [stateId]);
    return data.map((e) => City.fromMap(e)).toList();
  }

  Future<int> insertMember(Member member) async {
    final db = await getDatabase();
    return await db.insert('members', member.toMap());
  }

  Future<List<Member>> getMembers() async {
    final db = await getDatabase();
    final data = await db.query('members', orderBy: 'id DESC');
    return data.map((map) => Member.fromMap(map)).toList();
  }

  Future<int> updateMember(Member member) async {
    final db = await getDatabase();
    return await db.update(
      'members',
      member.toMap(),
      where: 'id = ?',
      whereArgs: [member.id],
    );
  }

  Future<int> deleteMember(int id) async {
    final db = await getDatabase();
    return await db.delete('members', where: 'id = ?', whereArgs: [id]);
  }

  Future<int> toggleFavorite(int id, int currentStatus) async {
    final db = await getDatabase();
    int newStatus = (currentStatus == 1) ? 0 : 1;
    return await db.update(
      'members',
      {'isFavorite': newStatus},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<int> insertUser(UserModel user) async {
    final db = await getDatabase();
    return await db.insert('users', user.toMap());
  }

  Future<UserModel?> loginUser(String identifier, String password) async {
    final db = await getDatabase();
    final result = await db.query(
      'users',
      where: '(name = ? OR email = ? OR phone = ?) AND password = ?',
      whereArgs: [identifier, identifier, identifier, password],
    );
    if (result.isNotEmpty) {
      return UserModel.fromMap(result.first);
    }
    return null;
  }

  Future<bool> checkUserExists(String email, String phone) async {
    final db = await getDatabase();
    final result = await db.query(
      'users',
      where: 'email = ? OR phone = ?',
      whereArgs: [email, phone],
    );
    return result.isNotEmpty;
  }
}
