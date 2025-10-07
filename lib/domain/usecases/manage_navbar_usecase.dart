import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../entities/navbar_config.dart';
import '../repositories/navbar_repository.dart';

/// Use case for managing navbar configuration
class ManageNavbarUseCase {
  final NavbarRepository repository;

  ManageNavbarUseCase(this.repository);

  /// Get current navbar configuration
  Future<Either<Failure, NavbarConfig>> getCurrentConfig() async {
    return await repository.getNavbarConfig();
  }

  /// Update navbar configuration
  Future<Either<Failure, NavbarConfig>> updateConfig(NavbarConfig config) async {
    return await repository.updateNavbarConfig(config);
  }

  /// Add item to navbar
  Future<Either<Failure, NavbarConfig>> addItem(NavbarItem item) async {
    final configResult = await repository.getNavbarConfig();
    return configResult.fold(
      (failure) => Left(failure),
      (config) async {
        if (!config.canAddMore) {
          return Left(const GeneralFailure('Cannot add more items to navbar'));
        }
        
        final canAddResult = await repository.canAddItem(item);
        return canAddResult.fold(
          (failure) => Left(failure),
          (canAdd) async {
            if (!canAdd) {
              return Left(const GeneralFailure('Item cannot be added to navbar'));
            }
            
            final newConfig = config.addItem(item);
            return await repository.updateNavbarConfig(newConfig);
          },
        );
      },
    );
  }

  /// Remove item from navbar
  Future<Either<Failure, NavbarConfig>> removeItem(String itemId) async {
    final configResult = await repository.getNavbarConfig();
    return configResult.fold(
      (failure) => Left(failure),
      (config) async {
        final newConfig = config.removeItem(itemId);
        return await repository.updateNavbarConfig(newConfig);
      },
    );
  }

  /// Reorder navbar items
  Future<Either<Failure, NavbarConfig>> reorderItems(List<NavbarItem> newOrder) async {
    final configResult = await repository.getNavbarConfig();
    return configResult.fold(
      (failure) => Left(failure),
      (config) async {
        final newConfig = config.reorderItems(newOrder);
        return await repository.updateNavbarConfig(newConfig);
      },
    );
  }

  /// Reset to default configuration
  Future<Either<Failure, NavbarConfig>> resetToDefault() async {
    return await repository.resetToDefault();
  }

  /// Get available navbar items
  Future<Either<Failure, List<NavbarItem>>> getAvailableItems() async {
    return await repository.getAvailableItems();
  }
}
