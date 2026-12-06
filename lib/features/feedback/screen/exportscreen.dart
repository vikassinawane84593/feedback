/*

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:userfeedback/features/feedback/bloc/export/event.dart';

import 'package:userfeedback/features/feedback/bloc/export/exportbloc.dart';
import 'package:userfeedback/features/feedback/bloc/export/exprtstate.dart';


class ExportScreen extends StatelessWidget {
  const ExportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ExportBloc(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Export Feedback'),
        ),
        body: Center(
          child: BlocConsumer<ExportBloc, ExportState>(
            listener: (context, state) {
              if (state is ExportSuccess) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('CSV Export Successful'),
                  ),
                );
              }

              if (state is ExportAuthenticationFailed) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Authentication Failed'),
                  ),
                );
              }

              if (state is ExportError) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Export Error: ${state.message}'),
                  ),
                );
              }
            },
            builder: (context, state) {
              final isLoading = state is ExportLoading;

              return ElevatedButton(
                onPressed: isLoading
                    ? null
                    : () {
                  context.read<ExportBloc>().add(
                    StartExportEvent(),
                  );
                },
                child: isLoading
                    ? const CircularProgressIndicator()
                    : const Text('Export CSV'),
              );
            },
          ),
        ),
      ),
    );
  }
}
*/
