abstract class BugEvent {}

class SubmitBugEvent extends BugEvent {
  final int userId;
  final String title;
  final String category;
  final String description;

  SubmitBugEvent({
    required this.userId,
    required this.title,
    required this.category,
    required this.description,
  });
}