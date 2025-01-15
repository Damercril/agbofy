import 'package:agbofy_merchant_app/core/params/CreateArticleParams.dart';
import 'package:agbofy_merchant_app/core/params/StepTwoParams.dart';
import 'package:flutter/material.dart';
import 'package:simple_grid/simple_grid.dart';

import '../../../core/constants.dart';

class CatalogStepTwo extends StatefulWidget {
  CreateArticleParams oldSelected;

  CatalogStepTwo({
    super.key,
    required this.oldSelected,
  });

  @override
  State<CatalogStepTwo> createState() => CatalogStepTwoState();
}

class CatalogStepTwoState extends State<CatalogStepTwo> {
  int quantity = 0;
  TextEditingController _priceController = TextEditingController();

  @override
  void initState() {
    _priceController =
        TextEditingController(text: (widget.oldSelected.price ?? 0).toString());
    quantity = widget.oldSelected.quantity ?? 0;
    super.initState();
  }

  StepTwoParams get valueForm {
    return StepTwoParams(
      price: int.tryParse(_priceController.text) ?? 0,
      quantity: quantity,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SpGrid(
      crossAlignment: WrapCrossAlignment.center,
      children: [
        SpGridItem(
          xs: 12,
          md: 12,
          lg: 12,
          sm: 12,
          order: const SpOrder(sm: 0, xs: 0, lg: 0, md: 0),
          child: Padding(
            padding: EdgeInsets.only(bottom: SIZE),
            child: Text(
              "Prix & Stock",
              style: Theme.of(context).textTheme.labelLarge!,
              textAlign: TextAlign.center,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
        SpGridItem(
          xs: 12,
          md: 4,
          lg: 4,
          sm: 12,
          order: const SpOrder(sm: 1, xs: 1, lg: 1, md: 1),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(bottom: 10, top: SIZE),
                child: Text(
                  "Prix",
                  textAlign: TextAlign.start,
                  style: Theme.of(context).textTheme.labelMedium!,
                ),
              ),
              TextFormField(
                controller: _priceController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  hintText: "Entrez le prix de l'unité",
                ),
              ),
            ],
          ),
        ),
        SpGridItem(
          xs: 12,
          md: 4,
          lg: 4,
          sm: 12,
          order: const SpOrder(sm: 2, xs: 2, lg: 1, md: 1),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(bottom: 10, top: SIZE),
                child: Text(
                  "Quantité disponible",
                  style: Theme.of(context).textTheme.labelMedium!,
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: secondaryColor,
                  borderRadius: const BorderRadius.all(Radius.circular(12)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton.filledTonal(
                      onPressed: () {
                        setState(() {
                          if (quantity > 0) {
                            quantity--;
                          }
                        });
                      },
                      icon: const Icon(Icons.remove, size: 16),
                    ),
                    Text(
                      "${quantity}",
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    IconButton.filledTonal(
                      onPressed: () {
                        setState(() {
                          quantity++;
                        });
                      },
                      icon: const Icon(
                        Icons.add,
                        size: 16,
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ],
    );
  }
}
