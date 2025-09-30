interface class Failure {
  const Failure();
}

class ServerFailure implements Failure {
  const ServerFailure();
}

class NetworkFailure implements Failure {
  const NetworkFailure();
}