import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:push_notification_practice/firebase_options.dart';
import 'package:push_notification_practice/src/data/datasource/notification_remote_datasource.dart';
import 'package:push_notification_practice/src/data/repository/notification_repository_impl.dart';
import 'package:push_notification_practice/src/domain/repository/notification_repository.dart';
import 'package:push_notification_practice/src/domain/usecase/initialize_notification_usecase.dart';
import 'package:push_notification_practice/src/presentation/pages/error_page.dart';
import 'package:push_notification_practice/src/presentation/pages/home_page.dart';

class MyApp extends StatelessWidget {
  final String? error;

  const MyApp({super.key, this.error});

  // Navigator key for accessing context
  static final navigatorKey = GlobalKey<NavigatorState>();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: navigatorKey,
      title: 'Push Notification Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: error != null ? ErrorPage(error: error!) : const HomePage(),
    );
  }
}

Future<void> initializeDependencies() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  final remoteDataSource = NotificationRemoteDataSourceImpl();
  final NotificationRepository repository = NotificationRepositoryImpl(
    remoteDataSource: remoteDataSource,
  );

  final initializeUseCase = InitializeNotificationUseCase(repository);

  // Initialize notification service
  await initializeUseCase();
}

Future<void> handleBackgroundMessage(RemoteMessage message) async {
  debugPrint('Handling a background message: ${message.messageId}');
  debugPrint('Message data: ${message.data}');
}
