import 'package:flutter/material.dart';
import 'package:simple_grid/simple_grid.dart';

class CategoryStepTwo extends StatefulWidget {
  const CategoryStepTwo({
    super.key, required this.descriptionController,
  });
final TextEditingController descriptionController;
  @override
  State<CategoryStepTwo> createState() => _CategoryStepTwoState();
}

class _CategoryStepTwoState extends State<CategoryStepTwo> {

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return SpGrid(
      width: width / 1.4,
      padding: const EdgeInsets.only(bottom: 10),
      children: [
        SpGridItem(
          padding: EdgeInsets.only(top: height / 18, bottom: (height / 21)),
          child: Text(
            "Information sur la catégorie",
            style: Theme.of(context).textTheme.labelLarge!,
            textAlign: TextAlign.center,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        SpGridItem(
          xs: 12,
          md: 12,
          lg: 12,
          sm: 12,
          padding: EdgeInsets.symmetric(vertical: height / 21),
          aligment: Alignment.center,
          order: const SpOrder(sm: 0, xs: 0, lg: 0, md: 0),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Text(
                  "Saisissez le descriptif de votre catégorie ?",
                  style: Theme.of(context).textTheme.labelLarge!,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                ),
              ),
              const Text(
                "Ex. Tous pour les hommes",
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  color: Colors.black54,
                  fontSize: 12,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
        SpGridItem(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Text(
            "Description",
            style: Theme.of(context).textTheme.labelMedium!,
          ),
        ),
        SpGridItem(
          child: Column(
            children: [
              Container(
                  child: TextFormField(
                maxLines: 7,
                controller: widget.descriptionController,
                keyboardType: TextInputType.text,
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  hintText: "Ex : Chaussure , iPhone 15",
                ),
                   validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Veuillez ajouter une Description de la catégorie";
                        }
                        return null;
                      },
                onChanged: (value) {
                  setState(() {
                    // Mise à jour de l'état à chaque modification du texte
                  });
                },
              )),
              Container(
                alignment: Alignment.centerRight,
                child: Text(
                  '${widget.descriptionController.text.length}/250',
                  style: const TextStyle(
                    color: Colors.grey,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
