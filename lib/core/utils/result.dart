sealed class Result<T> {
  const Result();

  void when({
    required void Function(T data) ok,
    required void Function(String message, Object? error) error,
  }) {
    if (this is Ok<T>) {
      ok((this as Ok<T>).data);
    } else if (this is Err<T>) {
      final err = this as Err<T>;
      error(err.message, err.error);
    }
  }
}

class Ok<T> extends Result<T> {
  final T data;
  const Ok(this.data);
}

class Err<T> extends Result<T> {
  final String message;
  final Object? error;
  const Err(this.message, [this.error]);
}
