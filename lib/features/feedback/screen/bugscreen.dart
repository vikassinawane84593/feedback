
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:userfeedback/features/feedback/bloc/bug/bugbloc.dart';
import 'package:userfeedback/features/feedback/bloc/bug/bugevent.dart';
import 'package:userfeedback/features/feedback/bloc/bug/bugstate.dart';

import 'package:userfeedback/features/feedback/screen/medialcollectionscreen.dart';

class BugDescriptionScreen extends StatefulWidget {
  final int userId;

  const BugDescriptionScreen({
    super.key,
    required this.userId,
  });

  @override
  State<BugDescriptionScreen> createState() =>
      _BugDescriptionScreenState();
}

class _BugDescriptionScreenState extends State<BugDescriptionScreen> {
  final _formKey = GlobalKey<FormState>();

  final titleController = TextEditingController();
  final descriptionController = TextEditingController();

  String selectedCategory = 'UI / Design';

  final List<String> categories = [
    'UI / Design',
    'Performance',
    'Crash / Error',
    'Functionality',
    'Other',
  ];

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  // Send Event to Bloc
  void saveBugDetails(BuildContext context) {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    context.read<BugBloc>().add(
      SubmitBugEvent(
        userId: widget.userId,
        title: titleController.text.trim(),
        category: selectedCategory,
        description: descriptionController.text.trim(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).colorScheme.primary;

    return BlocProvider(
      create: (context) => BugBloc(),

      child: BlocConsumer<BugBloc, BugState>(
        listener: (context, state) {

          if (state is BugSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Bug details saved successfully!'),
              ),
            );

            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => MediaCollectionScreen(
                  userId: widget.userId,
                ),
              ),
            );
          }

          if (state is BugError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Database Error: ${state.message}'),
              ),
            );
          }
        },

        builder: (context, state) {
          final isLoading = state is BugLoading;

          return Scaffold(
            appBar: AppBar(
              title: const Text('Bug Description'),
              centerTitle: true,
            ),

            body: SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),

                child: Form(
                  key: _formKey,

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 16),

                      Text(
                        'Describe the issue',
                        style: Theme.of(context)
                            .textTheme
                            .headlineSmall
                            ?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 10),

                      Text(
                        'Tell us what happened so we can understand '
                            'and resolve the issue.',
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          height: 1.5,
                        ),
                      ),

                      const SizedBox(height: 30),

                      const Text(
                        'Issue Title',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      const SizedBox(height: 10),

                      TextFormField(
                        controller: titleController,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                          fontSize: 16,
                        ),
                        decoration: InputDecoration(
                          hintText: 'Enter a short title',
                          prefixIcon: const Icon(Icons.title_rounded),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Please enter an issue title';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 24),

                      const Text(
                        'Issue Category',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      const SizedBox(height: 10),

                      DropdownButtonFormField<String>(
                        value: selectedCategory,
                        decoration: InputDecoration(
                          prefixIcon: const Icon(
                            Icons.category_outlined,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        items: categories.map((category) {
                          return DropdownMenuItem(
                            value: category,
                            child: Text(category),
                          );
                        }).toList(),
                        onChanged: (value) {
                          if (value != null) {
                            setState(() {
                              selectedCategory = value;
                            });
                          }
                        },
                      ),

                      const SizedBox(height: 24),

                      const Text(
                        'Description',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      const SizedBox(height: 10),

                      TextFormField(
                        controller: descriptionController,
                        maxLines: 6,
                        decoration: InputDecoration(
                          hintText: 'Explain the issue in detail...',
                          alignLabelWithHint: true,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Please describe the issue';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 32),

                      SizedBox(
                        width: double.infinity,
                        height: 55,
                        child: ElevatedButton(
                          onPressed: isLoading
                              ? null
                              : () => saveBugDetails(context),

                          child: isLoading
                              ? const CircularProgressIndicator()
                              : const Row(
                            mainAxisAlignment:
                            MainAxisAlignment.center,
                            children: [
                              Text('Continue'),
                              SizedBox(width: 10),
                              Icon(Icons.arrow_forward_rounded),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      Center(
                        child: Text(
                          'STEP 3 OF 5',
                          style: TextStyle(
                            color: primaryColor,
                            letterSpacing: 1.5,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
