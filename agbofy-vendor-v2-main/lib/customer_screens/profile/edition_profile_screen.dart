import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:simple_grid/simple_grid.dart';

import '../../components/shared/AppButton.dart';
import '../../core/constants.dart';

class EditionProfileScreen extends StatefulWidget {
  const EditionProfileScreen({super.key});

  @override
  State<EditionProfileScreen> createState() => _EditionProfileScreenState();
}

class _EditionProfileScreenState extends State<EditionProfileScreen> {
  final TextEditingController _prenomController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _genderController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _contryController = TextEditingController();
  final TextEditingController _birthController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return SafeArea(
      child: Scaffold(
        backgroundColor: secondaryColor,
        body: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                margin: EdgeInsets.all(SIZE),
                decoration: const BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(20)),
                    color: Colors.white),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: const Icon(Icons.arrow_back, size: 30.0),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.only(bottom: 10),
                margin: EdgeInsets.symmetric(horizontal: SIZE)
                    .copyWith(bottom: SIZE),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.all(Radius.circular(14)),
                ),
                child: SpGrid(
                  runSpacing: 20,
                  // margin: const EdgeInsets.all(20),
                  children: [
                    SpGridItem(
                      md: 3,
                      child: Container(
                        margin: EdgeInsets.all(SIZE),
                        child: SpGrid(
                          spacing: SIZE,
                          alignment: WrapAlignment.center,
                          crossAlignment: WrapCrossAlignment.center,
                          children: [
                            SpGridItem(
                              md: 12,
                              xs: 4,
                              sm: 4,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  DottedBorder(
                                    radius: const Radius.circular(6),
                                    dashPattern: [6, 6],
                                    color: primaryColor,
                                    strokeWidth: 1.0,
                                    borderType: BorderType.Circle,
                                    child: Container(
                                      height: size.height * 0.1,
                                      width: size.height * 0.1,
                                      margin: const EdgeInsets.symmetric(
                                          vertical: 5),
                                      child: Container(
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                const BorderRadius.all(
                                                    Radius.circular(50)),
                                            border: Border.all()),
                                        child: Image.asset(
                                          "assets/images/image1.png",
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                  ),
                                  Container(
                                    width: 80,
                                    decoration: BoxDecoration(
                                        color: primaryColor,
                                        borderRadius: const BorderRadius.all(
                                            Radius.circular(14))),
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 5, horizontal: 10),
                                    margin:
                                        const EdgeInsets.symmetric(vertical: 5),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceAround,
                                      children: [
                                        const Icon(
                                          Icons.edit,
                                          size: 14,
                                          color: Colors.white,
                                        ),
                                        Text(
                                          "Editer",
                                          style: Theme.of(context)
                                              .textTheme
                                              .labelSmall!
                                              .copyWith(
                                                  fontWeight: FontWeight.bold,
                                                  color: Colors.white),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SpGridItem(
                              md: 12,
                              xs: 8,
                              sm: 8,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "Authentification",
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleLarge!
                                        .copyWith(
                                          color: Colors.black,
                                          fontWeight: FontWeight.bold,
                                        ),
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      /*Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                const EditPasswordForgotScreen()),
                                      );*/
                                    },
                                    child: Container(
                                      margin:
                                          const EdgeInsets.only(bottom: 8.0),
                                      // Ajoutez un espace de 8 pixels en bas
                                      child: const DecoratedBox(
                                        decoration: BoxDecoration(
                                          border: Border(
                                              bottom: BorderSide(
                                                  color: Colors.black,
                                                  width: 1.0)),
                                        ),
                                        child: Text(
                                          "Editer le Mot de passe",
                                          style: TextStyle(),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SpGridItem(
                      md: 9,
                      child: SpGrid(
                        runSpacing: 10,
                        spacing: SIZE,
                        children: [
                          SpGridItem(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: Text(
                              "Mon profil",
                              style: Theme.of(context)
                                  .textTheme
                                  .titleLarge!
                                  .copyWith(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold),
                            ),
                          ),
                          SpGridItem(
                              md: 6,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Nom",
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelMedium!
                                        .copyWith(fontWeight: FontWeight.w400),
                                  ),
                                  Container(
                                    margin: const EdgeInsets.all(2),
                                    child: TextFormField(
                                      controller: _nameController,
                                      keyboardType: TextInputType.text,
                                      decoration: InputDecoration(
                                        contentPadding:
                                            const EdgeInsets.all(8.0),
                                        fillColor: secondaryColor,
                                        focusedBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(14),
                                          borderSide: BorderSide(
                                              color: primaryColor, width: 1),
                                        ),
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(14),
                                          borderSide: const BorderSide(
                                              color: Colors.black12),
                                        ),
                                        hintText: "Andrew",
                                      ),
                                    ),
                                  ),
                                ],
                              )),
                          SpGridItem(
                              md: 6,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Prenom",
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelMedium!
                                        .copyWith(fontWeight: FontWeight.w400),
                                  ),
                                  Container(
                                    margin: const EdgeInsets.all(2),
                                    child: TextFormField(
                                      controller: _prenomController,
                                      keyboardType: TextInputType.text,
                                      decoration: InputDecoration(
                                        contentPadding:
                                            const EdgeInsets.all(8.0),
                                        fillColor: secondaryColor,
                                        focusedBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(14),
                                          borderSide: BorderSide(
                                              color: primaryColor, width: 1),
                                        ),
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(14),
                                          borderSide: const BorderSide(
                                              color: Colors.black12),
                                        ),
                                        hintText: "Turning",
                                      ),
                                    ),
                                  ),
                                ],
                              )),
                          SpGridItem(
                              md: 6,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Genre",
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelMedium!
                                        .copyWith(fontWeight: FontWeight.w400),
                                  ),
                                  Container(
                                    margin: const EdgeInsets.all(2),
                                    child: TextFormField(
                                      controller: _genderController,
                                      keyboardType: TextInputType.text,
                                      decoration: InputDecoration(
                                        contentPadding:
                                            const EdgeInsets.all(8.0),
                                        fillColor: secondaryColor,
                                        focusedBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(14),
                                          borderSide: BorderSide(
                                              color: primaryColor, width: 1),
                                        ),
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(14),
                                          borderSide: const BorderSide(
                                              color: Colors.black12),
                                        ),
                                        hintText: "Female",
                                      ),
                                    ),
                                  ),
                                ],
                              )),
                          SpGridItem(
                              md: 6,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Telephone",
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelMedium!
                                        .copyWith(fontWeight: FontWeight.w400),
                                  ),
                                  Container(
                                    margin: const EdgeInsets.all(2),
                                    child: TextFormField(
                                      controller: _phoneController,
                                      keyboardType: TextInputType.text,
                                      decoration: InputDecoration(
                                        contentPadding:
                                            const EdgeInsets.all(8.0),
                                        fillColor: secondaryColor,
                                        focusedBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(14),
                                          borderSide: BorderSide(
                                              color: primaryColor, width: 1),
                                        ),
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(14),
                                          borderSide: const BorderSide(
                                              color: Colors.black12),
                                        ),
                                        hintText: "06 45 63 78 23",
                                      ),
                                    ),
                                  ),
                                ],
                              )),
                          SpGridItem(
                              md: 6,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Pays",
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelMedium!
                                        .copyWith(fontWeight: FontWeight.w400),
                                  ),
                                  Container(
                                    margin: const EdgeInsets.all(2),
                                    child: TextFormField(
                                      controller: _contryController,
                                      keyboardType: TextInputType.text,
                                      decoration: InputDecoration(
                                        contentPadding:
                                            const EdgeInsets.all(8.0),
                                        fillColor: secondaryColor,
                                        focusedBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(14),
                                          borderSide: BorderSide(
                                              color: primaryColor, width: 1),
                                        ),
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(14),
                                          borderSide: const BorderSide(
                                              color: Colors.black12),
                                        ),
                                        hintText: "Cote d'Ivoire",
                                      ),
                                    ),
                                  ),
                                ],
                              )),
                          SpGridItem(
                              md: 6,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Date De Naissance",
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelMedium!
                                        .copyWith(fontWeight: FontWeight.w400),
                                  ),
                                  Container(
                                    margin: const EdgeInsets.all(2),
                                    child: TextFormField(
                                      controller: _birthController,
                                      keyboardType: TextInputType.text,
                                      decoration: InputDecoration(
                                        contentPadding:
                                            const EdgeInsets.all(8.0),
                                        fillColor: secondaryColor,
                                        focusedBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(14),
                                          borderSide: BorderSide(
                                              color: primaryColor, width: 1),
                                        ),
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(14),
                                          borderSide: const BorderSide(
                                              color: Colors.black12),
                                        ),
                                        hintText: "06 05 1976",
                                      ),
                                    ),
                                  ),
                                ],
                              )),
                          SpGridItem(
                              child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Email",
                                style: Theme.of(context)
                                    .textTheme
                                    .labelMedium!
                                    .copyWith(fontWeight: FontWeight.w400),
                              ),
                              Container(
                                margin: const EdgeInsets.all(2),
                                child: TextFormField(
                                  controller: _emailController,
                                  keyboardType: TextInputType.text,
                                  decoration: InputDecoration(
                                    contentPadding: const EdgeInsets.all(8.0),
                                    fillColor: secondaryColor,
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(14),
                                      borderSide: BorderSide(
                                          color: primaryColor, width: 1),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(14),
                                      borderSide: const BorderSide(
                                          color: Colors.black12),
                                    ),
                                    hintText: "Jonathan14@leanpad.com",
                                  ),
                                ),
                              ),
                            ],
                          )),
                          SpGridItem(
                            child: Align(
                              alignment: Alignment.center,
                              child: AppButton(
                                label: "Enregistrer",
                                onPressed: () {},
                              ),
                            ),
                          )
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
