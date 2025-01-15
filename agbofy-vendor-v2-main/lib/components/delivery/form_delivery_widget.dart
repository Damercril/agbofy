import 'package:flutter/material.dart';
import 'package:simple_grid/simple_grid.dart';

class FormDeliveryWidget extends StatefulWidget {
  const FormDeliveryWidget({
    super.key,
    required this.prenomsController,
    required this.nameController,
    required this.phoneController,
  });

  final TextEditingController prenomsController;
  final TextEditingController nameController;
  final TextEditingController phoneController;

  @override
  State<FormDeliveryWidget> createState() => _FormDeliveryWidgetState();
}

class _FormDeliveryWidgetState extends State<FormDeliveryWidget> {
  @override
  Widget build(BuildContext context) {
    return SpGrid(
      runSpacing: 20,
      children: [
        SpGridItem(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                "Prénom(s)",
                style: Theme.of(context).textTheme.labelMedium!,
              ),
              Container(
                  margin: const EdgeInsets.only(top: 10, bottom: 20),
                  child: TextFormField(
                    controller: widget.prenomsController,
                    keyboardType: TextInputType.text,
                    decoration: const InputDecoration(
                      fillColor: Colors.white,
                      border: InputBorder.none,
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Veuillez saisir un prenom";
                      }
                      return null;
                    },
                    onChanged: (value) {
                      setState(() {
                        // Mise à jour de l'état à chaque modification du texte
                      });
                    },
                  )),
            ],
          ),
        ),
        SpGridItem(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                "Nom",
                style: Theme.of(context)
                    .textTheme
                    .labelMedium!
                    .copyWith(fontWeight: FontWeight.bold),
              ),
              Container(
                margin: const EdgeInsets.only(top: 10),
                child: TextFormField(
                  controller: widget.nameController,
                  keyboardType: TextInputType.text,
                  decoration: const InputDecoration(
                    fillColor: Colors.white,
                    border: InputBorder.none,
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Veuillez saisir un nom";
                    }
                    return null;
                  },
                  onChanged: (value) {
                    setState(() {
                      // Mise à jour de l'état à chaque modification du texte
                    });
                  },
                ),
              ),
            ],
          ),
        ),
        SpGridItem(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                "Telephone",
                style: Theme.of(context)
                    .textTheme
                    .labelMedium!
                    .copyWith(fontWeight: FontWeight.bold),
              ),
              Container(
                margin: const EdgeInsets.only(top: 10),
                child: TextFormField(
                  controller: widget.phoneController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    fillColor: Colors.white,
                    border: InputBorder.none,
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Veuillez Saisir un numero de telephone";
                    }
                    return null;
                  },
                  onChanged: (value) {
                    setState(
                      () {
                        // Mise à jour de l'état à chaque modification du texte
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
