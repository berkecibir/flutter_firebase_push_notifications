import 'package:push_notification_practice/src/core/usecase/usecase.dart';
import 'package:push_notification_practice/src/domain/repository/notification_repository.dart';

class InitializeNotificationUseCase implements UseCase<void, void> {
  final NotificationRepository repository;

  InitializeNotificationUseCase(this.repository);

  @override
  Future<void> call({void params}) async {
    return await repository.initialize();
  }
}
