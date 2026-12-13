import 'package:elcenter/core/errors/failure.dart';

sealed class Result<T> {
  const Result();

  R fold<R>(
    R Function(Failure failure) onFailure,
    R Function(T data) onSuccess
  ) => 
  switch(this){
    Success(:final data) => onSuccess(data),
    FailureResult(:final failure) => onFailure(failure),
  };
}

final class Success<T> extends Result<T>{
  const Success(this.data);
  final T data;
}

final class FailureResult<T> extends Result<T>{
  const FailureResult(this.failure);
  final Failure failure;
}