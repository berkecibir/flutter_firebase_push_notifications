import 'package:push_notification_practice/src/domain/entity/message.dart';
import 'package:push_notification_practice/src/domain/entity/token.dart';

abstract class NotificationRepository {
  Future<void> initialize();
  Future<TokenEntity> getToken();
  Future<void> requestPermission();
  Stream<MessageEntity> get onMessage;
  Stream<MessageEntity> get onMessageOpenedApp;
  Future<void> handleBackgroundMessage(MessageEntity message);
}
