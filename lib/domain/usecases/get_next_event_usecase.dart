import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../entities/event.dart';
import '../repositories/event_repository.dart';

/// Use case for getting the next upcoming event
class GetNextEventUseCase {
  final EventRepository repository;

  GetNextEventUseCase(this.repository);

  /// Execute the use case
  Future<Either<Failure, Event?>> call(String userId) async {
    return await repository.getNextEvent(userId);
  }
}
