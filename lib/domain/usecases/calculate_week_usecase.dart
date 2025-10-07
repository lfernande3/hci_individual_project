import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../../core/utils/date_utils.dart';

/// Use case for calculating current semester week
class CalculateWeekUseCase {
  /// Calculate current semester week number
  Either<Failure, int> call({DateTime? semesterStart}) {
    try {
      final weekNumber = AppDateUtils.getCurrentSemesterWeek(
        semesterStart: semesterStart,
      );
      return Right(weekNumber);
    } catch (e) {
      return Left(GeneralFailure('Failed to calculate semester week: $e'));
    }
  }

  /// Calculate week number for a specific date
  Either<Failure, int> calculateWeekForDate(
    DateTime date, {
    DateTime? semesterStart,
  }) {
    try {
      final start = semesterStart ?? DateTime(date.year, 9, 1); // Default to Sept 1
      final difference = date.difference(start).inDays;
      final weekNumber = (difference / 7).floor() + 1;
      return Right(weekNumber.clamp(1, 52)); // Ensure reasonable bounds
    } catch (e) {
      return Left(GeneralFailure('Failed to calculate week for date: $e'));
    }
  }
}
