import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:simple_grid/simple_grid.dart';

import '../../../core/constants.dart';

class CategoryStepThree extends StatefulWidget {
  const CategoryStepThree({
    super.key,
  });

  @override
  State<CategoryStepThree> createState() => CategoryStepThreeState();
}

class CategoryStepThreeState extends State<CategoryStepThree> {
  XFile? _selectedCategoryImage1;

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return SpGrid(
      children: [
        SpGridItem(
          child: Container(
            alignment: Alignment.centerLeft,
            child: Text(
              "Images de votre catégorie",
              style: Theme.of(context).textTheme.labelMedium!,
              textAlign: TextAlign.center,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
        SpGridItem(
          child: GestureDetector(
            onTap: () async {
              XFile? selectedImage =
              await ImageUtils.getImageFromGallery();
              if (selectedImage != null) {
                _selectedCategoryImage1 = selectedImage;
                setState(() {});
              }
            },
            child: Container(
              padding: const EdgeInsets.all(8.0),
              alignment: Alignment.center,
              child: DottedBorder(
                radius: const Radius.circular(6),
                dashPattern: const [6, 6],
                color: primaryColor,
                strokeWidth: 1.0,
                borderType: BorderType.RRect,
                child: Container(
                  constraints: BoxConstraints(
                      maxWidth: height / 7, maxHeight: height / 7),
                  child: Center(
                      child: (_selectedCategoryImage1 != null
                          ? Image.file(
                        File(_selectedCategoryImage1!.path),
                        width: height / 12,
                        height: height / 12,
                      )
                          : SvgPicture.asset(
                        "assets/images/Image.svg",
                        width: height / 12,
                        height: height / 12,
                        color: primaryColor,
                      ))),
                ),
              ),
            ),
          )
        ),
      ],
    );
  }
}

class ImageUtils {
  static Future<XFile?> getImageFromGallery() async {
    try {
      final XFile? image = await ImagePicker()
          .pickImage(source: ImageSource.gallery, imageQuality: 30);
      return image;
    } catch (e) {
      print("Error selecting image: $e");
      return null;
    }
  }
}
