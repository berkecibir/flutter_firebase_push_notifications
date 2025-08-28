import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:push_notification_practice/src/data/datasource/notification_remote_datasource.dart';
import 'package:push_notification_practice/src/domain/entity/message.dart';
import 'package:push_notification_practice/src/domain/entity/token.dart';
import 'package:push_notification_practice/src/domain/repository/notification_repository.dart';

class NotificationRepositoryImpl implements NotificationRepository {
  final NotificationRemoteDataSource remoteDataSource;

  NotificationRepositoryImpl({required this.remoteDataSource});

  @override
  Future<void> initialize() async {
    await remoteDataSource.initialize();
  }

  @override
  Future<TokenEntity> getToken() async {
    final token = await remoteDataSource.getToken();
    return TokenEntity(token: token);
  }

  @override
  Future<void> requestPermission() async {
    await remoteDataSource.requestPermission();
  }

  @override
  Stream<MessageEntity> get onMessage {
    return remoteDataSource.onMessage.map((message) {
      return MessageEntity(
        id: message.messageId,
        title: message.notification?.title,
        body: message.notification?.body,
        data: message.data,
      );
    });
  }

  @override
  Stream<MessageEntity> get onMessageOpenedApp {
    return remoteDataSource.onMessageOpenedApp.map((message) {
      return MessageEntity(
        id: message.messageId,
        title: message.notification?.title,
        body: message.notification?.body,
        data: message.data,
      );
    });
  }

  @override
  Future<void> handleBackgroundMessage(MessageEntity message) async {
    debugPrint('Handling a background message: ${message.id}');
    debugPrint('Message data: ${message.data}');
  }
}
