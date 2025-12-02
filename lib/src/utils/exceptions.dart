class HWLException implements Exception {
  final String message;
  final String? prefix;
  HWLException({
    required this.message,
    this.prefix = '',
  });

  @override
  String toString() => '$prefix$message';
}

class NetworkException extends HWLException {
  NetworkException({required message}) : super(message: message);
}

class BadRequestException extends HWLException {
  BadRequestException({required message}) : super(message: message);
}

class AuthenticationException extends BadRequestException {
  AuthenticationException({required message}) : super(message: message);
}

class InternalServerError extends BadRequestException {
  InternalServerError({required message}) : super(message: message);
}

class TypeException extends HWLException {
  TypeException({required message}) : super(message: message);
}

class BackendException extends HWLException {
  BackendException({required message}) : super(message: message);
}
