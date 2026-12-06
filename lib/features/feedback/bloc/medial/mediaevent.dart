
import 'package:image_picker/image_picker.dart';

abstract class MediaEvent {}

class SaveMediaBatchEvent extends MediaEvent {
  final int userId;
  final List<XFile> images;
  final XFile? video;

  SaveMediaBatchEvent({
    required this.userId,
    required this.images,
    this.video,
  });
}
