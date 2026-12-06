
abstract class MediaState {}

class MediaInitial extends MediaState {}

class MediaLoading extends MediaState {}

class MediaSuccess extends MediaState {}

class MediaError extends MediaState {
  final String message;

  MediaError(this.message);
}
