abstract class BugState {}

class BugInitial extends BugState {}

class BugLoading extends BugState {}

class BugSuccess extends BugState {}

class BugError extends BugState {
  final String message;

  BugError(this.message);
}