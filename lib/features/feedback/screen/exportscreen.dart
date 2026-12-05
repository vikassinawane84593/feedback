
import 'package:flutter/material.dart';
import 'package:userfeedback/features/feedback/servise/biometricservise.dart';
import '../servise/csvexportservice.dart';

class ExportScreen extends StatefulWidget {
  const ExportScreen({super.key});

  @override
  State<ExportScreen> createState() => _ExportScreenState();
}

class _ExportScreenState extends State<ExportScreen> {
  final BiometricService biometricService = BiometricService();
  final CSVExportService csvExportService = CSVExportService();

  bool isLoading = false;

  Future<void> exportFeedback() async {
    setState(() => isLoading = true);

    try {
      final authenticated =
      await biometricService.authenticate();

      if (!authenticated) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Authentication Failed')),
        );
        return;
      }

      await csvExportService.exportCSV();

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('CSV Export Successful')),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Export Error: $e')),
      );
    } finally {
      if (mounted) {
        setState(() => isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Export Feedback')),
      body: Center(
        child: ElevatedButton(
          onPressed: isLoading ? null : exportFeedback,
          child: isLoading
              ? const CircularProgressIndicator()
              : const Text('Export CSV'),
        ),
      ),
    );
  }
}
