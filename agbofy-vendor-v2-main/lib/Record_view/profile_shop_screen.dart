import 'dart:io';

import 'package:agbofy_merchant_app/components/shared/empty_widget.dart';
import 'package:dio/dio.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:simple_grid/simple_grid.dart';

import '../../components/shared/modals.dart';
import '../../components/widgets/toggle_action_button.dart';
import '../../core/constants.dart';
import '../../core/params/CreateShopParams.dart';
import '../../core/state_manager/bloc/manage_shop_bloc.dart';
import '../../core/utils.dart';
import '../core/app_init.dart';
import '../core/models/Shop.dart';

class Dropdwon {
  final String label;
  final String code;

  Dropdwon({required this.label, required this.code});
}

class ProfileShopScreen extends StatefulWidget {
  const ProfileShopScreen({super.key});

  @override
  State<ProfileShopScreen> createState() => _ProfileShopScreenState();
}

class _ProfileShopScreenState extends State<ProfileShopScreen> {
  TextEditingController _nameController = TextEditingController();
  TextEditingController _emailController = TextEditingController();
  TextEditingController _phoneController = TextEditingController();
  TextEditingController _domaineController = TextEditingController();
  TextEditingController _descriptionController = TextEditingController();
  TextEditingController _copyrightController = TextEditingController();
  Dropdwon? currencySelected;
  Dropdwon? languageSelected;
  final List<Dropdwon> _languageItems = [
    Dropdwon(label: "Français", code: "fr"),
    Dropdwon(label: "Anglais", code: "en")
  ];
  final List<Dropdwon> _currencyItems = [
    Dropdwon(code: "XOF", label: "XOF"),
    Dropdwon(code: "EUR", label: "EUR"),
    Dropdwon(code: "USD", label: "USD"),
  ];

  final double circleAvatarRadiusColor = 8;

  MultipartFile? multipartFileBrand;
  MultipartFile? multipartFileSplash;
  MultipartFile? multipartFileFavicon;

  XFile? brandImage;
  XFile? splashImage;
  XFile? faviconImage;

  Color splashColorText = Colors.black26;
  Color splashColorSurfaceText = secondaryColor;

  // Light
  Color lightPrimaryColorText = blackColor;
  Color lightPrimaryColorSurface = primaryColor;

  Color lightSecondaryColorText = Colors.black26;
  Color lightSecondaryColorSurface = secondaryColor;

  Color lightTernaryColorText = Colors.white;
  Color lightTernaryColorSurface = Colors.black;

  Color lightErrorColorText = Colors.white;
  Color lightErrorColorSurface = Colors.red;

  // Dark
  Color darkPrimaryColorText = blackColor;
  Color darkPrimaryColorSurface = Colors.white;
  Color darkSecondaryColorText = Colors.black54;
  Color darkSecondaryColorSurface = Colors.black54;
  Color darkTernaryColorText = Colors.black54;
  Color darkTernaryColorSurface = Colors.black54;
  Color darkErrorColorText = Colors.white;
  Color darkErrorColorSurface = Colors.red;

  bool isLoading = false;

  Size get size => MediaQuery.of(context).size;

  @override
  void initState() {
    currencySelected = _currencyItems.first;
    languageSelected = _languageItems.first;
    super.initState();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _domaineController.dispose();
    _descriptionController.dispose();
    _copyrightController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ManageShopBloc, ManageShopState>(
      listener: (context, state) {
        setState(() {
          isLoading = state is ShopLoading;
        });
        if(state is UpdateShopSuccess){
            scaffoldMessenger(context, state.message, color: Colors.green);
        }
      },
      child: ValueListenableBuilder<Box<Shop>>(
          valueListenable: AppInit.hiveProfileShopBox.listenable(),
          builder: (BuildContext context, box, Widget? child) {
            Shop? shop = box.get("$storageKey$storageShopSuffix");

            if (shop == null) {
              return EmptyWidget(
                emptyText: "Vous n'avez pas encore creer votre shop",
                loading: false,
              );
            }
            initializeShop(shop);
            return Center(
              child: SingleChildScrollView(
                child: SizedBox(
                  width: MediaQuery.of(context).size.width,
                  child: Column(
                    children: [
                      SpGrid(
                        runSpacing: 10,
                        spacing: 10,
                        alignment: WrapAlignment.center,
                        children: [
                          SpGridItem(
                            xs: 12,
                            sm: 12,
                            md: 8,
                            order: const SpOrder(xs: 1, sm: 2, md: 1),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: MediaQuery.of(context).size.width,
                                  // height: height/3,
                                  margin: const EdgeInsets.only(top: 10),
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 20),
                                  decoration: const BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.all(
                                          Radius.circular(14))),
                                  child: SpGrid(
                                    runSpacing: 20,
                                    spacing: 20,
                                    children: [
                                      SpGridItem(
                                        child: Text(
                                          "Informations principal",
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleMedium!
                                              .copyWith(
                                                  fontWeight: FontWeight.bold),
                                        ),
                                      ),
                                      SpGridItem(
                                        xs: 12,
                                        sm: 12,
                                        md: 4,
                                        lg: 4,
                                        order: const SpOrder(
                                            lg: 0, md: 0, sm: 0, xs: 0),
                                        child: GestureDetector(
                                          onTap: () async {
                                            XFile? image =
                                                await Modals.getImage(
                                                    context, FROM_GALLERY);
                                            if (image == null) {
                                              return;
                                            }
                                            brandImage = image;
                                            multipartFileBrand =
                                                await MultipartFile.fromFile(
                                                    image.path);

                                            setState(() {});
                                          },
                                          child: DottedBorder(
                                            radius: const Radius.circular(6),
                                            dashPattern: [6, 6],
                                            color: primaryColor,
                                            strokeWidth: 1.0,
                                            borderType: BorderType.RRect,
                                            child: SizedBox(
                                              height: size.height / 5,
                                              child: Center(
                                                child: Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  children: [
                                                    _buildImage(
                                                      image: brandImage,
                                                      networkImage:
                                                          shop.networkImageShop,
                                                      heightSvgPicture: 80,
                                                      widthSvgPicture: 80,
                                                    ),
                                                    const SizedBox(height: 10),
                                                    Text(
                                                      "Charger une image",
                                                      style: Theme.of(context)
                                                          .textTheme
                                                          .labelLarge!
                                                          .copyWith(
                                                            color: primaryColor,
                                                            fontWeight:
                                                                FontWeight.w700,
                                                          ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      SpGridItem(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Nom",
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .labelMedium!
                                                  .copyWith(
                                                      fontWeight:
                                                          FontWeight.bold),
                                            ),
                                            const SizedBox(height: 10),
                                            TextFormField(
                                              controller: _nameController,
                                              validator: (value) {
                                                if (value == null ||
                                                    value.isEmpty) {
                                                  return "Veuillez entrer le nom de la boutiqu";
                                                }
                                                return null;
                                              },
                                              keyboardType: TextInputType.text,
                                              decoration:
                                                  const InputDecoration(),
                                            ),
                                          ],
                                        ),
                                      ),
                                      SpGridItem(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Email",
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .labelMedium!
                                                  .copyWith(
                                                      fontWeight:
                                                          FontWeight.bold),
                                            ),
                                            const SizedBox(height: 10),
                                            TextFormField(
                                              controller: _emailController,
                                              keyboardType:
                                                  TextInputType.emailAddress,
                                            ),
                                          ],
                                        ),
                                      ),
                                      SpGridItem(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Contact",
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .labelMedium!
                                                  .copyWith(
                                                      fontWeight:
                                                          FontWeight.bold),
                                            ),
                                            const SizedBox(height: 10),
                                            TextFormField(
                                              controller: _phoneController,
                                              keyboardType: TextInputType.phone,
                                            ),
                                          ],
                                        ),
                                      ),
                                      SpGridItem(
                                        xs: 12,
                                        sm: 12,
                                        md: 6,
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.stretch,
                                          children: [
                                            Text(
                                              "Langue de la boutique",
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .labelMedium!
                                                  .copyWith(
                                                      fontWeight:
                                                          FontWeight.bold),
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                            const SizedBox(height: 10),
                                            Container(
                                              height: 40,
                                              width: size.width,
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 20,
                                                      vertical: 10),
                                              decoration: BoxDecoration(
                                                border: Border.all(
                                                    color: Colors.black12),
                                                color: secondaryColor,
                                                borderRadius:
                                                    const BorderRadius.all(
                                                        Radius.circular(14)),
                                              ),
                                              child:
                                                  DropdownButtonHideUnderline(
                                                child: DropdownButton<Dropdwon>(
                                                  value: languageSelected,
                                                  onChanged:
                                                      (Dropdwon? newValue) {
                                                    setState(() {
                                                      languageSelected =
                                                          newValue;
                                                    });
                                                  },
                                                  icon: SvgPicture.asset(
                                                      "assets/images/Arrow-Down2.svg",
                                                      width: 16),
                                                  items: _languageItems
                                                      .map((Dropdwon? value) {
                                                    return DropdownMenuItem<
                                                        Dropdwon>(
                                                      value: value,
                                                      child: Text(
                                                        "${value?.label}",
                                                        style: Theme.of(context)
                                                            .textTheme
                                                            .labelMedium!
                                                            .copyWith(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold),
                                                      ),
                                                    );
                                                  }).toList(),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      SpGridItem(
                                        xs: 12,
                                        sm: 12,
                                        md: 6,
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.stretch,
                                          children: [
                                            Text(
                                              "Monnaie de la boutique",
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .labelMedium!
                                                  .copyWith(
                                                      fontWeight:
                                                          FontWeight.bold),
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                            const SizedBox(height: 10),
                                            Container(
                                              height: 40,
                                              width: size.width,
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 20,
                                                      vertical: 10),
                                              decoration: BoxDecoration(
                                                border: Border.all(
                                                    color: Colors.black12),
                                                color: secondaryColor,
                                                borderRadius:
                                                    const BorderRadius.all(
                                                        Radius.circular(14)),
                                              ),
                                              child:
                                                  DropdownButtonHideUnderline(
                                                child: DropdownButton<Dropdwon>(
                                                  value: currencySelected,
                                                  // Élément sélectionné initialement (si applicable)
                                                  onChanged:
                                                      (Dropdwon? newValue) {
                                                    setState(() {
                                                      currencySelected =
                                                          newValue;
                                                    });
                                                  },
                                                  icon: SvgPicture.asset(
                                                    "assets/images/Arrow-Down2.svg",
                                                    width: 16,
                                                  ),
                                                  items: _currencyItems
                                                      .map((Dropdwon value) {
                                                    return DropdownMenuItem<
                                                        Dropdwon>(
                                                      value: value,
                                                      child: Text(
                                                        value.label,
                                                        style: Theme.of(context)
                                                            .textTheme
                                                            .labelMedium!
                                                            .copyWith(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold),
                                                      ),
                                                    );
                                                  }).toList(),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      SpGridItem(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Description",
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .labelMedium!
                                                  .copyWith(
                                                      fontWeight:
                                                          FontWeight.bold),
                                            ),
                                            const SizedBox(height: 10),
                                            TextFormField(
                                              controller:
                                                  _descriptionController,
                                              keyboardType: TextInputType.text,
                                              maxLines: 5,
                                              maxLength: 250,
                                              decoration: const InputDecoration(
                                                border: InputBorder.none,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      SpGridItem(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Copyright",
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .labelMedium!
                                                  .copyWith(
                                                      fontWeight:
                                                          FontWeight.bold),
                                            ),
                                            const SizedBox(height: 10),
                                            TextFormField(
                                              controller: _copyrightController,
                                              keyboardType: TextInputType.text,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SpGridItem(
                            xs: 12,
                            sm: 12,
                            md: 4,
                            order: const SpOrder(xs: 2),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 30, vertical: 20),
                              decoration: const BoxDecoration(
                                  color: Colors.white,
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(10))),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Apparence de la Boutique",
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium!
                                        .copyWith(fontWeight: FontWeight.bold),
                                  ),
                                  const SizedBox(height: 20),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Expanded(
                                          child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Text(
                                            "Favicon",
                                            style: Theme.of(context)
                                                .textTheme
                                                .labelMedium!
                                                .copyWith(
                                                    fontWeight:
                                                        FontWeight.bold),
                                          ),
                                          const SizedBox(height: 10),
                                          Container(
                                            padding: const EdgeInsets.all(4.0),
                                            child: GestureDetector(
                                              onTap: () async {
                                                XFile? image =
                                                    await Modals.getImage(
                                                        context, FROM_GALLERY);
                                                if (image == null) {
                                                  return;
                                                }
                                                faviconImage = image;
                                                multipartFileFavicon =
                                                    await MultipartFile
                                                        .fromFile(image.path);

                                                setState(() {});
                                              },
                                              child: DottedBorder(
                                                radius:
                                                    const Radius.circular(6),
                                                dashPattern: [6, 6],
                                                color: primaryColor,
                                                strokeWidth: 1.0,
                                                borderType: BorderType.RRect,
                                                child: _buildImage(
                                                  image: faviconImage,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      )),
                                      Expanded(
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Text(
                                              "Écran de démarrage",
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .labelMedium!
                                                  .copyWith(
                                                      fontWeight:
                                                          FontWeight.bold),
                                            ),
                                            const SizedBox(height: 10),
                                            Container(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: GestureDetector(
                                                onTap: () async {
                                                  XFile? image =
                                                      await Modals.getImage(
                                                          context,
                                                          FROM_GALLERY);
                                                  if (image == null) {
                                                    return;
                                                  }
                                                  splashImage = image;
                                                  multipartFileSplash =
                                                      await MultipartFile
                                                          .fromFile(image.path);

                                                  setState(() {});
                                                },
                                                child: DottedBorder(
                                                    radius:
                                                        const Radius.circular(
                                                            6),
                                                    dashPattern: [6, 6],
                                                    color: primaryColor,
                                                    strokeWidth: 1.0,
                                                    borderType:
                                                        BorderType.RRect,
                                                    child: _buildImage(
                                                        image: splashImage)),
                                              ),
                                            ),
                                          ],
                                        ),
                                      )
                                    ],
                                  ),
                                  const SizedBox(height: 20),
                                  Container(
                                    margin: const EdgeInsets.only(bottom: 10),
                                    child: Text(
                                      "Couleurs de démarrage",
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelMedium!
                                          .copyWith(
                                              fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                  Container(
                                    margin: const EdgeInsets.only(
                                        left: 20, bottom: 20),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Text("Text Color",
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .labelSmall!
                                                    .copyWith(
                                                        fontWeight:
                                                            FontWeight.w400)),
                                            GestureDetector(
                                              onTap: () async {
                                                Color? color = await Modals
                                                    .openModalForColorPicker(
                                                        context,
                                                        pickerColor:
                                                            splashColorText);
                                                if (color == null) {
                                                  return;
                                                }
                                                splashColorText = color;

                                                setState(() {});
                                              },
                                              child: CircleAvatar(
                                                radius: circleAvatarRadiusColor,
                                                backgroundColor:
                                                    splashColorText,
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 10),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Text(
                                              "Surface Color",
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .labelMedium!
                                                  .copyWith(
                                                      fontWeight:
                                                          FontWeight.w400),
                                            ),
                                            GestureDetector(
                                              onTap: () async {
                                                Color? color = await Modals
                                                    .openModalForColorPicker(
                                                        context,
                                                        pickerColor:
                                                            splashColorSurfaceText);
                                                if (color == null) {
                                                  return;
                                                }
                                                splashColorSurfaceText = color;

                                                setState(() {});
                                              },
                                              child: CircleAvatar(
                                                radius: circleAvatarRadiusColor,
                                                backgroundColor:
                                                    splashColorSurfaceText,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    margin: const EdgeInsets.only(bottom: 10),
                                    child: Text(
                                      "Theme Claire",
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelMedium!,
                                    ),
                                  ),
                                  Container(
                                    margin: const EdgeInsets.only(
                                        left: 20, bottom: 20),
                                    child: Column(
                                      children: [
                                        GestureDetector(
                                          onTap: () async {
                                            Color? color = await Modals
                                                .openModalForColorPicker(
                                                    context,
                                                    pickerColor:
                                                        lightPrimaryColorText);
                                            if (color == null) {
                                              return;
                                            }
                                            lightPrimaryColorText = color;

                                            setState(() {});
                                          },
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              Text("Couleur primaire de text",
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .labelSmall!
                                                      .copyWith(
                                                          fontWeight:
                                                              FontWeight.w400)),
                                              CircleAvatar(
                                                radius: circleAvatarRadiusColor,
                                                backgroundColor:
                                                    lightPrimaryColorText,
                                              ),
                                            ],
                                          ),
                                        ),
                                        const SizedBox(height: 10),
                                        GestureDetector(
                                          onTap: () async {
                                            Color? color = await Modals
                                                .openModalForColorPicker(
                                                    context,
                                                    pickerColor:
                                                        lightPrimaryColorSurface);
                                            if (color == null) {
                                              return;
                                            }
                                            lightPrimaryColorSurface = color;

                                            setState(() {});
                                          },
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              Text(
                                                  "Couleur primaire de surface",
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .labelSmall!
                                                      .copyWith(
                                                          fontWeight:
                                                              FontWeight.w400)),
                                              CircleAvatar(
                                                radius: circleAvatarRadiusColor,
                                                backgroundColor:
                                                    lightPrimaryColorSurface,
                                              ),
                                            ],
                                          ),
                                        ),
                                        const SizedBox(height: 10),
                                        GestureDetector(
                                          onTap: () async {
                                            Color? color = await Modals
                                                .openModalForColorPicker(
                                                    context,
                                                    pickerColor:
                                                        lightSecondaryColorText);
                                            if (color == null) {
                                              return;
                                            }
                                            lightSecondaryColorText = color;

                                            setState(() {});
                                          },
                                          child: Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                "Couleur secondaire de text",
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .labelSmall!
                                                    .copyWith(
                                                        fontWeight:
                                                            FontWeight.w400),
                                              ),
                                              CircleAvatar(
                                                radius: circleAvatarRadiusColor,
                                                backgroundColor:
                                                    lightSecondaryColorText,
                                              ),
                                            ],
                                          ),
                                        ),
                                        const SizedBox(height: 10),
                                        GestureDetector(
                                          onTap: () async {
                                            Color? color = await Modals
                                                .openModalForColorPicker(
                                                    context,
                                                    pickerColor:
                                                        lightSecondaryColorSurface);
                                            if (color == null) {
                                              return;
                                            }
                                            lightSecondaryColorSurface = color;

                                            setState(() {});
                                          },
                                          child: Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                "Couleur secondaire de surface",
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .labelSmall!
                                                    .copyWith(
                                                        fontWeight:
                                                            FontWeight.w400),
                                              ),
                                              CircleAvatar(
                                                radius: circleAvatarRadiusColor,
                                                backgroundColor:
                                                    lightSecondaryColorSurface,
                                              ),
                                            ],
                                          ),
                                        ),
                                        const SizedBox(height: 10),
                                        GestureDetector(
                                          onTap: () async {
                                            Color? color = await Modals
                                                .openModalForColorPicker(
                                                    context,
                                                    pickerColor:
                                                        lightTernaryColorText);
                                            if (color == null) {
                                              return;
                                            }
                                            lightTernaryColorText = color;

                                            setState(() {});
                                          },
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              Text("Couleur terciaire de text",
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .labelSmall!
                                                      .copyWith(
                                                          fontWeight:
                                                              FontWeight.w400)),
                                              CircleAvatar(
                                                radius: circleAvatarRadiusColor,
                                                backgroundColor:
                                                    lightTernaryColorText,
                                              ),
                                            ],
                                          ),
                                        ),
                                        const SizedBox(height: 10),
                                        GestureDetector(
                                          onTap: () async {
                                            Color? color = await Modals
                                                .openModalForColorPicker(
                                                    context,
                                                    pickerColor:
                                                        lightTernaryColorSurface);
                                            if (color == null) {
                                              return;
                                            }
                                            lightTernaryColorSurface = color;

                                            setState(() {});
                                          },
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              Text(
                                                  "Couleur terciaire de surface",
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .labelSmall!
                                                      .copyWith(
                                                          fontWeight:
                                                              FontWeight.w400)),
                                              CircleAvatar(
                                                radius: circleAvatarRadiusColor,
                                                backgroundColor:
                                                    lightTernaryColorSurface,
                                              ),
                                            ],
                                          ),
                                        ),
                                        const SizedBox(height: 10),
                                        GestureDetector(
                                          onTap: () async {
                                            Color? color = await Modals
                                                .openModalForColorPicker(
                                                    context,
                                                    pickerColor:
                                                        lightErrorColorText);
                                            if (color == null) {
                                              return;
                                            }
                                            lightErrorColorText = color;

                                            setState(() {});
                                          },
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              Text("Couleur d'Erreure de text",
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .labelSmall!
                                                      .copyWith(
                                                          fontWeight:
                                                              FontWeight.w400)),
                                              CircleAvatar(
                                                radius: circleAvatarRadiusColor,
                                                backgroundColor:
                                                    lightErrorColorText,
                                              ),
                                            ],
                                          ),
                                        ),
                                        const SizedBox(height: 10),
                                        GestureDetector(
                                          onTap: () async {
                                            Color? color = await Modals
                                                .openModalForColorPicker(
                                                    context,
                                                    pickerColor:
                                                        lightErrorColorSurface);
                                            if (color == null) {
                                              return;
                                            }
                                            lightErrorColorSurface = color;

                                            setState(() {});
                                          },
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              Text(
                                                  "Couleur d'erreure de surface",
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .labelSmall!
                                                      .copyWith(
                                                          fontWeight:
                                                              FontWeight.w400)),
                                              CircleAvatar(
                                                radius: circleAvatarRadiusColor,
                                                backgroundColor:
                                                    lightErrorColorSurface,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    margin: const EdgeInsets.only(bottom: 10),
                                    child: Text(
                                      "Theme Sombre",
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelMedium!,
                                    ),
                                  ),
                                  Container(
                                    margin: const EdgeInsets.only(
                                        left: 20, bottom: 20),
                                    child: Column(
                                      children: [
                                        GestureDetector(
                                          onTap: () async {
                                            Color? color = await Modals
                                                .openModalForColorPicker(
                                                    context,
                                                    pickerColor:
                                                        darkPrimaryColorText);
                                            if (color == null) {
                                              return;
                                            }
                                            darkPrimaryColorText = color;

                                            setState(() {});
                                          },
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              Text("Couleur primaire de text",
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .labelSmall!
                                                      .copyWith(
                                                          fontWeight:
                                                              FontWeight.w400)),
                                              CircleAvatar(
                                                radius: circleAvatarRadiusColor,
                                                backgroundColor:
                                                    darkPrimaryColorText,
                                              ),
                                            ],
                                          ),
                                        ),
                                        const SizedBox(height: 10),
                                        GestureDetector(
                                          onTap: () async {
                                            Color? color = await Modals
                                                .openModalForColorPicker(
                                                    context,
                                                    pickerColor:
                                                        darkPrimaryColorSurface);
                                            if (color == null) {
                                              return;
                                            }
                                            darkPrimaryColorSurface = color;

                                            setState(() {});
                                          },
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              Text(
                                                  "Couleur primaire de surface",
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .labelSmall!
                                                      .copyWith(
                                                          fontWeight:
                                                              FontWeight.w400)),
                                              CircleAvatar(
                                                radius: circleAvatarRadiusColor,
                                                backgroundColor:
                                                    darkPrimaryColorSurface,
                                              ),
                                            ],
                                          ),
                                        ),
                                        const SizedBox(height: 10),
                                        GestureDetector(
                                          onTap: () async {
                                            Color? color = await Modals
                                                .openModalForColorPicker(
                                                    context,
                                                    pickerColor:
                                                        darkSecondaryColorText);
                                            if (color == null) {
                                              return;
                                            }
                                            darkSecondaryColorText = color;

                                            setState(() {});
                                          },
                                          child: Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                "Couleur secondaire de text",
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .labelSmall!
                                                    .copyWith(
                                                        fontWeight:
                                                            FontWeight.w400),
                                              ),
                                              CircleAvatar(
                                                radius: circleAvatarRadiusColor,
                                                backgroundColor:
                                                    darkSecondaryColorText,
                                              ),
                                            ],
                                          ),
                                        ),
                                        const SizedBox(height: 10),
                                        GestureDetector(
                                          onTap: () async {
                                            Color? color = await Modals
                                                .openModalForColorPicker(
                                                    context,
                                                    pickerColor:
                                                        darkSecondaryColorSurface);
                                            if (color == null) {
                                              return;
                                            }
                                            darkSecondaryColorSurface = color;

                                            setState(() {});
                                          },
                                          child: Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                "Couleur secondaire de surface",
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .labelSmall!
                                                    .copyWith(
                                                        fontWeight:
                                                            FontWeight.w400),
                                              ),
                                              CircleAvatar(
                                                radius: circleAvatarRadiusColor,
                                                backgroundColor:
                                                    darkSecondaryColorSurface,
                                              ),
                                            ],
                                          ),
                                        ),
                                        const SizedBox(height: 10),
                                        GestureDetector(
                                          onTap: () async {
                                            Color? color = await Modals
                                                .openModalForColorPicker(
                                                    context,
                                                    pickerColor:
                                                        darkTernaryColorText);
                                            if (color == null) {
                                              return;
                                            }
                                            darkTernaryColorText = color;

                                            setState(() {});
                                          },
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              Text("Couleur terciaire de text",
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .labelSmall!
                                                      .copyWith(
                                                          fontWeight:
                                                              FontWeight.w400)),
                                              CircleAvatar(
                                                radius: circleAvatarRadiusColor,
                                                backgroundColor:
                                                    darkTernaryColorText,
                                              ),
                                            ],
                                          ),
                                        ),
                                        const SizedBox(height: 10),
                                        GestureDetector(
                                          onTap: () async {
                                            Color? color = await Modals
                                                .openModalForColorPicker(
                                                    context,
                                                    pickerColor:
                                                        darkTernaryColorSurface);
                                            if (color == null) {
                                              return;
                                            }
                                            darkTernaryColorSurface = color;

                                            setState(() {});
                                          },
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              Text(
                                                  "Couleur terciaire de surface",
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .labelSmall!
                                                      .copyWith(
                                                          fontWeight:
                                                              FontWeight.w400)),
                                              CircleAvatar(
                                                radius: circleAvatarRadiusColor,
                                                backgroundColor:
                                                    darkTernaryColorSurface,
                                              ),
                                            ],
                                          ),
                                        ),
                                        const SizedBox(height: 10),
                                        GestureDetector(
                                          onTap: () async {
                                            Color? color = await Modals
                                                .openModalForColorPicker(
                                                    context,
                                                    pickerColor:
                                                        darkErrorColorText);
                                            if (color == null) {
                                              return;
                                            }
                                            darkErrorColorText = color;

                                            setState(() {});
                                          },
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              Text("Couleur d'Erreure de text",
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .labelSmall!
                                                      .copyWith(
                                                          fontWeight:
                                                              FontWeight.w400)),
                                              CircleAvatar(
                                                radius: circleAvatarRadiusColor,
                                                backgroundColor:
                                                    darkErrorColorText,
                                              ),
                                            ],
                                          ),
                                        ),
                                        const SizedBox(height: 10),
                                        GestureDetector(
                                          onTap: () async {
                                            Color? color = await Modals
                                                .openModalForColorPicker(
                                                    context,
                                                    pickerColor:
                                                        darkErrorColorSurface);
                                            if (color == null) {
                                              return;
                                            }
                                            darkErrorColorSurface = color;

                                            setState(() {});
                                          },
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              Text(
                                                  "Couleur d'erreure de surface",
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .labelSmall!
                                                      .copyWith(
                                                          fontWeight:
                                                              FontWeight.w400)),
                                              CircleAvatar(
                                                radius: circleAvatarRadiusColor,
                                                backgroundColor:
                                                    darkErrorColorSurface,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: SIZE),
                      Align(
                        alignment: Alignment.center,
                        child: ToggleActionButton(
                          loading: isLoading,
                          labelValidation: "Modifier",
                          labelCancel: "Retour",
                          onCancel: () {
                            Navigator.pop(context);
                          },
                          onValidate: () {
                            if (_nameController.text.isEmpty) {
                              scaffoldMessenger(context,
                                  "Le nom de la boutique est obligatoire");
                              return;
                            }
                            if (_phoneController.text.isEmpty) {
                              scaffoldMessenger(context,
                                  "Le contact de la boutique est obligatoire");
                              return;
                            }
                            if (_descriptionController.text.isEmpty) {
                              scaffoldMessenger(context,
                                  "Une description de la boutique est obligatoire");
                              return;
                            }
                            BlocProvider.of<ManageShopBloc>(context).add(
                              UpdateShopEvent(
                                id: shop.id!,
                                data: CreateShopParams(
                                  name: _nameController.text,
                                  about: _descriptionController.text,
                                  copyRightText: _copyrightController.text,
                                  email: _emailController.text,
                                  phone: _phoneController.text,
                                  logoImage: multipartFileBrand,
                                  faviconImage: multipartFileFavicon,
                                  splashScreenImage: multipartFileSplash,
                                  currency: currencySelected!.code,
                                  splashColorSurface:
                                      splashColorSurfaceText.toHex(),
                                  splashColorText: splashColorText.toHex(),
                                  darkPrimaryColorSurface:
                                      darkPrimaryColorSurface.toHex(),
                                  darkSecondaryColorSurface:
                                      darkSecondaryColorSurface.toHex(),
                                  darkTernaryColorSurface:
                                      darkTernaryColorSurface.toHex(),
                                  darkErrorColorSurface:
                                      darkErrorColorSurface.toHex(),
                                  darkTernaryColorText:
                                      darkTernaryColorText.toHex(),
                                  darkErrorColorText:
                                      darkErrorColorText.toHex(),
                                  darkPrimaryColorText:
                                      darkPrimaryColorText.toHex(),
                                  darkSecondaryColorText:
                                      darkSecondaryColorText.toHex(),
                                  lightPrimaryColorText:
                                      lightPrimaryColorText.toHex(),
                                  lightSecondaryColorText:
                                      lightSecondaryColorText.toHex(),
                                  lightPrimaryColorSurface:
                                      darkPrimaryColorSurface.toHex(),
                                  lightSecondaryColorSurface:
                                      darkSecondaryColorSurface.toHex(),
                                  lightTernaryColorSurface:
                                      darkTernaryColorSurface.toHex(),
                                  lightErrorColorSurface:
                                      darkErrorColorSurface.toHex(),
                                  lightTernaryColorText:
                                      darkTernaryColorText.toHex(),
                                  lightErrorColorText:
                                      darkErrorColorText.toHex(),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      SizedBox(height: SIZE),
                    ],
                  ),
                ),
              ),
            );
          }),
    );
  }

  CircleAvatar _buildImage({
    XFile? image,
    Image? networkImage,
    double? radius,
    double? width,
    double? height,
    double? widthSvgPicture,
    double? heightSvgPicture,
  }) {
    return CircleAvatar(
      radius: radius ?? 45,
      backgroundColor: Colors.transparent,
      child: networkImage ??
          (image == null
              ? SvgPicture.asset(
                  "assets/images/Image.svg",
                  width: widthSvgPicture ?? 40,
                  height: heightSvgPicture ?? 40,
                )
              : Image.file(
                  File(image!.path),
                  fit: BoxFit.cover,
                  width: width ?? 80,
                  height: height ?? 80,
                )),
    );
  }

  _selectColorPicker(
      {required Color pickerColor,
      required TextEditingController controller}) async {
    return await Modals.openModalForColorPicker(context,
        pickerColor: pickerColor);
  }

  void initializeShop(Shop shop) {
    _nameController = TextEditingController(text: shop.name?.lang ?? "");
    _emailController = TextEditingController(text: shop.name?.lang ?? "");
    _phoneController = TextEditingController(text: shop.name?.lang ?? "");
    _domaineController = TextEditingController(text: shop.name?.lang ?? "");
    _descriptionController = TextEditingController(text: shop.name?.lang ?? "");
    _copyrightController = TextEditingController(text: shop.name?.lang ?? "");
    currencySelected = _currencyItems.firstWhere(
        (element) => element == shop.currency,
        orElse: () => _currencyItems.first);
    languageSelected = _languageItems.firstWhere(
        (element) => element == shop.currency,
        orElse: () => _languageItems.first);

    splashColorText =
        HexColor.fromHex(shop.splash?.text ?? Colors.black26.toHex());
    splashColorSurfaceText =
        HexColor.fromHex(shop.splash?.surface ?? secondaryColor.toHex());

    // Light
    lightPrimaryColorText =
        HexColor.fromHex(shop.lightTheme?.primary?.text ?? blackColor.toHex());
    lightPrimaryColorSurface = HexColor.fromHex(
        shop.lightTheme?.primary?.surface ?? primaryColor.toHex());

    lightSecondaryColorText = HexColor.fromHex(
        shop.lightTheme?.secondary?.surface ?? Colors.black26.toHex());
    lightSecondaryColorSurface = HexColor.fromHex(
        shop.lightTheme?.secondary?.surface ?? secondaryColor.toHex());

    lightTernaryColorText = HexColor.fromHex(
        shop.lightTheme?.ternary?.surface ?? Colors.white.toHex());
    lightTernaryColorSurface = HexColor.fromHex(
        shop.lightTheme?.ternary?.surface ?? Colors.black.toHex());

    lightErrorColorText = HexColor.fromHex(
        shop.lightTheme?.error?.surface ?? Colors.white.toHex());
    lightErrorColorSurface =
        HexColor.fromHex(shop.lightTheme?.error?.surface ?? Colors.red.toHex());

    // Dark
    darkPrimaryColorText = HexColor.fromHex(
        shop.darkTheme?.secondary?.surface ?? blackColor.toHex());
    darkPrimaryColorSurface = HexColor.fromHex(
        shop.darkTheme?.secondary?.surface ?? Colors.white.toHex());
    darkSecondaryColorText = HexColor.fromHex(
        shop.darkTheme?.secondary?.surface ?? Colors.black54.toHex());
    darkSecondaryColorSurface = HexColor.fromHex(
        shop.darkTheme?.secondary?.surface ?? Colors.black54.toHex());
    darkTernaryColorText = HexColor.fromHex(
        shop.darkTheme?.secondary?.surface ?? Colors.black54.toHex());
    darkTernaryColorSurface = HexColor.fromHex(
        shop.darkTheme?.secondary?.surface ?? Colors.black54.toHex());
    darkErrorColorText = HexColor.fromHex(
        shop.darkTheme?.secondary?.surface ?? Colors.white.toHex());
    darkErrorColorSurface = HexColor.fromHex(
        shop.darkTheme?.secondary?.surface ?? Colors.red.toHex());
  }
}
