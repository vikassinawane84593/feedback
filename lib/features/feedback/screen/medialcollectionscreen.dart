
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import 'package:userfeedback/features/feedback/bloc/medial/medialbloc.dart';
import 'package:userfeedback/features/feedback/bloc/medial/mediaevent.dart';
import 'package:userfeedback/features/feedback/bloc/medial/mediastate.dart';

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

class _MediaCollectionScreenState extends State<MediaCollectionScreen> {
  final ImagePicker picker = ImagePicker();

  List<XFile> selectedImages = [];
  XFile? selectedVideo;

  // Select multiple images
  Future<void> pickImages() async {
    try {
      final images = await picker.pickMultiImage();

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
      final video = await picker.pickVideo(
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

  // Save media through BLoC
  void saveMedia(BuildContext blocContext) {
    if (selectedImages.isEmpty && selectedVideo == null) {
      showMessage('Please select image or video');
      return;
    }

    blocContext.read<MediaBloc>().add(
      SaveMediaBatchEvent(
        userId: widget.userId,
        images: List<XFile>.from(selectedImages),
        video: selectedVideo,
      ),
    );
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
    return BlocProvider(
      create: (_) => MediaBloc(),

      child: Builder(
        builder: (blocContext) {
          return BlocListener<MediaBloc, MediaState>(
            listener: (context, state) {
              if (state is MediaSuccess) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ThankYouScreen(),
                  ),
                );
              }

              if (state is MediaError) {
                showMessage(state.message);
              }
            },

            child: BlocBuilder<MediaBloc, MediaState>(
              builder: (context, state) {
                final isLoading = state is MediaLoading;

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
                                          selectedImages
                                              .removeAt(index);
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
                            onPressed: isLoading
                                ? null
                                : () => saveMedia(blocContext),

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
                              isLoading ? 'Saving...' : 'Save Media',
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
