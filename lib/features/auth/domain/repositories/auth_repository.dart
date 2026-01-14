import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/user.dart';

/// Interface for Authentication Repository.
///
/// Defines the contract for authentication operations.
abstract class AuthRepository {
  Future<Either<Failure, User>> login(String email, String password);
}
