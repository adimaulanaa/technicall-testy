

import 'package:technical_test/src/core/exceptions.dart';
import 'package:technical_test/src/core/hendler_failure.dart';

Failure mapExceptionToFailure(Exception e) {
  if (e is BadRequestException) {
    return BadRequestFailure(message: e.message);
  } else if (e is UnauthorisedException) {
    return UnauthorisedFailure(message: e.message);
  } else if (e is NotFoundException) {
    return NotFoundFailure(message: e.message);
  } else if (e is FetchDataException) {
    return ServerFailure(message: e.message);
  } else if (e is InvalidCredentialException) {
    return InvalidCredentialFailure(message: e.message);
  } else if (e is ServerException) {
    return ServerFailure(message: e.message);
  } else if (e is NetworkException) {
    return const NetworkFailure(
        message: "Error Jaringan");
  } else {
    return const ServerFailure(message: 'Terjadi kesalahan tidak diketahui.');
  }
}
