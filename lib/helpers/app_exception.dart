class AppException implements Exception {
  final String? _message;
  final String? _prefix;

  AppException([this._message, this._prefix]);

  @override
  String toString() {
    if (_prefix == null || _prefix!.isEmpty) {
      return _message ?? 'Terjadi kesalahan';
    }
    return '$_prefix${_message ?? ''}';
  }
}

class FetchDataException extends AppException {
  FetchDataException([String? message]) : super(message, '');
}

class BadRequestException extends AppException {
  BadRequestException([String? message]) : super(message, '');
}

class UnauthorisedException extends AppException {
  UnauthorisedException([String? message]) : super(message, '');
}

class UnprocessableEntityException extends AppException {
  UnprocessableEntityException([String? message]) : super(message, '');
}