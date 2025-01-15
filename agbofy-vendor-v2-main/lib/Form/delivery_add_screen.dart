import 'dart:io';

import 'package:agbofy_merchant_app/core/params/CreateDeliveryManParams.dart';
import 'package:agbofy_merchant_app/core/state_manager/bloc/delivery_man_bloc.dart';
import 'package:dio/dio.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:simple_grid/simple_grid.dart';

import '../components/shared/dropdown_custom.dart';
import '../components/shared/modals.dart';
import '../components/top_bar_add.dart';
import '../components/widgets/toggle_action_button.dart';
import '../core/constants.dart';
import '../core/utils.dart';

class Gender {
  final String label;
  final String code;

  Gender({required this.label, required this.code});
}

class DeliveryAddScreen extends StatefulWidget {
  const DeliveryAddScreen({super.key});

  @override
  State<DeliveryAddScreen> createState() => _DeliveryAddScreenState();
}

class _DeliveryAddScreenState extends State<DeliveryAddScreen> {
  bool isLoading = false;

  Gender? _gender;

  @override
  void dispose() {
    _emailController.dispose();
    _nameController.dispose();
    _prenomsController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  final genderItems = [
    Gender(label: 'Homme', code: "MALE"),
    Gender(label: 'Femme', code: "FEMALE"),
  ];
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _prenomsController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  XFile? _selectedImage;
  MultipartFile? selectedImageMultipart;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  Size get size => MediaQuery.of(context).size;

  @override
  Widget build(BuildContext context) {
    return BlocListener<DeliveryManBloc, DeliveryManState>(
      listener: (context, state) {
        setState(() {
          isLoading = state is DeliveryManLoading;
        });
        if (state is DeliveryManSuccess) {
          scaffoldMessenger(context, state.message, color: Colors.green);
          Navigator.pop(context);
        }
        if (state is DeliveryManError) {
          scaffoldMessenger(context, state.message, color: Colors.red);
        }
      },
      child: Container(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const TopBarAdd(),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 10)
                    .copyWith(bottom: SIZE),
                padding: EdgeInsets.all(SIZE),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: boxShadowSM,
                  borderRadius: const BorderRadius.all(
                    Radius.circular(14),
                  ),
                ),
                child: Form(
                  key: _formKey,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  child: SpGrid(
                    runSpacing: 20,
                    spacing: 10,
                    alignment: WrapAlignment.spaceBetween,
                    children: [
                      SpGridItem(
                        sm: 12,
                        xs: 12,
                        child: Column(
                          children: [
                            Container(
                              alignment: Alignment.centerLeft,
                              padding: const EdgeInsets.only(bottom: 10),
                              child: Text(
                                "Photo du livreur",
                                style: Theme.of(context).textTheme.labelMedium!,
                                textAlign: TextAlign.center,
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            Container(
                              alignment: Alignment.centerLeft,
                              margin: const EdgeInsets.only(bottom: 20),
                              child: GestureDetector(
                                onTap: () async {
                                  XFile? selectedImage = await Modals.getImage(
                                      context, FROM_GALLERY);
                                  if (selectedImage != null) {
                                    selectedImageMultipart =
                                        await MultipartFile.fromFile(
                                            selectedImage.path);
                                    _selectedImage = selectedImage;
                                    setState(() {});
                                  }
                                },
                                child: DottedBorder(
                                  radius: const Radius.circular(6),
                                  dashPattern: const [6, 6],
                                  color: primaryColor,
                                  strokeWidth: 1.0,
                                  borderType: BorderType.RRect,
                                  child: Padding(
                                    padding: EdgeInsets.all(20),
                                    child: _selectedImage != null
                                        ? Image.file(
                                            File(_selectedImage!.path),
                                            width: 80,
                                            height: 80,
                                          )
                                        : SvgPicture.asset(
                                            "assets/images/Image.svg",
                                            width: 80,
                                            height: 80,
                                            color: primaryColor,
                                          ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SpGridItem(
                        sm: 6,
                        xs: 12,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(
                              "Nom",
                              style: Theme.of(context).textTheme.labelMedium!,
                            ),
                            Container(
                              margin: const EdgeInsets.only(top: 10),
                              child: TextFormField(
                                controller: _nameController,
                                decoration: const InputDecoration(
                                  hintText: "Nom du livreur",
                                ),
                                keyboardType: TextInputType.text,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return "Veuillez saisir un nom";
                                  }
                                  return null;
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                      SpGridItem(
                        sm: 6,
                        xs: 12,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(
                              "Prénom(s)",
                              style: Theme.of(context).textTheme.labelMedium!,
                            ),
                            Container(
                                margin: const EdgeInsets.only(top: 10),
                                child: TextFormField(
                                  controller: _prenomsController,
                                  keyboardType: TextInputType.text,
                                  decoration: const InputDecoration(
                                    hintText: "Prénom du livreur",
                                  ),
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return "Veuillez saisir un prenom";
                                    }
                                    return null;
                                  },
                                )),
                          ],
                        ),
                      ),
                      SpGridItem(
                        sm: 6,
                        xs: 12,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(
                              "Téléphone",
                              style: Theme.of(context).textTheme.labelMedium!,
                            ),
                            Container(
                              margin: const EdgeInsets.only(top: 10),
                              child: TextFormField(
                                decoration: const InputDecoration(
                                  hintText: "Contact du livreur",
                                ),
                                controller: _phoneController,
                                keyboardType: TextInputType.number,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return "Veuillez Saisir un numero de téléphone";
                                  }
                                  return null;
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                      SpGridItem(
                        sm: 6,
                        xs: 12,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(
                              "Email",
                              style: Theme.of(context).textTheme.labelMedium!,
                            ),
                            Container(
                              margin: const EdgeInsets.only(top: 10),
                              child: TextFormField(
                                decoration: const InputDecoration(
                                  hintText: "Email du livreur",
                                ),
                                controller: _emailController,
                                keyboardType: TextInputType.emailAddress,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SpGridItem(
                        sm: 6,
                        xs: 12,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(
                              "Genre",
                              style: Theme.of(context).textTheme.labelMedium!,
                            ),
                            DropdownCustom(
                              hint: "Choix du genre du livreur",
                              isLoading: isLoading,
                              onChanged: (value) {
                                _gender = value as Gender;
                                setState(() {});
                              },
                              valueSelected: _gender,
                              items: genderItems.map((Gender value) {
                                return DropdownMenuItem<Gender>(
                                  value: value,
                                  child: Text(
                                    value.label,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12),
                                  ),
                                );
                              }).toList(),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                margin: const EdgeInsets.symmetric(vertical: 10),
                child: ToggleActionButton(
                  loading: isLoading,
                  onCancel: () {
                    _nameController.clear();
                    _prenomsController.clear();
                    _phoneController.clear();
                    setState(() {
                      _selectedImage = null;
                    });
                  },
                  onValidate: () {
                    if (_formKey.currentState!.validate()) {
                      BlocProvider.of<DeliveryManBloc>(context).add(
                        SubmitCreateDeliveryManEvent(
                          data: CreateDeliveryManParams(
                            firstName: _prenomsController.text,
                            lastName: _nameController.text,
                            phone: _phoneController.text,
                            email: _emailController.text.isEmpty
                                ? null
                                : _emailController.text,
                            gender: _gender?.code ?? null,
                            avatar: selectedImageMultipart,
                          ),
                        ),
                      );
                    } else {
                      scaffoldMessenger(
                          context, "Veuillez renseigner tous les champs");
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<XFile?> getImageFromGallery() async {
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
