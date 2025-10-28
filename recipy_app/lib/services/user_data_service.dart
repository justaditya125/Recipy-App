import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:recipy_app/models/user.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserDataService {
  static const String _fileName = 'users.json';
  static bool _useSharedPreferences = true; // Default to SharedPreferences
  static bool _initialized = false;

  /// Initialize the service and determine which storage method to use
  Future<void> _initialize() async {
    if (_initialized) return;
    
    try {
      // Try to get the application documents directory
      final directory = await getApplicationDocumentsDirectory();
      final testFile = File('${directory.path}/test.txt');
      
      // Try to write and read a test file to verify permissions
      await testFile.writeAsString('test');
      await testFile.readAsString();
      await testFile.delete();
      
      // If successful, we can use file system
      _useSharedPreferences = false;
    } catch (e) {
      // If there's an error, fall back to SharedPreferences
      _useSharedPreferences = true;
    }
    
    _initialized = true;
  }

  /// Get the file path for the users JSON file
  Future<String> _getUsersFilePath() async {
    await _initialize();
    if (_useSharedPreferences) {
      throw Exception('Using SharedPreferences instead of file system');
    }
    
    try {
      final directory = await getApplicationDocumentsDirectory();
      return '${directory.path}/$_fileName';
    } catch (e) {
      // Switch to SharedPreferences if path_provider fails
      _useSharedPreferences = true;
      throw Exception('Failed to get application documents directory: $e');
    }
  }

  /// Read users from the JSON file or SharedPreferences as fallback
  Future<List<User>> readUsers() async {
    await _initialize();
    
    if (_useSharedPreferences) {
      // Use SharedPreferences as fallback
      try {
        final prefs = await SharedPreferences.getInstance();
        final usersString = prefs.getString('users') ?? '[]';
        if (usersString.isEmpty) return [];
        final List<dynamic> usersJson = jsonDecode(usersString);
        return usersJson.map((json) => User.fromJson(json as Map<String, dynamic>)).toList();
      } catch (e) {
        return [];
      }
    } else {
      // Try to use file system
      try {
        final file = File(await _getUsersFilePath());
        
        // If file doesn't exist, return empty list
        if (!await file.exists()) {
          return [];
        }

        final contents = await file.readAsString();
        
        // If file is empty, return empty list
        if (contents.isEmpty) {
          return [];
        }

        final List<dynamic> usersJson = jsonDecode(contents);
        return usersJson.map((json) => User.fromJson(json as Map<String, dynamic>)).toList();
      } catch (e) {
        // If there's an error reading/parsing the file, try SharedPreferences fallback
        _useSharedPreferences = true;
        return await readUsers(); // Recursive call to use SharedPreferences
      }
    }
  }

  /// Write users to the JSON file or SharedPreferences as fallback
  Future<void> writeUsers(List<User> users) async {
    await _initialize();
    
    if (_useSharedPreferences) {
      // Use SharedPreferences as fallback
      try {
        final prefs = await SharedPreferences.getInstance();
        final usersJson = users.map((user) => user.toJson()).toList();
        final jsonString = jsonEncode(usersJson);
        await prefs.setString('users', jsonString);
      } catch (e) {
        throw Exception('Failed to write users to SharedPreferences: $e');
      }
    } else {
      // Try to use file system
      try {
        final file = File(await _getUsersFilePath());
        final usersJson = users.map((user) => user.toJson()).toList();
        final jsonString = jsonEncode(usersJson);
        await file.writeAsString(jsonString);
      } catch (e) {
        // If there's an error writing to the file, try SharedPreferences fallback
        _useSharedPreferences = true;
        await writeUsers(users); // Recursive call to use SharedPreferences
      }
    }
  }

  /// Add a new user to the JSON file or SharedPreferences as fallback
  Future<void> addUser(User user) async {
    try {
      final users = await readUsers();
      users.add(user);
      await writeUsers(users);
    } catch (e) {
      throw Exception('Failed to add user: $e');
    }
  }

  /// Find a user by email
  Future<User?> findUserByEmail(String email) async {
    try {
      final users = await readUsers();
      for (var user in users) {
        if (user.email == email) {
          return user;
        }
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  /// Check if a user with the given email already exists
  Future<bool> userExists(String email) async {
    try {
      final user = await findUserByEmail(email);
      return user != null;
    } catch (e) {
      return false;
    }
  }
  
  /// Get the storage method being used (for debugging)
  String getStorageMethod() {
    return _useSharedPreferences ? 'SharedPreferences' : 'File System';
  }
}