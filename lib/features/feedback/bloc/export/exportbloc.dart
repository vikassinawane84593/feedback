
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:userfeedback/features/feedback/bloc/export/event.dart';
import 'package:userfeedback/features/feedback/bloc/export/exprtstate.dart';

import '../../servise/biometricservise.dart';
import '../../servise/csvexportservice.dart';


class ExportBloc extends Bloc<ExportEvent, ExportState> {
  final BiometricService biometricService = BiometricService();
  final CSVExportService csvExportService = CSVExportService();

  ExportBloc() : super(ExportInitial()) {
    on<StartExportEvent>((event, emit) async {
      try {
        emit(ExportLoading());

        final authenticated =
        await biometricService.authenticate();

        if (!authenticated) {
          emit(ExportAuthenticationFailed());
          return;
        }

        await csvExportService.exportCSV();

        emit(ExportSuccess());
      } catch (e) {
        emit(ExportError(e.toString()));
      }
    });
  }
}
