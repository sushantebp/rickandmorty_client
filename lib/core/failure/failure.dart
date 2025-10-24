sealed class Failure {
  final String message;

  const Failure(this.message);
}

class NetworkFailure extends Failure {
  const NetworkFailure([
    super.message =
        "Network connection is unavailable. Please check your internet connection and try again.",
  ]);
}

class UnexpectedFailure extends Failure {
  const UnexpectedFailure([
    super.message = "An unexpected error occurred. Please try again later.",
  ]);
}
