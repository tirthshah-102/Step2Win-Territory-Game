import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();

  Future<void> initialize() async {
    // Initialize local notifications
    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const DarwinInitializationSettings iosSettings =
        DarwinInitializationSettings();

    const InitializationSettings settings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _localNotifications.initialize(settings);
  }

  Future<void> showLocalNotification({
    required String title,
    required String body,
  }) async {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
          'territory_channel',
          'Territory Alerts',
          channelDescription: 'Notifications for territory capture attempts',
          importance: Importance.high,
          priority: Priority.high,
        );

    const DarwinNotificationDetails iosDetails = DarwinNotificationDetails();

    const NotificationDetails details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _localNotifications.show(
      DateTime.now().millisecond,
      title,
      body,
      details,
    );
  }

  Future<void> sendTerritoryLostNotification({
    required String previousOwnerId,
    required String capturedBy,
    required String territoryId,
  }) async {
    // In production, you'd send this through Firebase Cloud Messaging
    // For demo, show local notification
    await showLocalNotification(
      title: '🚨 Territory Captured!',
      body:
          '$capturedBy has captured your territory! Defend or reclaim it now!',
    );
  }

  Future<void> sendTerritoryUnderAttackNotification({
    required String territoryId,
    required String attackerName,
  }) async {
    await showLocalNotification(
      title: '⚠️ Territory Under Attack!',
      body: '$attackerName is attempting to capture your territory!',
    );
  }

  Future<void> sendPointsEarnedNotification({
    required int points,
    required double distance,
  }) async {
    await showLocalNotification(
      title: '🎉 Points Earned!',
      body:
          'You walked ${distance.toStringAsFixed(2)} km and earned $points points!',
    );
  }

  Future<String?> getDeviceToken() async {
    // TODO: Implement push notification token retrieval
    return null;
  }
}
