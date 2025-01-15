import 'package:agbofy_merchant_app/components/shared/empty_widget.dart';
import 'package:agbofy_merchant_app/core/models/Profile.dart';
import 'package:agbofy_merchant_app/core/state_manager/bloc/profile_user_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:simple_grid/simple_grid.dart';
import 'package:intl/intl.dart';
import '../core/constants.dart';

class ProfileAccountCustomerScreen extends StatefulWidget {
  const ProfileAccountCustomerScreen({super.key});

  @override
  State<ProfileAccountCustomerScreen> createState() =>
      _ProfileAccountCustomerScreenState();
}

class _ProfileAccountCustomerScreenState
    extends State<ProfileAccountCustomerScreen> {
  Profile? profile;
  bool isLoading = false;

  Size get size =>
      MediaQuery
          .of(context)
          .size;


  @override
  void initState() {
    BlocProvider.of<ProfileBloc>(context).add(FetchProfileUserShopEvent());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ProfileBloc, ProfileState>(
      listener: (context, state) {
        setState(() {
          isLoading = state is ProfileLoading;
        });

        if (state is ProfileSuccess) {
          profile = state.data;
          setState(() {});
        }
      },
      child: SingleChildScrollView(
        child: Column(
          children: [
            if (isLoading) ...[
              const LinearProgressIndicator(
                borderRadius: BorderRadius.all(Radius.circular(10)),
              ),
              const SizedBox(height: 10),
              EmptyWidget(
                loading: isLoading,
                emptyText: "Chargement du profil en cours",
              )
            ],
            if (!isLoading && profile == null)
              EmptyWidget(
                loading: isLoading,
                emptyText: "Échec de chargement du profil",
              ),
            if (!isLoading && profile != null)
              Container(
                width: MediaQuery
                    .of(context)
                    .size
                    .width,
                margin: EdgeInsets.symmetric(horizontal: SIZE),
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(14)),
                  color: Colors.white,
                ),
                child: SpGrid(
                  alignment: WrapAlignment.spaceBetween,
                  padding:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  children: [
                    SpGridItem(
                      padding: const EdgeInsets.all(10),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 40,
                            backgroundImage: Image
                                .asset(
                              "assets/images/image1.png",
                              fit: BoxFit.cover,
                            )
                                .image,
                          ),
                          // ),
                          const SizedBox(width: 10),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "${profile?.user?.firstName} ",
                                style: Theme
                                    .of(context)
                                    .textTheme
                                    .labelMedium!
                                    .copyWith(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16),
                              ),
                              Text(
                                "${profile?.user?.email ?? ''}",
                                style: Theme
                                    .of(context)
                                    .textTheme
                                    .labelSmall!
                                    .copyWith(color: Colors.grey),
                              ),
                              GestureDetector(
                                onTap: () {
                                  /*Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) =>
                                            const EditionProfileScreen()),
                                  );*/
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                      color: primaryColor,
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(14))),
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 5, horizontal: 10),
                                  margin: const EdgeInsets.all(5),
                                  child: Text(
                                    "Editer le profil",
                                    style: Theme
                                        .of(context)
                                        .textTheme
                                        .labelSmall!
                                        .copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white),
                                  ),
                                ),
                              )
                            ],
                          )
                        ],
                      ),
                    ),
                    SpGridItem(
                      md: 4,
                      aligment: Alignment.centerRight,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 20),
                            child: Text(
                              "Informations Personnelle",
                              style: Theme
                                  .of(context)
                                  .textTheme
                                  .labelLarge!
                                  .copyWith(fontWeight: FontWeight.bold),
                            ),
                          ),

                          const SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  "Contact",
                                  style: Theme
                                      .of(context)
                                      .textTheme
                                      .labelSmall!
                                      .copyWith(color: Colors.grey),
                                ),
                              ),
                              Expanded(
                                child: Text(
                                  "${profile?.user?.phone ?? ''}",
                                  style: Theme
                                      .of(context)
                                      .textTheme
                                      .labelMedium!
                                      .copyWith(fontWeight: FontWeight.bold),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  "Date de création",
                                  style: Theme
                                      .of(context)
                                      .textTheme
                                      .labelSmall!
                                      .copyWith(color: Colors.grey),
                                ),
                              ),
                              Expanded(
                                child: Text(
                                  "${profile?.user?.createdAt?? ''}",
                                  style: Theme
                                      .of(context)
                                      .textTheme
                                      .labelMedium!
                                      .copyWith(fontWeight: FontWeight.bold),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Expanded(
                                child: Text(
                                  "Etat du compte",
                                  style: Theme
                                      .of(context)
                                      .textTheme
                                      .labelSmall!
                                      .copyWith(color: Colors.grey),
                                ),
                              ),
                              Flexible(
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 5,
                                    horizontal: 10,
                                  ),
                                  decoration: ShapeDecoration(
                                    color: secondaryColor,
                                    shape: const RoundedRectangleBorder(
                                      borderRadius:
                                      BorderRadius.all(Radius.circular(50)),
                                    ),
                                  ),
                                  child: Text(
                                    "${profile?.user?.verificationStateLabel ??
                                        ''}",
                                    style: Theme
                                        .of(context)
                                        .textTheme
                                        .labelMedium!
                                        .copyWith(fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ),
                            ],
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
    );
  }
}

/*
class ProfileTabBarView extends StatelessWidget {
  ProfileTabBarView({super.key, required this.size});

  Size size;

  @override
  Widget build(BuildContext context) {
    return SpGrid(
      children: [
        SpGridItem(
            md: 3,
            xs: 6,
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Row(
              children: [
                Container(
                  height: size.height * 0.05,
                  width: 2,
                  color: Colors.orange,
                  margin: const EdgeInsets.only(
                    right: 10,
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "777",
                      style: Theme.of(context)
                          .textTheme
                          .labelMedium!
                          .copyWith(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      "Employe No",
                      style: Theme.of(context)
                          .textTheme
                          .labelMedium!
                          .copyWith(color: Colors.grey),
                    )
                  ],
                )
              ],
            )),
        SpGridItem(
            md: 3,
            xs: 6,
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Row(
              children: [
                Container(
                  height: size.height * 0.05,
                  width: 2,
                  color: Colors.green,
                  margin: const EdgeInsets.only(
                    right: 10,
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "UI",
                      style: Theme.of(context)
                          .textTheme
                          .labelMedium!
                          .copyWith(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      "Department",
                      style: Theme.of(context)
                          .textTheme
                          .labelMedium!
                          .copyWith(color: Colors.grey),
                    )
                  ],
                )
              ],
            )),
        SpGridItem(
            md: 3,
            xs: 6,
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Row(
              children: [
                Container(
                  height: size.height * 0.05,
                  width: 2,
                  color: Colors.lightBlue,
                  margin: const EdgeInsets.only(
                    right: 10,
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "5 Mouths",
                      style: Theme.of(context)
                          .textTheme
                          .labelMedium!
                          .copyWith(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      "Previous Exp",
                      style: Theme.of(context)
                          .textTheme
                          .labelMedium!
                          .copyWith(color: Colors.grey),
                    )
                  ],
                )
              ],
            )),
        SpGridItem(
            md: 3,
            xs: 6,
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Row(
              children: [
                Container(
                  height: size.height * 0.05,
                  width: 2,
                  color: Colors.orange,
                  margin: const EdgeInsets.only(
                    right: 10,
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "777",
                      style: Theme.of(context)
                          .textTheme
                          .labelMedium!
                          .copyWith(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      "Employe No",
                      style: Theme.of(context)
                          .textTheme
                          .labelMedium!
                          .copyWith(color: Colors.grey),
                    )
                  ],
                )
              ],
            )),
        SpGridItem(
            md: 3,
            xs: 6,
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Row(
              children: [
                Container(
                  height: size.height * 0.05,
                  width: 2,
                  color: Colors.indigo,
                  margin: const EdgeInsets.only(
                    right: 10,
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "1",
                      style: Theme.of(context)
                          .textTheme
                          .labelMedium!
                          .copyWith(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      "Years",
                      style: Theme.of(context)
                          .textTheme
                          .labelMedium!
                          .copyWith(color: Colors.grey),
                    )
                  ],
                )
              ],
            )),
        SpGridItem(
            md: 3,
            xs: 6,
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Row(
              children: [
                Container(
                  height: size.height * 0.05,
                  width: 2,
                  color: Colors.orange,
                  margin: const EdgeInsets.only(
                    right: 10,
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "10-11-21",
                      style: Theme.of(context)
                          .textTheme
                          .labelMedium!
                          .copyWith(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      "Joining Date",
                      style: Theme.of(context)
                          .textTheme
                          .labelMedium!
                          .copyWith(color: Colors.grey),
                    )
                  ],
                )
              ],
            )),
      ],
    );
  }
}
*/
