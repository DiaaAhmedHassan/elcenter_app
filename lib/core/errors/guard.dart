import 'dart:async';
import 'dart:developer';
import 'dart:io';

import 'package:elcenter/core/errors/failure.dart';
import 'package:elcenter/core/result/result.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Runs [action] and converts any thrown error into a [Failure],
/// so repositories never leak exceptions to the domain layer.
Future<Result<T>> guard<T>(Future<T> Function() action) async {
  try {
    return Success(await action());
  } catch (e, st) {
    log('guard: $e', stackTrace: st);
    return FailureResult(_toFailure(e, st));
  }
}

Failure _toFailure(Object e, StackTrace st) => switch (e) {
      final FirebaseAuthException fe => _fromFirebase(fe, st),
      SocketException() ||
      TimeoutException() =>
        NetworkFailure(cause: e, stackTrace: st),
      PostgrestException(code: '23505') =>
        ConflictFilure(cause: e, stackTrace: st),
      PostgrestException(code: '42501') =>
        PermissionFailure(cause: e, stackTrace: st),
      PostgrestException(code: 'PGRST116') =>
        NotFoundFailure(cause: e, stackTrace: st),
      PostgrestException() => ServerFailure(cause: e, stackTrace: st),
      _ => UnkownFailure(cause: e, stackTrace: st),
    };

/// `email-not-verified` is not a Firebase code: the datasource throws it
/// when a correct login belongs to an unverified account.
Failure _fromFirebase(FirebaseAuthException e, StackTrace st) =>
    switch (e.code) {
      'network-request-failed' => NetworkFailure(cause: e, stackTrace: st),
      'email-already-in-use' => ConflictFilure(cause: e, stackTrace: st),
      'email-not-verified' => EmailNotVerifiedFailure(cause: e, stackTrace: st),
      'too-many-requests' ||
      'user-disabled' =>
        PermissionFailure(cause: e, stackTrace: st),
      _ => AuthFailure(cause: e, stackTrace: st),
    };
