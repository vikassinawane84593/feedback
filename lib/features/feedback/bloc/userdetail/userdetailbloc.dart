
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:userfeedback/features/feedback/bloc/userdetail/userdetailevent.dart';
import 'package:userfeedback/features/feedback/bloc/userdetail/userdetailstate.dart';

import '../../servise/databaseservise.dart';


class UserDetailsBloc extends Bloc<UserDetailsEvent, UserDetailsState> {

  final DatabaseService databaseService = DatabaseService();

  UserDetailsBloc() : super(UserDetailsInitial()) {
    on<SubmitUserDetailsEvent>((event, emmit) async {
      try {
        emmit(UserDetailsLoading());

        final userId = await databaseService.insertUserDetails(
          name: event.name,
          email: event.email,
          contact: event.contact,
        );

        emmit(UserDetailsSuccess(userId));
      } catch (e) {
        emmit(UserDetailsError(e.toString()));
      }
    }
    );
  }}
