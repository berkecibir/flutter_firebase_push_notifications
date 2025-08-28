import 'package:push_notification_practice/src/core/usecase/usecase.dart';
import 'package:push_notification_practice/src/domain/entity/token.dart';
import 'package:push_notification_practice/src/domain/repository/notification_repository.dart';

class GetTokenUseCase implements UseCase<TokenEntity, void> {
  final NotificationRepository repository;

  GetTokenUseCase(this.repository);

  @override
  Future<TokenEntity> call({void params}) async {
    return await repository.getToken();
  }
}
