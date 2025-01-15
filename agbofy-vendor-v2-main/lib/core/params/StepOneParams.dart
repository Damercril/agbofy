import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';

class StepOneParams {
  final String name;
  final String category;
  final String description;
  final List<XFile> images;
   List<MultipartFile>? multipartFiles;

  StepOneParams({
    required this.name,
    required this.category,
    required this.description,
    required this.images,
     this.multipartFiles,
  });
}
