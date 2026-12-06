
abstract class UserDetailsState {}

class UserDetailsInitial extends UserDetailsState {}

class UserDetailsLoading extends UserDetailsState {}

class UserDetailsSuccess extends UserDetailsState {
  final int userId;

  UserDetailsSuccess(this.userId);
}

class UserDetailsError extends UserDetailsState {
  final String message;

  UserDetailsError(this.message);
}
