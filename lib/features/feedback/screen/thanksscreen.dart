
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:userfeedback/features/feedback/bloc/export/event.dart';
import 'package:userfeedback/features/feedback/bloc/export/exportbloc.dart';
import 'package:userfeedback/features/feedback/bloc/export/exprtstate.dart';

class ThankYouScreen extends StatelessWidget {
  const ThankYouScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ExportBloc(),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: const Text('Feedback Submitted'),
          automaticallyImplyLeading: false,
          centerTitle: true,
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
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

                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Icon(
                      Icons.check_circle,
                      color: Colors.green,
                      size: 100,
                    ),

                    const SizedBox(height: 25),

                    const Text(
                      'Thank You!',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 12),

                    const Text(
                      'Your feedback has been submitted successfully.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey,
                      ),
                    ),

                    const SizedBox(height: 40),

                    SizedBox(
                      height: 55,
                      child: OutlinedButton.icon(
                        onPressed: isLoading
                            ? null
                            : () {
                          context.read<ExportBloc>().add(
                            StartExportEvent(),
                          );
                        },
                        icon: isLoading
                            ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                          ),
                        )
                            : const Icon(Icons.download),
                        label: Text(
                          isLoading
                              ? 'Exporting...'
                              : 'Export Feedback CSV',
                          style: const TextStyle(fontSize: 16),
                        ),
                      ),
                    ),

                    const SizedBox(height: 15),

                    SizedBox(
                      height: 55,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.popUntil(
                            context,
                                (route) => route.isFirst,
                          );
                        },
                        child: const Text(
                          'Submit Another Feedback',
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                    ),

                    const SizedBox(height: 40),

                    const Text(
                      'USER FEEDBACK',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 13,
                        letterSpacing: 2,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
