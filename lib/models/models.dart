import 'package:flutter/material.dart';

// Category enum
enum NotificationCategory {
  social,
  finance,
  otp,
  spam,
  promotions,
  updates,
  important,
}

// Priority enum
enum Priority { high, normal, ignore }

// Category color mapping
class CategoryConfig {
  final NotificationCategory category;
  final String label;
  final IconData icon;
  final Color color;

  const CategoryConfig({
    required this.category,
    required this.label,
    required this.icon,
    required this.color,
  });

  static CategoryConfig fromCategory(NotificationCategory category) {
    switch (category) {
      case NotificationCategory.social:
        return const CategoryConfig(
          category: NotificationCategory.social,
          label: 'Social',
          icon: Icons.people,
          color: Color(0xFF2196F3),
        );
      case NotificationCategory.finance:
        return const CategoryConfig(
          category: NotificationCategory.finance,
          label: 'Finance',
          icon: Icons.attach_money,
          color: Color(0xFF4CAF50),
        );
      case NotificationCategory.otp:
        return const CategoryConfig(
          category: NotificationCategory.otp,
          label: 'OTP',
          icon: Icons.lock,
          color: Color(0xFF9C27B0),
        );
      case NotificationCategory.spam:
        return const CategoryConfig(
          category: NotificationCategory.spam,
          label: 'Spam',
          icon: Icons.warning,
          color: Color(0xFFF44336),
        );
      case NotificationCategory.promotions:
        return const CategoryConfig(
          category: NotificationCategory.promotions,
          label: 'Promotions',
          icon: Icons.local_offer,
          color: Color(0xFFFF9800),
        );
      case NotificationCategory.updates:
        return const CategoryConfig(
          category: NotificationCategory.updates,
          label: 'Updates',
          icon: Icons.system_update,
          color: Color(0xFF00BCD4),
        );
      case NotificationCategory.important:
        return const CategoryConfig(
          category: NotificationCategory.important,
          label: 'Important',
          icon: Icons.star,
          color: Color(0xFFFFEB3B),
        );
    }
  }
}

// Notification model
class AppNotification {
  final String id;
  final String appName;
  final String appIcon; // Can be emoji or asset path
  final String title;
  final String message;
  final NotificationCategory category;
  final Priority priority;
  final DateTime timestamp;

  AppNotification({
    required this.id,
    required this.appName,
    required this.appIcon,
    required this.title,
    required this.message,
    required this.category,
    required this.priority,
    required this.timestamp,
  });
}

// Analysis result model
class AnalysisResult {
  final int totalNotifications;
  final int importantCount;
  final int ignoredCount;
  final int normalCount;
  final DateTime analysisDate;
  final Map<NotificationCategory, int> categoryBreakdown;

  AnalysisResult({
    required this.totalNotifications,
    required this.importantCount,
    required this.ignoredCount,
    required this.normalCount,
    required this.analysisDate,
    required this.categoryBreakdown,
  });

  int get wastedNotifications => ignoredCount;
  double get importancePercentage =>
      (importantCount / totalNotifications * 100).clamp(0, 100);
}

// Mock data provider
class MockDataProvider {
  static List<AppNotification> getMockNotifications() {
    return [
      AppNotification(
        id: '1',
        appName: 'Instagram',
        appIcon: '📷',
        title: 'John liked your post',
        message: 'John and 3 others liked your photo',
        category: NotificationCategory.social,
        priority: Priority.ignore,
        timestamp: DateTime.now().subtract(const Duration(hours: 2)),
      ),
      AppNotification(
        id: '2',
        appName: 'Bank',
        appIcon: '🏦',
        title: 'Debit Alert',
        message: 'Amount ₹5000 debited from your account',
        category: NotificationCategory.finance,
        priority: Priority.high,
        timestamp: DateTime.now().subtract(const Duration(minutes: 45)),
      ),
      AppNotification(
        id: '3',
        appName: 'OTP Service',
        appIcon: '🔐',
        title: 'Your OTP is 123456',
        message: 'Use this code to verify your identity. Valid for 10 min.',
        category: NotificationCategory.otp,
        priority: Priority.high,
        timestamp: DateTime.now().subtract(const Duration(minutes: 30)),
      ),
      AppNotification(
        id: '4',
        appName: 'Amazon',
        appIcon: '🛍️',
        title: '50% OFF on Electronics',
        message: 'Limited time offer - Shop now and save big',
        category: NotificationCategory.promotions,
        priority: Priority.ignore,
        timestamp: DateTime.now().subtract(const Duration(hours: 1)),
      ),
      AppNotification(
        id: '5',
        appName: 'Twitter',
        appIcon: '🐦',
        title: 'Someone followed you',
        message: 'TechNews2025 followed you',
        category: NotificationCategory.social,
        priority: Priority.ignore,
        timestamp: DateTime.now().subtract(const Duration(minutes: 15)),
      ),
      AppNotification(
        id: '6',
        appName: 'Spam Alert',
        appIcon: '⚠️',
        title: 'Congratulations! You won a prize',
        message: 'Click here to claim your ₹1,00,000 prize NOW!',
        category: NotificationCategory.spam,
        priority: Priority.ignore,
        timestamp: DateTime.now().subtract(const Duration(hours: 3)),
      ),
      AppNotification(
        id: '7',
        appName: 'Gmail',
        appIcon: '📧',
        title: 'New message from Manager',
        message: 'Project deadline has been shifted to next Friday',
        category: NotificationCategory.important,
        priority: Priority.high,
        timestamp: DateTime.now().subtract(const Duration(minutes: 10)),
      ),
      AppNotification(
        id: '8',
        appName: 'Google Play',
        appIcon: '🎮',
        title: 'App update available',
        message: 'Chrome has a new update available',
        category: NotificationCategory.updates,
        priority: Priority.normal,
        timestamp: DateTime.now().subtract(const Duration(hours: 6)),
      ),
      AppNotification(
        id: '9',
        appName: 'Facebook',
        appIcon: '👍',
        title: 'You have 5 new friend requests',
        message: 'View your friend requests',
        category: NotificationCategory.social,
        priority: Priority.ignore,
        timestamp: DateTime.now().subtract(const Duration(hours: 4)),
      ),
      AppNotification(
        id: '10',
        appName: 'Paypal',
        appIcon: '💳',
        title: 'Payment received',
        message: 'You received ₹2500 from Ramesh',
        category: NotificationCategory.finance,
        priority: Priority.high,
        timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
      ),
    ];
  }

  static AnalysisResult generateAnalysis(List<AppNotification> notifications) {
    int importantCount = 0;
    int ignoredCount = 0;
    int normalCount = 0;

    Map<NotificationCategory, int> breakdown = {};

    for (var notification in notifications) {
      // Count by priority
      switch (notification.priority) {
        case Priority.high:
          importantCount++;
          break;
        case Priority.normal:
          normalCount++;
          break;
        case Priority.ignore:
          ignoredCount++;
          break;
      }

      // Count by category
      breakdown[notification.category] =
          (breakdown[notification.category] ?? 0) + 1;
    }

    return AnalysisResult(
      totalNotifications: notifications.length,
      importantCount: importantCount,
      ignoredCount: ignoredCount,
      normalCount: normalCount,
      analysisDate: DateTime.now(),
      categoryBreakdown: breakdown,
    );
  }
}

// User model
class User {
  final String fullName;
  final String mobileNumber;
  final String emailId;
  final String password;
  final List<InstalledApp> enabledApps;
  final DateTime createdAt;

  User({
    required this.fullName,
    required this.mobileNumber,
    required this.emailId,
    required this.password,
    required this.enabledApps,
    required this.createdAt,
  });
}

// Installed app model
class InstalledApp {
  final String appId;
  final String appName;
  final String packageName;
  final String icon;
  bool isEnabled;

  InstalledApp({
    required this.appId,
    required this.appName,
    required this.packageName,
    required this.icon,
    this.isEnabled = false,
  });
}

// Spam detection result
class SpamDetectionResult {
  final AppNotification notification;
  final double spamProbability;
  final bool isSpam;
  final String reason;

  SpamDetectionResult({
    required this.notification,
    required this.spamProbability,
    required this.isSpam,
    required this.reason,
  });
}

// Mock spam detector
class SpamDetector {
  static SpamDetectionResult analyzeNotification(AppNotification notification) {
    const spamKeywords = [
      'congratulations',
      'winner',
      'claim',
      'prize',
      'urgent',
      'limited',
      'free',
      'download',
      'click',
    ];

    final messageLC = notification.message.toLowerCase();
    final titleLC = notification.title.toLowerCase();
    final combined = '$messageLC $titleLC';

    int spamScore = 0;
    for (var keyword in spamKeywords) {
      if (combined.contains(keyword)) spamScore += 20;
    }

    if (notification.category == NotificationCategory.promotions) {
      spamScore += 30;
    } else if (notification.category == NotificationCategory.spam) {
      spamScore += 50;
    }

    double probability = (spamScore / 100).clamp(0.0, 1.0);
    bool isSpam = probability > 0.6;

    return SpamDetectionResult(
      notification: notification,
      spamProbability: probability,
      isSpam: isSpam,
      reason: _generateReason(notification.category, spamScore),
    );
  }

  static String _generateReason(NotificationCategory category, int score) {
    if (category == NotificationCategory.spam) {
      return 'Marked as spam category';
    } else if (score >= 60) {
      return 'Contains suspicious content patterns';
    } else if (category == NotificationCategory.promotions) {
      return 'Promotional content';
    } else if (score >= 40) {
      return 'Low priority notification';
    } else {
      return 'Appears legitimate';
    }
  }
}

// Mock app provider
class MockAppProvider {
  static List<InstalledApp> getInstalledApps() {
    return [
      InstalledApp(
        appId: 'com.instagram',
        appName: 'Instagram',
        packageName: 'com.instagram.android',
        icon: '📷',
      ),
      InstalledApp(
        appId: 'com.facebook',
        appName: 'Facebook',
        packageName: 'com.facebook.katana',
        icon: '👍',
      ),
      InstalledApp(
        appId: 'com.twitter',
        appName: 'Twitter',
        packageName: 'com.twitter.android',
        icon: '🐦',
      ),
      InstalledApp(
        appId: 'com.google.android.gm',
        appName: 'Gmail',
        packageName: 'com.google.android.gm',
        icon: '📧',
      ),
      InstalledApp(
        appId: 'com.google.android.apps.maps',
        appName: 'Google Maps',
        packageName: 'com.google.android.apps.maps',
        icon: '🗺️',
      ),
      InstalledApp(
        appId: 'com.whatsapp',
        appName: 'WhatsApp',
        packageName: 'com.whatsapp',
        icon: '💬',
      ),
      InstalledApp(
        appId: 'com.spotify',
        appName: 'Spotify',
        packageName: 'com.spotify.music',
        icon: '🎵',
      ),
      InstalledApp(
        appId: 'com.youtube',
        appName: 'YouTube',
        packageName: 'com.google.android.youtube',
        icon: '📹',
      ),
    ];
  }
}
