import 'package:fpdart/fpdart.dart';
import '../errors/failures.dart';

/// Tipo de resultado que pode ser Success ou Failure
typedef Result<T> = Either<Failure, T>;

/// Extensão para facilitar o uso de Result
extension ResultExtension<T> on Result<T> {
  /// Retorna o valor se for sucesso, caso contrário retorna null
  T? get valueOrNull => fold((l) => null, (r) => r);

  /// Retorna true se for sucesso
  bool get isSuccess => isRight();

  /// Retorna true se for falha
  bool get isFailure => isLeft();

  /// Executa uma função se for sucesso
  Result<U> map<U>(U Function(T) f) => fold(
        (l) => Left(l),
        (r) => Right(f(r)),
      );

  /// Executa uma função assíncrona se for sucesso
  Future<Result<U>> mapAsync<U>(Future<U> Function(T) f) async {
    return fold(
      (l) => Left(l),
      (r) async => Right(await f(r)),
    );
  }
}
