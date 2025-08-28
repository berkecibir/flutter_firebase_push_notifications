import 'package:flutter/material.dart';
import 'package:push_notification_practice/src/domain/usecase/get_token_usecase.dart';
import 'package:push_notification_practice/src/domain/usecase/initialize_notification_usecase.dart';
import 'package:push_notification_practice/src/domain/usecase/request_permission_usecase.dart';
import 'package:push_notification_practice/src/presentation/app.dart';

class NotificationProvider extends ChangeNotifier {
  String? _token;
  String _message = 'No message received yet';
  int _messageCount = 0;
  final bool _isLoading = false;

  final InitializeNotificationUseCase _initializeUseCase;
  final GetTokenUseCase _getTokenUseCase;
  final RequestPermissionUseCase _requestPermissionUseCase;

  NotificationProvider({
    required InitializeNotificationUseCase initializeUseCase,
    required GetTokenUseCase getTokenUseCase,
    required RequestPermissionUseCase requestPermissionUseCase,
  }) : _initializeUseCase = initializeUseCase,
       _getTokenUseCase = getTokenUseCase,
       _requestPermissionUseCase = requestPermissionUseCase;

  String? get token => _token;
  String get message => _message;
  int get messageCount => _messageCount;
  bool get isLoading => _isLoading;

  Future<void> initializeApp() async {
    try {
      await _initializeUseCase();
      // Listen for foreground messages would be handled at app level
    } catch (e) {
      debugPrint('Error initializing app: $e');
      _message = 'Error initializing notifications';
      notifyListeners();
    }
  }

  Future<void> requestPermission(BuildContext context) async {
    try {
      await _requestPermissionUseCase();
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Permission requested')));
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error requesting permission: $e')),
        );
      }
    }
  }

  Future<void> refreshToken(BuildContext context) async {
    try {
      final tokenEntity = await _getTokenUseCase();
      _token = tokenEntity.token;
      notifyListeners();

      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Token refreshed')));
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error getting token: $e')));
      }
    }
  }

  void updateMessage(String message) {
    _message = message;
    _messageCount++;
    notifyListeners();
  }

  void updateToken(String? token) {
    _token = token;
    notifyListeners();
  }

  BuildContext? get context {
    return MyApp.navigatorKey.currentContext;
  }
}
