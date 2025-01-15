import 'dart:io';

import 'package:agbofy_merchant_app/core/params/CreateArticleParams.dart';
import 'package:agbofy_merchant_app/core/utils.dart';
import 'package:dio/dio.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/constants.dart';
import '../../../core/models/Category.dart';
import '../../../core/params/StepOneParams.dart';
import '../../shared/dropdown_custom.dart';
import '../../shared/modals.dart';

class CatalogStepOne extends StatefulWidget {
  final List<Category> dropdownCategoriesItems;
  final CreateArticleParams oldSelected;

  CatalogStepOne(
      {super.key,
      required this.dropdownCategoriesItems,
      required this.oldSelected});

  @override
  State<CatalogStepOne> createState() => CatalogStepOneState();
}

class CatalogStepOneState extends State<CatalogStepOne> {
  TextEditingController _nameController = TextEditingController();
  TextEditingController _descriptionController = TextEditingController();
  MultipartFile? categoryImageMultipart;

  Category? _selectedCategory;

  List<XFile> images = [];

  bool isLoading = false;

  Size get size => MediaQuery.of(context).size;

  bool get isValid {
    if (_nameController.text.isEmpty) {
      scaffoldMessenger(context, "Le nom du produit est obligatoire");
      return false;
    }
    if (_selectedCategory == null || _selectedCategory?.id == null || _selectedCategory?.id == "") {
      scaffoldMessenger(context, "La catégorie du produit est obligatoire");
      return false;
    }
    return true;
  }

  Future<StepOneParams> get valueForm async {
    List<MultipartFile> multipartFiles = [];
    images.map((e) async {
      MultipartFile r = await MultipartFile.fromFile(e.path);
      multipartFiles.add(r);
    }).toList();

    return StepOneParams(
      name: _nameController.text,
      category: _selectedCategory!.id!,
      description: _descriptionController.text,
      images: images,
      multipartFiles: multipartFiles,
    );
  }

  @override
  void initState() {
    _nameController = TextEditingController(text: widget.oldSelected.name);
    _descriptionController =
        TextEditingController(text: widget.oldSelected.description);
    if (widget.oldSelected.categoryId != "") {
      _selectedCategory = widget.dropdownCategoriesItems.firstWhere(
          (element) => element.id == widget.oldSelected.categoryId,
          orElse: () => Category());
    }
    images = widget.oldSelected.images ?? [];
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          alignment: Alignment.centerLeft,
          padding: const EdgeInsets.only(bottom: 10),
          child: Text(
            "Images de votre produit",
            style: Theme.of(context).textTheme.labelMedium!,
            textAlign: TextAlign.center,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: () async {
                XFile? selectedImage =
                    await Modals.getImage(context, FROM_GALLERY);
                if (selectedImage != null) {
                  images.insert(0, selectedImage);
                  // categoryImageMultipart = await MultipartFile.fromFile(selectedImage.path);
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
                    constraints: const BoxConstraints(
                      maxWidth: 40,
                      maxHeight: 40,
                    ),
                    child: Center(
                      child: SvgPicture.asset(
                        "assets/images/Image.svg",
                        width: 20,
                        height: 20,
                        color: primaryColor,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    ...images.map(
                      (e) => GestureDetector(
                        onLongPress: () async {
                          images.remove(e);
                          setState(() {});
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
                              constraints: const BoxConstraints(
                                maxWidth: 40,
                                maxHeight: 40,
                              ),
                              alignment: Alignment.center,
                              child: Image.file(
                                File(e.path),
                                width: size.height / 12,
                                height: size.height / 12,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        Padding(
          padding: EdgeInsets.only(bottom: 10, top: SIZE),
          child: Text(
            "Nom du produit",
            textAlign: TextAlign.start,
            style: Theme.of(context).textTheme.labelMedium!,
          ),
        ),
        TextFormField(
          controller: _nameController,
          keyboardType: TextInputType.text,
          decoration: const InputDecoration(
            hintText: "Ex : Chaussure , iPhone 15",
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return "Ajouter un nom a votre produit";
            }
            return null;
          },
        ),
        Padding(
          padding: EdgeInsets.only(bottom: 10, top: SIZE),
          child: const Text(
            "Catégorie",
            style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 12,
                color: Colors.black87),
          ),
        ),
        DropdownCustom(
          hint: "Choisir une categorie",
          isLoading: isLoading,
          onChanged: (value) {
            _selectedCategory = value as Category;
            setState(() {});
          },
          valueSelected: _selectedCategory,
          items: widget.dropdownCategoriesItems.map((Category value) {
            return DropdownMenuItem<Category>(
              value: value,
              child: Text(
                "${value.name?.lang}",
                style:
                    const TextStyle(fontWeight: FontWeight.w500, fontSize: 12),
              ),
            );
          }).toList(),
        ),
        Padding(
          padding: EdgeInsets.only(bottom: 10, top: SIZE),
          child: Text(
            "Description du produit",
            style: Theme.of(context).textTheme.labelMedium!,
            textAlign: TextAlign.start,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        TextFormField(
          minLines: null,
          controller: _descriptionController,
          keyboardType: TextInputType.multiline,
          maxLines: 4,
        ),
      ],
    );
  }
}
