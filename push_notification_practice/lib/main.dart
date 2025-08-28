import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:push_notification_practice/src/data/datasource/notification_remote_datasource.dart';
import 'package:push_notification_practice/src/data/repository/notification_repository_impl.dart';
import 'package:push_notification_practice/src/domain/repository/notification_repository.dart';
import 'package:push_notification_practice/src/domain/usecase/get_token_usecase.dart';
import 'package:push_notification_practice/src/domain/usecase/initialize_notification_usecase.dart';
import 'package:push_notification_practice/src/domain/usecase/request_permission_usecase.dart';
import 'package:push_notification_practice/src/presentation/app.dart';
import 'package:push_notification_practice/src/presentation/providers/notification_provider.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await initializeDependencies();

    // Set up dependency injection for providers
    final remoteDataSource = NotificationRemoteDataSourceImpl();
    final NotificationRepository repository = NotificationRepositoryImpl(
      remoteDataSource: remoteDataSource,
    );

    final initializeUseCase = InitializeNotificationUseCase(repository);
    final getTokenUseCase = GetTokenUseCase(repository);
    final requestPermissionUseCase = RequestPermissionUseCase(repository);

    runApp(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(
            create: (_) => NotificationProvider(
              initializeUseCase: initializeUseCase,
              getTokenUseCase: getTokenUseCase,
              requestPermissionUseCase: requestPermissionUseCase,
            ),
          ),
        ],
        child: const MyApp(),
      ),
    );
  } catch (e) {
    debugPrint('Error initializing Firebase: $e');
    runApp(const MyApp(error: 'Failed to initialize Firebase'));
  }
}

// Background message handler
Future<void> handleBackgroundMessage(RemoteMessage message) async {
  debugPrint('Handling a background message: ${message.messageId}');
  debugPrint('Message data: ${message.data}');
}
