import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../entities/user.dart';
import '../repositories/user_repository.dart';

/// Use case for checking user login status
class CheckLoginStatusUseCase {
  final UserRepository repository;

  CheckLoginStatusUseCase(this.repository);

  /// Check if user is currently logged in
  Future<Either<Failure, bool>> call() async {
    return await repository.isLoggedIn();
  }

  /// Get current user if logged in
  Future<Either<Failure, User?>> getCurrentUser() async {
    final loginStatusResult = await repository.isLoggedIn();
    
    return loginStatusResult.fold(
      (failure) => Left(failure),
      (isLoggedIn) async {
        if (!isLoggedIn) {
          return const Right(null);
        }
        
        final userResult = await repository.getCurrentUser();
        return userResult.fold(
          (failure) => Left(failure),
          (user) => Right(user),
        );
      },
    );
  }

  /// Get user display info (name or "Log In")
  Future<Either<Failure, String>> getUserDisplayInfo() async {
    final userResult = await getCurrentUser();
    
    return userResult.fold(
      (failure) => Left(failure),
      (user) {
        if (user == null || !user.isLoggedIn) {
          return const Right('Log In');
        }
        return Right(user.fullName);
      },
    );
  }

  /// Check if user needs to log in
  Future<Either<Failure, bool>> needsLogin() async {
    final statusResult = await call();
    return statusResult.fold(
      (failure) => Left(failure),
      (isLoggedIn) => Right(!isLoggedIn),
    );
  }
}
