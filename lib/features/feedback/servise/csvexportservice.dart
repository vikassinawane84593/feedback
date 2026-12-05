
import 'dart:convert';

import 'package:csv/csv.dart';
import 'package:filesaverplus/filesaverplus.dart';

import 'databaseservise.dart';

class CSVExportService {
  final DatabaseService databaseService = DatabaseService();
  final FileSaverPlus fileSaver = FileSaverPlus();

  Future<String> generateCSV() async {
    // Get User Details
    final users = await databaseService.getAllUsers();

    // Get Media Details
    final mediaList = await databaseService.getAllMedia();

    // CSV Header
    List<List<dynamic>> rows = [
      [
        'Record Type',
        'ID',
        'User ID',
        'Name',
        'Email',
        'Contact',
        'Issue Title',
        'Category',
        'Description',
        'File Name',
        'File URI',
        'Media Type',
        'Created At',
      ],
    ];

    // Add User Details
    for (var user in users) {
      rows.add([
        'USER',
        user['id'],
        user['id'],
        user['name'],
        user['email'],
        user['contact'],
        user['issue_title'],
        user['category'],
        user['description'],
        '',
        '',
        '',
        '',
      ]);
    }

    // Add Image and Video Details
    for (var media in mediaList) {
      rows.add([
        'MEDIA',
        media['id'],
        media['user_id'],
        '',
        '',
        '',
        '',
        '',
        '',
        media['file_name'],
        media['file_uri'],
        media['media_type'],
        media['created_at'],
      ]);
    }

    // Convert into CSV
    final csvData = csv.encode(rows);

    return csvData;
  }

  // Export CSV
  Future<void> exportCSV() async {
    try {
      final csvData = await generateCSV();

      final bytes = utf8.encode(csvData);

      final path = await fileSaver.saveFile(
        bytes,
        'feedback_report.csv',
        'text/csv',
      );

      print('CSV Saved: $path');
    } catch (e) {
      print('CSV Export Error: $e');
      rethrow;
    }
  }
}
