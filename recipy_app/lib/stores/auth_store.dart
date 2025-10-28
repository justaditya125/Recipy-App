import 'package:recipy_app/models/user.dart';
import 'package:recipy_app/services/user_data_service.dart';
import 'package:mobx/mobx.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

part 'auth_store.g.dart';

class AuthStore = _AuthStore with _$AuthStore;

abstract class _AuthStore with Store {
  @observable
  User? currentUser;

  @observable
  bool isLoading = false;

  @observable
  String? errorMessage;

  final UserDataService _userDataService = UserDataService();
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();
  

  @action
  Future<bool> login(String email, String password) async {
    isLoading = true;
    errorMessage = null;
    
    try {
      // Simulate API call delay
      await Future.delayed(const Duration(milliseconds: 500));
      
      // Check if user exists in the JSON file or SharedPreferences
      final user = await _userDataService.findUserByEmail(email);
      
      if (user != null && user.password == password) {
        currentUser = user;
        await saveAuthState(); // Save auth state after successful login
        isLoading = false;
        return true;
      }
      
      errorMessage = 'Invalid email or password';
      isLoading = false;
      return false;
    } catch (e) {
      errorMessage = 'Login failed: ${e.toString()}';
      isLoading = false;
      return false;
    }
  }

  @action
  Future<bool> signup(String name, String email, String password) async {
    isLoading = true;
    errorMessage = null;
    
    try {
      // Simulate API call delay
      await Future.delayed(const Duration(milliseconds: 500));
      
      // Check if email already exists
      final userExists = await _userDataService.userExists(email);
      
      if (userExists) {
        errorMessage = 'Email already exists';
        isLoading = false;
        return false;
      }
      
      // Create new user
      final newUser = User(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: name,
        email: email,
        password: password,
      );
      
      // Add user to JSON file or SharedPreferences
      await _userDataService.addUser(newUser);
      
      currentUser = newUser;
      await saveAuthState(); // Save auth state after successful signup
      isLoading = false;
      return true;
    } catch (e) {
      errorMessage = 'Signup failed: ${e.toString()}';
      isLoading = false;
      return false;
    }
  }

  @action
  Future<void> logout() async {
    currentUser = null;
    errorMessage = null;
    
    // Clear auth state
    await clearAuthState();
  }

  @action
  Future<bool> checkAuthStatus() async {
    try {
      final isLoggedInStr = await _secureStorage.read(key: 'isLoggedIn');
      final isLoggedIn = isLoggedInStr == 'true';
      
      if (isLoggedIn) {
        // Try to restore user data
        final userId = await _secureStorage.read(key: 'currentUserId');
        if (userId != null) {
          // Read users from JSON file or SharedPreferences
          final users = await _userDataService.readUsers();
          try {
            final user = users.firstWhere((u) => u.id == userId);
            currentUser = user;
            return true;
          } catch (e) {
            // User not found
            return false;
          }
        }
      }
      
      return false;
    } catch (e) {
      return false;
    }
  }

  @action
  Future<void> saveAuthState() async {
    if (currentUser != null) {
      await _secureStorage.write(key: 'isLoggedIn', value: 'true');
      await _secureStorage.write(key: 'currentUserId', value: currentUser!.id);
    }
  }

  @action
  Future<void> clearAuthState() async {
    await _secureStorage.write(key: 'isLoggedIn', value: 'false');
    await _secureStorage.delete(key: 'currentUserId');
  }
  
  /// Get the storage method being used (for debugging)
  String getStorageMethod() {
    return _userDataService.getStorageMethod();
  }
}