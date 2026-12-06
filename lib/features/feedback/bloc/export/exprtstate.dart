
abstract class ExportState {}

class ExportInitial extends ExportState {}

class ExportLoading extends ExportState {}

class ExportSuccess extends ExportState {}

class ExportAuthenticationFailed extends ExportState {}

class ExportError extends ExportState {
  final String message;

  ExportError(this.message);
}
