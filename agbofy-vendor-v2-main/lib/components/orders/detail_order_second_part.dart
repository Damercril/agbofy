import 'package:agbofy_merchant_app/core/constants.dart';
import 'package:flutter/material.dart';

import '../delivery/dotted_border_container.dart';

class DetailOrderSecondPart extends StatelessWidget {
  const DetailOrderSecondPart({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(20)),
        color: Color.fromARGB(255, 255, 247, 243),
      ),
      child: Column(
        children: [
          Align(
            alignment: Alignment.centerRight,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 1),
              margin: EdgeInsets.symmetric(vertical: 2),
              decoration: BoxDecoration(
                  borderRadius: const BorderRadius.all(Radius.circular(30)),
                  border: Border.all(color: Colors.black54)),
              child: Text(
                "#h6bntrft5b",
                style: Theme.of(context).textTheme.labelSmall!,
              ),
            ),
          ),
          Text("TEL : 057102770",
              style: Theme.of(context)
                  .textTheme
                  .labelMedium!
                  .copyWith(fontWeight: FontWeight.bold)),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: EdgeInsets.only(bottom: 6.0),
                child: Text("superuser",
                    style: Theme.of(context)
                        .textTheme
                        .labelSmall!
                        .copyWith(fontWeight: FontWeight.bold)),
              ),
              const SizedBox(
                width: 6,
              ),
              Container(
                height: 10,
                width: 40,
                color: Colors.black,
              ),
            ],
          ),
          const SizedBox(
            height: 10,
          ),
          DottedBorderContainer(
              borderColor: Colors.black54,
              child: Container(
                width: MediaQuery.of(context).size.width,
              )),
          const SizedBox(
            height: 10,
          ),
          Align(
              alignment: Alignment.centerLeft,
              child: Text("ARTICLES",
                  style: Theme.of(context)
                      .textTheme
                      .labelSmall!
                      .copyWith(fontWeight: FontWeight.bold))),
          const SizedBox(
            height: 16,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Poulet boucané",
                      style: Theme.of(context)
                          .textTheme
                          .labelSmall!
                          .copyWith(fontWeight: FontWeight.bold)),
                  Text("1 * 8500 cfa",
                      style: Theme.of(context).textTheme.labelSmall!.copyWith(
                            fontWeight: FontWeight.w500,
                            color: blackColor,
                          )),
                ],
              ),
              Text("8 500 cfa",
                  style: Theme.of(context)
                      .textTheme
                      .labelSmall!
                      .copyWith(fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(
            height: 16,
          ),
          Align(
              alignment: Alignment.centerLeft,
              child: Text("PAIEMENT",
                  style: Theme.of(context)
                      .textTheme
                      .labelSmall!
                      .copyWith(fontWeight: FontWeight.bold))),
          const SizedBox(
            height: 16,
          ),
          Align(
              alignment: Alignment.centerLeft,
              child: Text("Paiement Cash",
                  style: Theme.of(context)
                      .textTheme
                      .labelSmall!
                      .copyWith(fontWeight: FontWeight.bold))),
          Align(
              alignment: Alignment.centerLeft,
              child: Text("Paiement a la livraison",
                  style: Theme.of(context).textTheme.labelSmall!.copyWith(
                      fontWeight: FontWeight.w500, color: blackColor))),
          const SizedBox(
            height: 16,
          ),
          Align(
              alignment: Alignment.centerLeft,
              child: Text("LIVRAISON",
                  style: Theme.of(context)
                      .textTheme
                      .labelSmall!
                      .copyWith(fontWeight: FontWeight.bold))),
          const SizedBox(
            height: 10,
          ),
          Image.asset(
            "assets/images/location.PNG",
            height: 100,
            width: 700,
          ),
          const SizedBox(height: 10),
          Text("EMPT ,  Rue Adjé Pessi,   Bingerville,Abidjan,   Cote d'ivoire",
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              softWrap: true,
              style: Theme.of(context)
                  .textTheme
                  .labelSmall!
                  .copyWith(fontWeight: FontWeight.w500)),
          const SizedBox(
            height: 30,
          ),
          DottedBorderContainer(
              borderColor: Colors.black54,
              child: Container(
                width: MediaQuery.of(context).size.width,
              )),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Total",
                  style: Theme.of(context)
                      .textTheme
                      .labelSmall!
                      .copyWith(fontWeight: FontWeight.bold)),
              Text("8500 cfa",
                  style: Theme.of(context)
                      .textTheme
                      .labelSmall!
                      .copyWith(fontWeight: FontWeight.bold))
            ],
          )
        ],
      ),
    );
  }
}
