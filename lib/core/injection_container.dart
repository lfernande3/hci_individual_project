import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import '../data/datasources/datasources.dart';
import '../data/repositories/repositories.dart';
import '../domain/repositories/repositories.dart';
import '../domain/usecases/usecases.dart';

/// Service locator instance
final sl = GetIt.instance;

/// Initialize all dependencies
Future<void> initDependencies() async {
  // Initialize external dependencies
  await _initExternalDependencies();
  
  // Register data sources
  _registerDataSources();
  
  // Register repositories
  _registerRepositories();
  
  // Register use cases
  _registerUseCases();
}

/// Initialize external dependencies (Hive, etc.)
Future<void> _initExternalDependencies() async {
  // External dependencies like Hive initialization
  // will be handled in main.dart before calling initDependencies()
}

/// Register data sources
void _registerDataSources() {
  // HTTP client - singleton
  sl.registerLazySingleton<http.Client>(
    () => http.Client(),
  );
  
  // Local data source - singleton
  sl.registerLazySingleton<LocalDataSource>(
    () => LocalDataSourceImpl(),
  );
  
  // Remote data source - singleton  
  sl.registerLazySingleton<RemoteDataSource>(
    () => RemoteDataSourceImpl(client: sl<http.Client>()),
  );
}

/// Register repository implementations
void _registerRepositories() {
  // User repository
  sl.registerLazySingleton<UserRepository>(
    () => UserRepositoryImpl(
      remoteDataSource: sl<RemoteDataSource>(),
      localDataSource: sl<LocalDataSource>(),
    ),
  );
  
  // Event repository
  sl.registerLazySingleton<EventRepository>(
    () => EventRepositoryImpl(
      remoteDataSource: sl<RemoteDataSource>(),
      localDataSource: sl<LocalDataSource>(),
    ),
  );
  
  // Timetable repository
  sl.registerLazySingleton<TimetableRepository>(
    () => TimetableRepositoryImpl(
      remoteDataSource: sl<RemoteDataSource>(),
      localDataSource: sl<LocalDataSource>(),
    ),
  );
  
  // Navbar repository
  sl.registerLazySingleton<NavbarRepository>(
    () => NavbarRepositoryImpl(
      localDataSource: sl<LocalDataSource>(),
    ),
  );
}

/// Register use cases
void _registerUseCases() {
  // Get next event use case
  sl.registerLazySingleton(
    () => GetNextEventUseCase(sl<EventRepository>()),
  );
  
  // Calculate week use case (no repository dependency)
  sl.registerLazySingleton(
    () => CalculateWeekUseCase(),
  );
  
  // Manage navbar use case
  sl.registerLazySingleton(
    () => ManageNavbarUseCase(sl<NavbarRepository>()),
  );
  
  // Check login status use case
  sl.registerLazySingleton(
    () => CheckLoginStatusUseCase(sl<UserRepository>()),
  );
}

/// Reset all dependencies (useful for testing)
Future<void> resetDependencies() async {
  await sl.reset();
}
