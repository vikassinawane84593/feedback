
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:filesaverplus/filesaverplus.dart';
import 'package:userfeedback/features/feedback/servise/databaseservise.dart';

import 'thanksscreen.dart';

class MediaCollectionScreen extends StatefulWidget {

  final int userId;

  const MediaCollectionScreen({
    super.key,
    required this.userId,
  });

  @override
  State<MediaCollectionScreen> createState() =>
      _MediaCollectionScreenState();
}

class _MediaCollectionScreenState
    extends State<MediaCollectionScreen> {
  final DatabaseService databaseService = DatabaseService();

  final ImagePicker picker = ImagePicker();
  final FileSaverPlus fileSaver = FileSaverPlus();

  List<XFile> selectedImages = [];
  XFile? selectedVideo;

  bool isLoading = false;

  // Select multiple images
  Future<void> pickImages() async {
    try {
      final List<XFile> images =
      await picker.pickMultiImage();

      if (images.isNotEmpty) {
        setState(() {
          selectedImages.addAll(images);
        });
      }
    } catch (e) {
      showMessage('Image selection failed: $e');
    }
  }

  // Select one video
  Future<void> pickVideo() async {
    try {
      final XFile? video = await picker.pickVideo(
        source: ImageSource.gallery,
      );

      if (video != null) {
        setState(() {
          selectedVideo = video;
        });
      }
    } catch (e) {
      showMessage('Video selection failed: $e');
    }
  }

  // Get image MIME type
  String getImageMimeType(String fileName) {
    final extension =
    fileName.split('.').last.toLowerCase();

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

  // Get video MIME type
  String getVideoMimeType(String fileName) {
    final extension =
    fileName.split('.').last.toLowerCase();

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

  // Save images and video
  Future<void> saveMedia() async {
    if (selectedImages.isEmpty && selectedVideo == null) {
      showMessage('Please select image or video');
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      int savedCount = 0;

      // Save Images
      for (final image in selectedImages) {
        final bytes = await image.readAsBytes();

        final path = await fileSaver.saveFile(
          bytes,
          image.name,
          getImageMimeType(image.name),
        );

        if (path != null) {
          await databaseService.insertMedia(
            userId: widget.userId,
            fileUri: path,
            fileName: image.name,
            mediaType: 'image',
          );

          savedCount++;
        }
      }

      // Save Video
      if (selectedVideo != null) {
        final bytes = await selectedVideo!.readAsBytes();

        final path = await fileSaver.saveFile(
          bytes,
          selectedVideo!.name,
          getVideoMimeType(selectedVideo!.name),
        );

        if (path != null) {
          await databaseService.insertMedia(
            userId: widget.userId,
            fileUri: path,
            fileName: selectedVideo!.name,
            mediaType: 'video',
          );

          savedCount++;
        }
      }

      if (!mounted) return;

      showMessage('$savedCount media files saved in SQLite and Downloads');

      await databaseService.printAllMedia();

    } catch (e) {
      if (!mounted) return;
      showMessage('Error: $e');
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  // Show message
  void showMessage(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Media Collection'),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            const Text(
              'Add Images',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: isLoading ? null : pickImages,
                icon: const Icon(Icons.image),
                label: const Text('Select Images'),
              ),
            ),

            const SizedBox(height: 10),

            Text(
              'Selected Images: ${selectedImages.length}',
            ),

            const SizedBox(height: 10),

            Expanded(
              child: selectedImages.isEmpty
                  ? const Center(
                child: Text('No images selected'),
              )
                  : GridView.builder(
                itemCount: selectedImages.length,

                gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                ),

                itemBuilder: (context, index) {
                  return Stack(
                    children: [
                      Positioned.fill(
                        child: Image.file(
                          File(selectedImages[index].path),
                          fit: BoxFit.cover,
                        ),
                      ),

                      Positioned(
                        right: 0,
                        top: 0,
                        child: IconButton(
                          onPressed: isLoading
                              ? null
                              : () {
                            setState(() {
                              selectedImages.removeAt(index);
                            });
                          },
                          icon: const Icon(
                            Icons.cancel,
                            color: Colors.red,
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              'Add Video',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: isLoading ? null : pickVideo,
                icon: const Icon(Icons.video_library),
                label: const Text('Select Video'),
              ),
            ),

            if (selectedVideo != null)
              Row(
                children: [
                  const Icon(Icons.video_file),
                  const SizedBox(width: 8),

                  Expanded(
                    child: Text(
                      selectedVideo!.name,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),

                  IconButton(
                    onPressed: isLoading
                        ? null
                        : () {
                      setState(() {
                        selectedVideo = null;
                      });
                    },
                    icon: const Icon(
                      Icons.delete,
                      color: Colors.red,
                    ),
                  ),
                ],
              ),

            const SizedBox(height: 10),

            // Save Media Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: isLoading ? null : saveMedia,
                icon: const Icon(Icons.download),
                label: isLoading
                    ? const Text('Saving...')
                    : const Text('Save Media'),
              ),
            ),

            const SizedBox(height: 8),

            // Continue Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: isLoading
                    ? null
                    : () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                      const ThankYouScreen(),
                    ),
                  );
                },
                child: const Text('Continue'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
