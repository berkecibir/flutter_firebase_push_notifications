import 'package:push_notification_practice/src/core/usecase/usecase.dart';
import 'package:push_notification_practice/src/domain/repository/notification_repository.dart';

class RequestPermissionUseCase implements UseCase<void, void> {
  final NotificationRepository repository;

  RequestPermissionUseCase(this.repository);

  @override
  Future<void> call({void params}) async {
    return await repository.requestPermission();
  }
}
