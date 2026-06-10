import 'package:firebase_messaging/firebase_messaging.dart';

class NotificationService {

  static final FirebaseMessaging messaging =
      FirebaseMessaging.instance;

  static Future<void> init() async {

    NotificationSettings settings =
        await messaging.requestPermission();

    print("Permission: ${settings.authorizationStatus}");

    String? token =
        await messaging.getToken();

    print("=====================");
    print("FCM TOKEN");
    print(token);
    print("=====================");

    FirebaseMessaging.onMessage.listen(
      (RemoteMessage message) {

        print("NOTIF MASUK");
        print(message.notification?.title);
        print(message.notification?.body);
      },
    );
  }
}