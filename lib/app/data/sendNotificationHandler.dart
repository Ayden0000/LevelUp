import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:googleapis_auth/auth_io.dart' as auth;
import 'package:http/http.dart' as http;

Future<void> handleBackgroundMessage(RemoteMessage message) async {
  print(message.data);
}

class SendNotificationHandler {
  FirebaseMessaging messaging = FirebaseMessaging.instance;
  String? serverKeyGG;
  static final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  Future<String> getAccessToken() async {
    // Your client ID and client secret obtained from Google Cloud Console
    final serviceAccountJson = {
      "type": "service_account",
      "project_id": "levelup-a2193",
      "private_key_id": "b0a03139b2b8e0065ae6ec1cb34ea701170c0dbf",
      "private_key":
          "-----BEGIN PRIVATE KEY-----\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQDPvHfiWG2ZZnG0\nJmhym0+rwQJuXKyx4aPp2kAaQcCodL7tEelwroMbAlRUskY92DZWpiTT5ppq3dzl\nO9PrRbW6sm2wSzELHJts2FHoI4M14DDZRvVbRMfBouAtyvsUxGroMOvIwNp3gFu5\n8Kuoqn4psM1a/ftElVWqZHM5NTJv/Z7VY8CQ+VejMulMpx/ciU3bMZjPI8rlIk0H\n5Rzx+6bIzdyV/fBK+XtEj/F/IAwfjiAtroeFcx5yjR+wEs4pgZ3LPCgA+F9TM8Oo\nLWEBxhKEHzcTcebVnxRKU+tQ97zt72feJe3Cpp8IHqIYlVG/OUpwzbsBk76xLYSG\nd1DbFTBBAgMBAAECggEADlBnwwPMhYdJasbsvTJA0qO+4E49eMJaB5P02npRD//U\nuhmDst0rhocUutilPhSxuysWmuKnHZmtDhSfHR/quPMbhiF1lH+Y9sPkckZO1RMI\nz/1I4cxC/BpA2pbufHdZAH0tJLej4MZ09kKEVDUZ8r3Oi1MN5yNnyZEYtBvwyPDv\n+ADZfJiHWSTTGbGR1xf2lvEe9H7/LKCNcMWW6g1AoYdWuzQP58+GIQR8aDGL+zMS\n5GpeaXjdrGGzktpKDErzD/kZ1p/gEiU/EX0WMRUGlzEIQyAhmgnY7B94OlWQw6w9\njagwTKl/SlgeIZ9GKs1+r6Bal2KMGuIhh7Zyt6jXOQKBgQDoIOEFAHrwMlPQOYIr\neQTRhkb7OEaSUXoirr0OZn/r37Ezz34LpfOCNB1QL5MMtKVDudlyXdfWQQtlf/7C\nFKnjXZ9t99R62m+XMjEWsp5l6+AUTl5fhaARMQ8l74GFbcf9Ic8UCzr2f4r6QaqT\ndk2dDJpnDwtjNkeUNIfGAFrXbQKBgQDlGW2bYwcpOVMvHdIXeGGETUx3peO7Clxz\n7oDIu7dxK4jnBwYbz4aHb/jugIrhf/61r9xxcdXG+YYJyUBf34kvDVqP2v4KjAXR\nPmSKld9FomftLg/LBx/xAcu/X5Cg5EH90BKF9PWAWYUzgjgISd2edNFT8XxIdva7\nsVrNgXBTpQKBgQCBYyJKGXRtQoA5RnTqKnCnIYObMEkV8dh0UJYM2tFe9rbdPEDz\n2TKcVtQoB/ydTmv4DjXIa8qNIIBruSaVo9L2aw8cytFjETK2QkHedv2Xrhye9Pfh\noqgQLRpWeOPnLcQVsqysbX4WPA2JZOThgUXNzmKaI2ajjHPlhkpP8Y6xGQKBgG9A\nXuKTPzn8lXGO6KPvGGPX6ac8jo8Yo/bEPhO8XIN/YZbW6Vd9+lUwwdCH6WlB752p\nDcKlReu+5iFAcptcANExieXLsYvLnVOUGdzWlLrK9+7MbGzqQ8+UUK3ZKXGIBqfL\ncANPBhzS3AU8WhtkS1OUZMZ/wRurcXuJz492KOblAoGAJhOEkLAFS3nd9DH9Lqwe\n5uu2u3L5dlc+INgK+AtFO6/GgrZ2r9Iz5tXIUFMpM0C2iQGhBu3OF4lq/FW+MV7R\ngnCAnHAZev44zAZ/w73KT1+AY/s6qKY1ZET5+2eGdVZ3lQSDrCsr/ZvEv2UCkLUp\nwLur/Hw7nSDTOR8+0dPgdsE=\n-----END PRIVATE KEY-----\n",
      "client_email": "levelup@levelup-a2193.iam.gserviceaccount.com",
      "client_id": "104304786553410028707",
      "auth_uri": "https://accounts.google.com/o/oauth2/auth",
      "token_uri": "https://oauth2.googleapis.com/token",
      "auth_provider_x509_cert_url":
          "https://www.googleapis.com/oauth2/v1/certs",
      "client_x509_cert_url":
          "https://www.googleapis.com/robot/v1/metadata/x509/levelup%40levelup-a2193.iam.gserviceaccount.com",
      "universe_domain": "googleapis.com",
    };

    List<String> scopes = [
      "https://www.googleapis.com/auth/firebase.messaging",
    ];

    http.Client client = await auth.clientViaServiceAccount(
      auth.ServiceAccountCredentials.fromJson(serviceAccountJson),
      scopes,
    );

    auth.AccessCredentials credentials = await auth
        .obtainAccessCredentialsViaServiceAccount(
          auth.ServiceAccountCredentials.fromJson(serviceAccountJson),
          scopes,
          client,
        );

    client.close();
    return credentials.accessToken.data;
  }

  Future<void> getKey() async {
    serverKeyGG = await getAccessToken();
    print(serverKeyGG);
  }

  void handleMessage(RemoteMessage? message) {
    if (message == null) return;

    Get.toNamed('/notification');
  }

  Future initPushNotification() async {
    await FirebaseMessaging.instance
        .setForegroundNotificationPresentationOptions(
          alert: true,
          badge: true,
          sound: true,
        );

    await FirebaseMessaging.instance.getInitialMessage().then(handleMessage);

    FirebaseMessaging.onMessage.listen((message) async {
      if (message.notification != null) {
        print(message.notification!.title);
        print(message.notification!.body);
        print(message.data);
        // Local Notification Code to Display Alert
        displayNotification(message);

        print('GG');
      }
    });

    FirebaseMessaging.onMessageOpenedApp.listen(handleMessage);
    FirebaseMessaging.onBackgroundMessage(handleBackgroundMessage);
  }

  Future<void> initNotification() async {
    await FirebaseMessaging.instance.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );

    // Get the FCM token
    final fCMToken = await FirebaseMessaging.instance.getToken();

    if (fCMToken != null) {
      try {
        await FirebaseFirestore.instance
            .collection("users")
            .doc(FirebaseAuth.instance.currentUser!.uid)
            .set({"token": fCMToken}, SetOptions(merge: true));
      } catch (e) {
        print('Error updating token: $e');
      }
    } else {
      print('Failed to get FCM token');
    }

    // Call to initialize push notifications (this part might still be handled via Firebase or another service)
    initPushNotification();
  }

  static void displayNotification(RemoteMessage message) async {
    try {
      final id = DateTime.now().millisecondsSinceEpoch ~/ 1000;
      const notificationDetails = NotificationDetails(
        android: AndroidNotificationDetails(
          "push_notification_demo",
          "push_notification_demo_channel",
          importance: Importance.max,
          priority: Priority.high,
          icon: 'smlogo',
        ),
      );

      await flutterLocalNotificationsPlugin.show(
        id,
        message.notification!.title,
        message.notification!.body,
        notificationDetails,
        payload: json.encode(message.data),
      );
    } on Exception catch (e) {
      print(e);
    }
  }

  static void initialized() {
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('smlogo'); // use your custom icon

    flutterLocalNotificationsPlugin.initialize(
      const InitializationSettings(android: initializationSettingsAndroid),
      onDidReceiveNotificationResponse: (details) {
        print(details.toString());
        print("localBackgroundHandler :");
        print(
          details.notificationResponseType ==
                  NotificationResponseType.selectedNotification
              ? "selectedNotification"
              : "selectedNotificationAction",
        );
        print(details.payload);

        try {
          json.decode(details.payload ?? "{}") as Map? ?? {};
        } catch (e) {
          print(e);
        }
      },
      onDidReceiveBackgroundNotificationResponse: localBackgroundHandler,
    );
  }

  Future<void> sendPushNotificationToAllUsers(String title, String body) async {
    try {
      QuerySnapshot querySnapshot =
          await FirebaseFirestore.instance.collection('users').get();
      List<String> tokens = [];

      for (var doc in querySnapshot.docs) {
        String? token = doc['token'];
        if (token != null && token.isNotEmpty) {
          tokens.add(token);
        }
      }

      if (tokens.isEmpty) {
        print('No tokens found!');
        return;
      }
      // Store the notification in Firestore
      var docRef = FirebaseFirestore.instance.collection("notifications").doc();
      docRef.set({"id": docRef.id, "title": title, "body": body});

      for (String token in tokens) {
        await sendPushNotification(token: token, title: title, body: body);
      }
    } catch (e) {
      print('Error sending notifications: $e');
    }
  }

  Future<void> sendPushNotification({
    required String token,
    required String title,
    required String body,
  }) async {
    final Uri url = Uri.parse(
      'https://fcm.googleapis.com/v1/projects/levelup-a2193/messages:send',
    );

    final Map<String, String> headers = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $serverKeyGG',
    };

    final Map<String, dynamic> payload = {
      'message': {
        'token': token,
        'notification': {'title': title, 'body': body},
        'data': {
          'click_action': 'FLUTTER_NOTIFICATION_CLICK',
          'message': 'This is additional data payload',
        },
      },
    };

    try {
      final response = await http.post(
        url,
        headers: headers,
        body: jsonEncode(payload),
      );

      if (response.statusCode == 200) {
        print('Push Notification Sent Successfully!');
      } else {
        print('Failed to send push notification: ${response.body}');
      }
    } catch (e) {
      print('Error occurred while sending push notification: $e');
    }
  }

  static Future<void> localBackgroundHandler(NotificationResponse data) async {
    print(data.toString());
    print("localBackgroundHandler :");
    print(
      data.notificationResponseType ==
              NotificationResponseType.selectedNotification
          ? "selectedNotification"
          : "selectedNotificationAction",
    );
    print(data.payload);

    try {
      json.decode(data.payload ?? "{}") as Map? ?? {};
      // openNotification(payloadObj);
    } catch (e) {
      print(e);
    }
  }
}
