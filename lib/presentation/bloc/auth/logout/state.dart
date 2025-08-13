
abstract class LogoutState {
  factory LogoutState.initial() = LogoutInitial;
  factory LogoutState.loading() = LogoutLoading;
  factory LogoutState.success() = LogoutSuccess;
  factory LogoutState.error(String message) = LogoutError;
}

class LogoutInitial implements LogoutState {
  const LogoutInitial();
}

class LogoutLoading implements LogoutState {
  const LogoutLoading();
}

class LogoutSuccess implements LogoutState {
  const LogoutSuccess();
}

class LogoutError implements LogoutState {
  final String message;
  const LogoutError(this.message);
}