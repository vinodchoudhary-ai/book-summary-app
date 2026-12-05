import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

import '../data/library.dart';
import '../data/progress_store.dart';
import 'idea_pool.dart';

/// Daily "one idea" reminder. Everything happens on the phone: we
/// schedule the next two weeks of notifications, each naming that day's
/// idea, and refresh the schedule every time the app opens.
class Reminders {
  Reminders._();
  static final instance = Reminders._();

  static const _days = 14;
  static const _channel = AndroidNotificationDetails(
    'daily_idea',
    'Daily idea',
    channelDescription: 'One 5-minute idea from a book, once a day',
    importance: Importance.defaultImportance,
    priority: Priority.defaultPriority,
  );

  final _plugin = FlutterLocalNotificationsPlugin();
  bool _ready = false;

  static bool get supported =>
      !kIsWeb && (Platform.isAndroid || Platform.isIOS);

  Future<void> _init() async {
    if (_ready) return;
    tzdata.initializeTimeZones();
    try {
      final local = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(local.identifier));
    } catch (_) {
      tz.setLocalLocation(tz.getLocation('Asia/Kolkata'));
    }
    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        iOS: DarwinInitializationSettings(
          requestAlertPermission: false,
          requestBadgePermission: false,
          requestSoundPermission: false,
        ),
      ),
    );
    _ready = true;
  }

  /// Asks the user for notification permission. Returns false if denied.
  Future<bool> requestPermission() async {
    if (!supported) return false;
    await _init();
    if (Platform.isAndroid) {
      final android = _plugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >();
      return await android?.requestNotificationsPermission() ?? true;
    }
    final ios = _plugin
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >();
    return await ios?.requestPermissions(alert: true, sound: true) ?? false;
  }

  /// Replaces the schedule. Pass on = false to turn reminders off.
  Future<void> reschedule({
    required bool on,
    required int minutes,
    required List<IdeaRef> pool,
  }) async {
    if (!supported) return;
    await _init();
    await _plugin.cancelAll();
    if (!on || pool.isEmpty) return;
    final now = tz.TZDateTime.now(tz.local);
    var first = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      minutes ~/ 60,
      minutes % 60,
    );
    if (!first.isAfter(now)) first = first.add(const Duration(days: 1));
    for (var i = 0; i < _days; i++) {
      final when = first.add(Duration(days: i));
      final idea = ideaForDay(pool, when)!;
      await _plugin.zonedSchedule(
        id: 100 + i,
        scheduledDate: when,
        title: 'Your 5-minute idea: ${idea.idea.title}',
        body: 'From ${idea.book.title}. ${idea.idea.takeaway}',
        notificationDetails: const NotificationDetails(
          android: _channel,
          iOS: DarwinNotificationDetails(),
        ),
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      );
    }
  }
}

/// Re-plans the reminders from the saved settings (call at app start and
/// whenever the settings or the reading language change).
Future<void> refreshReminders(Library library, ProgressStore progress) async {
  if (!Reminders.supported) return;
  final pool = progress.reminderOn
      ? await allIdeas(library, language: progress.language)
      : const <IdeaRef>[];
  await Reminders.instance.reschedule(
    on: progress.reminderOn,
    minutes: progress.reminderMinutes,
    pool: pool,
  );
}
