import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

class NotificationService {
  static const int reminderHour = 10;
  static const int reminderMinute = 0;

  static const NotificationDetails _details = NotificationDetails(
    android: AndroidNotificationDetails(
      'daily_recipe',
      'Daily recipe',
      channelDescription: 'Reminder to check the random recipe of the day',
      importance: Importance.high,
      priority: Priority.high,
    ),
  );

  final _plugin = FlutterLocalNotificationsPlugin();

  Future<void> init({required VoidCallback onOpenRecipe}) async {
    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      ),
      onDidReceiveNotificationResponse: (_) => onOpenRecipe(),
    );

    final launchDetails = await _plugin.getNotificationAppLaunchDetails();
    if (launchDetails?.didNotificationLaunchApp ?? false) {
      onOpenRecipe();
    }

    await _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.requestNotificationsPermission();

    await _scheduleDailyReminder();

    if (Firebase.apps.isNotEmpty) {
      await _initPushNotifications(onOpenRecipe);
    }
  }

  Future<void> _scheduleDailyReminder() async {
    tz_data.initializeTimeZones();
    final timezone = await FlutterTimezone.getLocalTimezone();
    tz.setLocalLocation(tz.getLocation(timezone.identifier));

    final now = tz.TZDateTime.now(tz.local);
    var time = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      reminderHour,
      reminderMinute,
    );
    if (time.isBefore(now)) {
      time = time.add(const Duration(days: 1));
    }

    await _plugin.zonedSchedule(
      id: 0,
      title: 'Recipe of the day',
      body: 'Open the app and discover today\'s random recipe!',
      scheduledDate: time,
      notificationDetails: _details,
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.time,
    );
  }

  Future<void> _initPushNotifications(VoidCallback onOpenRecipe) async {
    final messaging = FirebaseMessaging.instance;

    FirebaseMessaging.onMessage.listen((message) {
      final notification = message.notification;
      if (notification == null) return;
      _plugin.show(
        id: 1,
        title: notification.title,
        body: notification.body,
        notificationDetails: _details,
      );
    });
    FirebaseMessaging.onMessageOpenedApp.listen((_) => onOpenRecipe());

    if (await messaging.getInitialMessage() != null) {
      onOpenRecipe();
    }

    debugPrint('FCM token: ${await messaging.getToken()}');
  }
}
