
abstract class UserDetailsEvent {}

class SubmitUserDetailsEvent extends UserDetailsEvent {
  final String name;
  final String email;
  final String contact;

  SubmitUserDetailsEvent({
    required this.name,
    required this.email,
    required this.contact,
  });
}
