import 'package:elcenter/core/errors/failure.dart';
import 'package:elcenter/l10n/app_localizations.dart';

/// Failures carry no user-facing text; the UI layer decides the wording.
extension FailureMessage on Failure {
  String localized(AppLocalizations l) => switch (this) {
        NetworkFailure() => l.errorNetwork,
        AuthFailure() => l.errorAuth,
        EmailNotVerifiedFailure() => l.errorEmailNotVerified,
        ConflictFilure() => l.errorEmailExists,
        NotFoundFailure() => l.errorWrongAccountType,
        PermissionFailure() ||
        ServerFailure() ||
        UnkownFailure() =>
          l.errorGeneric,
      };
}
