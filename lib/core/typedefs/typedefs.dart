import 'package:fpdart/fpdart.dart';

typedef FutureEither<T> = Future<Either<Failure, T>>;

class Failure implements Exception {
  Failure({
    required this.error,
    this.message,
  });
  String? error;
  String? message;
}