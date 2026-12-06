import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:userfeedback/features/feedback/servise/databaseservise.dart';

import 'bugevent.dart';
import 'bugstate.dart';


class BugBloc extends Bloc<BugEvent, BugState> {
  final DatabaseService databaseService = DatabaseService();

  BugBloc() : super(BugInitial()) {
    on<SubmitBugEvent>((event, emit) async {
      try {
        emit(BugLoading());

        await databaseService.updateBugDetails(
          userId: event.userId,
          title: event.title,
          category: event.category,
          description: event.description,
        );

        emit(BugSuccess());
      } catch (e) {
        emit(BugError(e.toString()));
      }
    });
  }
}