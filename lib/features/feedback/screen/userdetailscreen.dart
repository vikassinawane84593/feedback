
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:userfeedback/features/feedback/bloc/userdetail/userdetailbloc.dart';
import 'package:userfeedback/features/feedback/bloc/userdetail/userdetailevent.dart';
import 'package:userfeedback/features/feedback/bloc/userdetail/userdetailstate.dart';

import 'package:userfeedback/features/feedback/screen/bugscreen.dart';

class UserDetailsScreen extends StatefulWidget {
  const UserDetailsScreen({super.key});

  @override
  State<UserDetailsScreen> createState() => _UserDetailsScreenState();
}

class _UserDetailsScreenState extends State<UserDetailsScreen> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final contactController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    contactController.dispose();
    super.dispose();
  }

  // Name validation
  String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your full name';
    }

    if (value.trim().length < 3) {
      return 'Name must be at least 3 characters';
    }

    if (!RegExp(r"^[a-zA-Z ]+$").hasMatch(value.trim())) {
      return 'Name should contain only letters';
    }

    return null;
  }

  // Gmail validation
  String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your email';
    }

    final email = value.trim();

    if (!RegExp(
      r'^[a-zA-Z0-9._%+-]+@gmail\.com$',
    ).hasMatch(email)) {
      return 'Please enter a valid Gmail address';
    }

    return null;
  }

  // Contact number validation
  String? validateContact(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your contact number';
    }

    if (!RegExp(r'^[0-9]{10}$').hasMatch(value.trim())) {
      return 'Contact number must be exactly 10 digits';
    }

    return null;
  }

  // Reusable TextField
  Widget buildTextField({
    required String label,
    required String hint,
    required IconData icon,
    required TextEditingController controller,
    required String? Function(String?) validator,
    TextInputType keyboardType = TextInputType.text,
    List<TextInputFormatter>? inputFormatters,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 10),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          inputFormatters: inputFormatters,
          validator: validator,
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: Icon(icon),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
        ),
      ],
    );
  }

  // Submit user details
  void saveUserDetails(BuildContext context) {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    context.read<UserDetailsBloc>().add(
      SubmitUserDetailsEvent(
        name: nameController.text.trim(),
        email: emailController.text.trim(),
        contact: contactController.text.trim(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).colorScheme.primary;

    return BlocProvider(
      create: (_) => UserDetailsBloc(),
      child: BlocConsumer<UserDetailsBloc, UserDetailsState>(
        listener: (context, state) {
          if (state is UserDetailsSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('User details saved successfully!'),
              ),
            );

            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => BugDescriptionScreen(
                  userId: state.userId,
                ),
              )
            );
          }

          if (state is UserDetailsError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Database Error: ${state.message}'),
              ),
            );
          }
        },
        builder: (context, state) {
          final isLoading = state is UserDetailsLoading;

          return Scaffold(
            appBar: AppBar(
              title: const Text('User Details'),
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
                      const SizedBox(height: 20),

                      Center(
                        child: Container(
                          height: 80,
                          width: 80,
                          decoration: BoxDecoration(
                            color: primaryColor.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: Icon(
                            Icons.person_outline_rounded,
                            size: 45,
                            color: primaryColor,
                          ),
                        ),
                      ),

                      const SizedBox(height: 28),

                      const Center(
                        child: Text(
                          'Tell us about yourself',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),

                      const Text(
                        'Please provide your details before submitting your feedback.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.grey,
                          height: 1.5,
                        ),
                      ),

                      const SizedBox(height: 35),

                      // Full Name
                      buildTextField(
                        label: 'Full Name',
                        hint: 'Enter your full name',
                        icon: Icons.person_outline,
                        controller: nameController,
                        validator: validateName,
                      ),

                      const SizedBox(height: 22),

                      // Email
                      buildTextField(
                        label: 'Email Address',
                        hint: 'Enter your Gmail address',
                        icon: Icons.email_outlined,
                        controller: emailController,
                        keyboardType: TextInputType.emailAddress,
                        validator: validateEmail,
                      ),

                      const SizedBox(height: 22),

                      // Contact Number
                      buildTextField(
                        label: 'Contact Number',
                        hint: 'Enter your 10 digit number',
                        icon: Icons.phone_outlined,
                        controller: contactController,
                        keyboardType: TextInputType.phone,
                        validator: validateContact,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(10),
                        ],
                      ),

                      const SizedBox(height: 35),

                      // Continue Button
                      SizedBox(
                        width: double.infinity,
                        height: 55,
                        child: ElevatedButton(
                          onPressed: isLoading
                              ? null
                              : () => saveUserDetails(context),
                          child: isLoading
                              ? const CircularProgressIndicator()
                              : const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text('Continue'),
                              SizedBox(width: 10),
                              Icon(Icons.arrow_forward_rounded),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      const Center(
                        child: Text(
                          'STEP 2 OF 5',
                          style: TextStyle(
                            fontSize: 12,
                            letterSpacing: 1.5,
                            color: Colors.grey,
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
