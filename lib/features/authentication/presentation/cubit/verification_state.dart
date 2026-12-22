sealed class VerificationState {
  const VerificationState();
}

final class VerificationInitial extends VerificationState {
  const VerificationInitial();
}

/// Waiting for the mail app to open.
final class VerificationOpening extends VerificationState {
  const VerificationOpening();
}

final class VerificationMailOpened extends VerificationState {
  const VerificationMailOpened();
}

/// No mail app could be opened.
final class VerificationMailFailed extends VerificationState {
  const VerificationMailFailed();
}
