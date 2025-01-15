import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:simple_grid/simple_grid.dart';

import '../../core/constants.dart';

class FormSettingsWidget extends StatefulWidget {
  const FormSettingsWidget({
    super.key,
    required this.height,
    required this.width,
  });

  final double height;
  final double width;

  @override
  State<FormSettingsWidget> createState() => _FormSettingsWidgetState();
}

class _FormSettingsWidgetState extends State<FormSettingsWidget> {
  @override
  void dispose() {
    _nameController.dispose();
    _domaineController.dispose();
    _descriptionController.dispose();
    _copyrightController.dispose();
    super.dispose();
  }

  TextEditingController _nameController = TextEditingController();
  TextEditingController _domaineController = TextEditingController();
  TextEditingController _descriptionController = TextEditingController();
  TextEditingController _copyrightController = TextEditingController();
  String? _deviseSelectedItem;
  String? _langSelectedItem;
  final List<String> _dropdownItems = [
    'Français',
    'Anglais',
  ];
  final List<String> _dropdownDevise = [
    'XOF',
    'FCFA',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      // height: height/3,
      margin: const EdgeInsets.only(top: 10, bottom: 50),
      padding: const EdgeInsets.symmetric(vertical: 20),
      decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.all(Radius.circular(14))),
      child: SpGrid(
        runSpacing: 30,
        spacing: 20,
        children: [
          SpGridItem(
              child: Text(
            "SplashScreen",
            style: Theme.of(context)
                .textTheme
                .labelMedium!
                .copyWith(fontWeight: FontWeight.bold),
          )),
          SpGridItem(
            xs: 12,
            sm: 12,
            md: 4,
            lg: 4,
            order: const SpOrder(lg: 0, md: 0, sm: 0, xs: 0),
            child: DottedBorder(
              radius: const Radius.circular(6),
              dashPattern: [6, 6],
              color: primaryColor,
              strokeWidth: 1.0,
              borderType: BorderType.RRect,
              child: Container(
                height: widget.height / 5,
                child: Center(
                  child: Column(
                    mainAxisAlignment:
                        MainAxisAlignment.center, // Centrer verticalement
                    crossAxisAlignment:
                        CrossAxisAlignment.center, // Centrer horizontalement
                    children: [
                      CircleAvatar(
                        child: Image.asset("assets/images/image1.png"),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Text(
                        "AGBOFY",
                        style: Theme.of(context).textTheme.labelLarge!.copyWith(
                              color: primaryColor,
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          SpGridItem(
            xs: 12,
            sm: 12,
            md: 8,
            lg: 8,
            order: const SpOrder(lg: 0, md: 0, sm: 1, xs: 1),
            child: Container(
              height: widget.height / 5,
              // margin: const EdgeInsets.only(left: 30),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Text Color",
                      style: Theme.of(context)
                          .textTheme
                          .labelMedium!
                          .copyWith(fontWeight: FontWeight.w400)),
                  Row(
                    children: [
                      Container(
                        margin: const EdgeInsets.only(right: 20),
                        height: 30,
                        width: 30,
                        decoration: const BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(50)),
                          color: Color.fromARGB(255, 255, 124, 65),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 6)
                              .copyWith(left: 10),
                          decoration: BoxDecoration(
                              border: Border.all(color: Colors.black12),
                              color: secondaryColor,
                              borderRadius:
                                  const BorderRadius.all(Radius.circular(10))),
                          child: const Text("#1126h84"),
                        ),
                      ),
                    ],
                  ),
                  Text(
                    "Surface Color",
                    style: Theme.of(context)
                        .textTheme
                        .labelMedium!
                        .copyWith(fontWeight: FontWeight.w400),
                  ),
                  Row(
                    children: [
                      Container(
                        margin: const EdgeInsets.only(right: 20),
                        height: 30,
                        width: 30,
                        decoration: const BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(50)),
                          color: Colors.black,
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 6)
                              .copyWith(left: 10),
                          decoration: BoxDecoration(
                              border: Border.all(color: Colors.black12),
                              color: secondaryColor,
                              borderRadius:
                                  const BorderRadius.all(Radius.circular(10))),
                          child: const Text("#006h84"),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          SpGridItem(
            padding: EdgeInsets.only(top: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Copyright",
                  style: Theme.of(context)
                      .textTheme
                      .labelMedium!
                      .copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: _copyrightController,
                  // maxLength: 250,
                  keyboardType: TextInputType.text,
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    hintText: "(c) Neiba Technoogies 2023",
                  ),
                  onChanged: (value) {
                    setState(() {
                      // Mise à jour de l'état à chaque modification du texte
                    });
                  },
                ),
              ],
            ),
          ),
          SpGridItem(
            xs: 12,
            sm: 12,
            md: 6,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  "Langue de la boutique",
                  style: Theme.of(context)
                      .textTheme
                      .labelMedium!
                      .copyWith(fontWeight: FontWeight.bold),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 10),
                Container(
                  height: 40,
                  width: widget.width,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black12),
                    color: secondaryColor,
                    borderRadius: const BorderRadius.all(Radius.circular(14)),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: _langSelectedItem,
                      // Élément sélectionné initialement (si applicable)
                      onChanged: (String? newValue) {
                        setState(() {
                          _langSelectedItem = newValue;
                        });
                      },
                      icon: SvgPicture.asset(
                        "assets/images/Arrow-Down2.svg",
                        width: 16,
                      ),
                      items: _dropdownItems.map((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(
                            value,
                            style: Theme.of(context)
                                .textTheme
                                .labelMedium!
                                .copyWith(fontWeight: FontWeight.bold),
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
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  "Monnaie de la boutique",
                  style: Theme.of(context)
                      .textTheme
                      .labelMedium!
                      .copyWith(fontWeight: FontWeight.bold),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 10),
                Container(
                  height: 40,
                  width: widget.width,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black12),
                    color: secondaryColor,
                    borderRadius: const BorderRadius.all(Radius.circular(14)),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: _deviseSelectedItem,
                      // Élément sélectionné initialement (si applicable)
                      onChanged: (String? newValue) {
                        setState(() {
                          _deviseSelectedItem = newValue;
                        });
                      },
                      icon: SvgPicture.asset(
                        "assets/images/Arrow-Down2.svg",
                        width: 16,
                      ),
                      items: _dropdownDevise.map((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(
                            value,
                            style: Theme.of(context)
                                .textTheme
                                .labelMedium!
                                .copyWith(fontWeight: FontWeight.bold),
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
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Domaine de la boutique",
                  style: Theme.of(context)
                      .textTheme
                      .labelMedium!
                      .copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: _domaineController,
                  // maxLength: 250,
                  keyboardType: TextInputType.text,
                  decoration: const InputDecoration(
                    hintText: "user -wuxvy -dwtp5",
                    border: InputBorder.none,
                  ),
                  onChanged: (value) {
                    setState(() {
                      // Mise à jour de l'état à chaque modification du texte
                    });
                  },
                ),
              ],
            ),
          ),
          SpGridItem(
              child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Nom",
                style: Theme.of(context)
                    .textTheme
                    .labelMedium!
                    .copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(
                height: 10,
              ),
              TextFormField(
                controller: _nameController,
                // maxLength: 250,
                keyboardType: TextInputType.text,
                decoration: const InputDecoration(
                  hintText: "Eric Kazer",
                  border: InputBorder.none,
                ),
                onChanged: (value) {
                  setState(() {
                    // Mise à jour de l'état à chaque modification du texte
                  });
                },
              ),
            ],
          )),
          SpGridItem(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Description",
                  style: Theme.of(context)
                      .textTheme
                      .labelMedium!
                      .copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: _descriptionController,
                  keyboardType: TextInputType.text,
                  maxLines: 5,
                  maxLength: 250,
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    hintText: "Description....",
                  ),
                  onChanged: (value) {
                    setState(() {
                      // Mise à jour de l'état à chaque modification du texte
                    });
                  },
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
