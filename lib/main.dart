import 'dart:developer';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';

import 'app.dart';
import 'config/firebase_options.dart';
import 'config/message_initializer.dart';
import 'config/push_notification_service.dart';

void main() async {
  /// initializing the framework
  WidgetsFlutterBinding.ensureInitialized();

  try {
    /// initializing Firebase, Crashlytics and Messaging services
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
    await PushNotificationService().initialize();

    /// setting up the orientation of the app to portrait only
    await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  } catch (err) {
    log(err.toString());
  }

  runApp(const App());
}
