import 'package:hive_flutter/hive_flutter.dart';
import 'models.dart';

/// Service for persisting user data using Hive
class UserDatabaseService {
  static const String dbBoxName = 'users_db';
  static const String currentUserKey = 'current_user';

  /// Initialize Hive database
  static Future<void> initializeDatabase() async {
    await Hive.initFlutter();
    await Hive.openBox(dbBoxName);
  }

  /// Save user to database
  static Future<void> saveUser(User user) async {
    try {
      final box = Hive.box(dbBoxName);
      final userData = {
        'fullName': user.fullName,
        'mobileNumber': user.mobileNumber,
        'emailId': user.emailId,
        'password': user.password,
        'enabledApps': user.enabledApps.map((app) {
          return {
            'appId': app.appId,
            'appName': app.appName,
            'packageName': app.packageName,
            'icon': app.icon,
            'isEnabled': app.isEnabled,
          };
        }).toList(),
        'createdAt': user.createdAt.toIso8601String(),
        'lastModified': DateTime.now().toIso8601String(),
      };
      await box.put(currentUserKey, userData);
    } catch (e) {
      print('Error saving user: $e');
      rethrow;
    }
  }

  /// Get logged-in user from database
  static Future<User?> getCurrentUser() async {
    try {
      final box = Hive.box(dbBoxName);
      final userData = box.get(currentUserKey);

      if (userData == null) return null;

      final enabledAppsData = List<Map<String, dynamic>>.from(
        userData['enabledApps'] as List,
      );

      final enabledApps = enabledAppsData.map((app) {
        return InstalledApp(
          appId: app['appId'],
          appName: app['appName'],
          packageName: app['packageName'],
          icon: app['icon'],
        )..isEnabled = app['isEnabled'] ?? false;
      }).toList();

      return User(
        fullName: userData['fullName'] ?? '',
        mobileNumber: userData['mobileNumber'] ?? '',
        emailId: userData['emailId'] ?? '',
        password: userData['password'] ?? '',
        enabledApps: enabledApps,
        createdAt: DateTime.parse(
          userData['createdAt'] ?? DateTime.now().toIso8601String(),
        ),
      );
    } catch (e) {
      print('Error retrieving user: $e');
      return null;
    }
  }

  /// Check if user exists
  static Future<bool> userExists() async {
    try {
      final box = Hive.box(dbBoxName);
      return box.containsKey(currentUserKey);
    } catch (e) {
      return false;
    }
  }

  /// Delete user (logout)
  static Future<void> deleteUser() async {
    try {
      final box = Hive.box(dbBoxName);
      await box.delete(currentUserKey);
    } catch (e) {
      print('Error deleting user: $e');
      rethrow;
    }
  }

  /// Update enabled apps for current user
  static Future<void> updateEnabledApps(List<InstalledApp> apps) async {
    try {
      final user = await getCurrentUser();
      if (user != null) {
        final updatedUser = User(
          fullName: user.fullName,
          mobileNumber: user.mobileNumber,
          emailId: user.emailId,
          password: user.password,
          enabledApps: apps,
          createdAt: user.createdAt,
        );
        await saveUser(updatedUser);
      }
    } catch (e) {
      print('Error updating enabled apps: $e');
      rethrow;
    }
  }

  /// Clear all data (for testing)
  static Future<void> clearDatabase() async {
    try {
      final box = Hive.box(dbBoxName);
      await box.clear();
    } catch (e) {
      print('Error clearing database: $e');
      rethrow;
    }
  }
}
