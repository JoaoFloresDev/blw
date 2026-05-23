import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz;
import 'package:shared_preferences/shared_preferences.dart';

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();

  static const String _notificationsEnabledKey = 'notifications_enabled';
  static const String _breakfastTimeKey = 'breakfast_time';
  static const String _lunchTimeKey = 'lunch_time';
  static const String _dinnerTimeKey = 'dinner_time';

  // Notification IDs
  static const int breakfastId = 1;
  static const int lunchId = 2;
  static const int dinnerId = 3;

  Future<void> initialize() async {
    tz.initializeTimeZones();

    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );

    const settings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _notifications.initialize(settings);
  }

  Future<bool> requestPermission() async {
    final result = await _notifications
        .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin>()
        ?.requestPermissions(
          alert: true,
          badge: true,
          sound: true,
        );
    return result ?? false;
  }

  Future<bool> areNotificationsEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_notificationsEnabledKey) ?? false;
  }

  Future<void> setNotificationsEnabled(bool enabled) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_notificationsEnabledKey, enabled);

    if (enabled) {
      await scheduleAllMealReminders();
    } else {
      await cancelAllNotifications();
    }
  }

  Future<void> scheduleAllMealReminders() async {
    final prefs = await SharedPreferences.getInstance();

    // Default times: breakfast 8:00, lunch 12:00, dinner 18:00
    final breakfastHour = prefs.getInt(_breakfastTimeKey) ?? 8;
    final lunchHour = prefs.getInt(_lunchTimeKey) ?? 12;
    final dinnerHour = prefs.getInt(_dinnerTimeKey) ?? 18;

    await scheduleDailyNotification(
      id: breakfastId,
      hour: breakfastHour,
      minute: 0,
      title: 'Hora do Café! ☀️',
      body: 'Registre o café da manhã do seu bebê.',
    );

    await scheduleDailyNotification(
      id: lunchId,
      hour: lunchHour,
      minute: 0,
      title: 'Hora do Almoço! 🍽️',
      body: 'Registre o almoço do seu bebê.',
    );

    await scheduleDailyNotification(
      id: dinnerId,
      hour: dinnerHour,
      minute: 0,
      title: 'Hora do Jantar! 🌙',
      body: 'Registre o jantar do seu bebê.',
    );
  }

  Future<void> scheduleDailyNotification({
    required int id,
    required int hour,
    required int minute,
    required String title,
    required String body,
  }) async {
    final now = tz.TZDateTime.now(tz.local);
    var scheduledDate = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      hour,
      minute,
    );

    // If the time has passed today, schedule for tomorrow
    if (scheduledDate.isBefore(now)) {
      scheduledDate = scheduledDate.add(const Duration(days: 1));
    }

    const androidDetails = AndroidNotificationDetails(
      'meal_reminders',
      'Meal Reminders',
      channelDescription: 'Reminders for baby meal times',
      importance: Importance.high,
      priority: Priority.high,
    );

    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _notifications.zonedSchedule(
      id,
      title,
      body,
      scheduledDate,
      details,
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
      matchDateTimeComponents: DateTimeComponents.time, // Repeat daily
    );
  }

  Future<void> cancelAllNotifications() async {
    await _notifications.cancelAll();
  }

  Future<void> cancelNotification(int id) async {
    await _notifications.cancel(id);
  }

  // Get/Set meal times
  Future<int> getBreakfastHour() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_breakfastTimeKey) ?? 8;
  }

  Future<int> getLunchHour() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_lunchTimeKey) ?? 12;
  }

  Future<int> getDinnerHour() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_dinnerTimeKey) ?? 18;
  }

  Future<void> setBreakfastHour(int hour) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_breakfastTimeKey, hour);
    if (await areNotificationsEnabled()) {
      await scheduleAllMealReminders();
    }
  }

  Future<void> setLunchHour(int hour) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_lunchTimeKey, hour);
    if (await areNotificationsEnabled()) {
      await scheduleAllMealReminders();
    }
  }

  Future<void> setDinnerHour(int hour) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_dinnerTimeKey, hour);
    if (await areNotificationsEnabled()) {
      await scheduleAllMealReminders();
    }
  }
}
