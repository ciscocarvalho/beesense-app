/// Classe base para representar falhas na aplicação
sealed class Failure {
  final String message;

  Failure({required this.message});
}

class ServerFailure extends Failure {
  final int? statusCode;

  ServerFailure({required super.message, this.statusCode});
}

class NetworkFailure extends Failure {
  NetworkFailure({required super.message});
}

class CacheFailure extends Failure {
  CacheFailure({required super.message});
}

class ValidationFailure extends Failure {
  ValidationFailure({required super.message});
}

class UnauthorizedFailure extends Failure {
  UnauthorizedFailure({required super.message});
}

class NotFoundFailure extends Failure {
  NotFoundFailure({required super.message});
}

class UnknownFailure extends Failure {
  UnknownFailure({required super.message});
}
