sealed class Failure {
  const Failure({this.cause, this.stackTrace});

  final Object? cause; // For logging only, never shown to the user.
  final StackTrace? stackTrace;
}

final class NetworkFailure extends Failure{
  const NetworkFailure({super.cause, super.stackTrace});
}

final class AuthFailure extends Failure{
  const AuthFailure({super.cause, super.stackTrace});
}

final class EmailNotVerifiedFailure extends Failure{
  const EmailNotVerifiedFailure({super.cause, super.stackTrace});
}

final class PermissionFailure extends Failure{
  const PermissionFailure({super.cause, super.stackTrace});
}

final class NotFoundFailure extends Failure{
  const NotFoundFailure({super.cause, super.stackTrace});
}

final class ConflictFilure extends Failure{
  const ConflictFilure({super.cause, super.stackTrace});
}

final class ServerFailure extends Failure{
  const ServerFailure({super.cause, super.stackTrace});
}

final class UnkownFailure extends Failure{
  const UnkownFailure({super.cause, super.stackTrace});
}

