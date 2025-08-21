import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:levelup/app/data/sendNotificationHandler.dart';
import 'package:levelup/app/modules/splash/bindings/splash_binding.dart';

import 'app/routes/app_pages.dart';

void main() async {
  await GetStorage.init();
  WidgetsFlutterBinding.ensureInitialized();
  SendNotificationHandler.initialized();
  await Firebase.initializeApp();

  await FirebaseMessaging.instance.getInitialMessage();
  SendNotificationHandler.initialized();
  await SendNotificationHandler().initNotification();
  FirebaseMessaging.onBackgroundMessage(handleBackgroundMessage);

  runApp(
    GetMaterialApp(
      title: 'Myat Training',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: ThemeMode.light,
      //initialRoute: isFirstTime ? AppPages.ON_BOARDING : AppPages.MY_HOME,
      initialRoute: AppPages.INITIAL,
      initialBinding: SplashBinding(),
      getPages: AppPages.routes,
    ),
  );
}
