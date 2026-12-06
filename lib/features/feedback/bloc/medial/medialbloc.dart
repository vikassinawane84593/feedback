
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:filesaverplus/filesaverplus.dart';

import 'package:userfeedback/features/feedback/servise/databaseservise.dart';

import 'mediaevent.dart';
import 'mediastate.dart';

class MediaBloc extends Bloc<MediaEvent, MediaState> {
  final DatabaseService databaseService = DatabaseService();
  final FileSaverPlus fileSaver = FileSaverPlus();

  MediaBloc() : super(MediaInitial()) {
    on<SaveMediaBatchEvent>((event, emit) async {
      try {
        emit(MediaLoading());

        int savedCount = 0;

        // Save Images
        for (final image in event.images) {
          final bytes = await image.readAsBytes();

          final path = await fileSaver.saveFile(
            bytes,
            image.name,
            getImageMimeType(image.name),
          );

          if (path == null) {
            throw Exception('Image could not be saved');
          }

          await databaseService.insertMedia(
            userId: event.userId,
            fileUri: path,
            fileName: image.name,
            mediaType: 'image',
          );

          savedCount++;
        }

        // Save Video
        if (event.video != null) {
          final video = event.video!;
          final bytes = await video.readAsBytes();

          final path = await fileSaver.saveFile(
            bytes,
            video.name,
            getVideoMimeType(video.name),
          );

          if (path == null) {
            throw Exception('Video could not be saved');
          }

          await databaseService.insertMedia(
            userId: event.userId,
            fileUri: path,
            fileName: video.name,
            mediaType: 'video',
          );

          savedCount++;
        }

        if (savedCount == 0) {
          throw Exception('No media files selected');
        }

        emit(MediaSuccess());
      } catch (e) {
        emit(MediaError(e.toString()));
      }
    });
  }

  String getImageMimeType(String fileName) {
    final extension = fileName.split('.').last.toLowerCase();

    switch (extension) {
      case 'png':
        return 'image/png';
      case 'webp':
        return 'image/webp';
      case 'gif':
        return 'image/gif';
      case 'heic':
        return 'image/heic';
      default:
        return 'image/jpeg';
    }
  }

  String getVideoMimeType(String fileName) {
    final extension = fileName.split('.').last.toLowerCase();

    switch (extension) {
      case 'mov':
        return 'video/quicktime';
      case 'webm':
        return 'video/webm';
      case '3gp':
        return 'video/3gpp';
      default:
        return 'video/mp4';
    }
  }
}
