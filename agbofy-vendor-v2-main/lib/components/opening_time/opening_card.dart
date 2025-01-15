import 'package:agbofy_merchant_app/agbofy/agbofy.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:simple_grid/simple_grid.dart';

final Map<int, String> _days = {
  1: "Lundi",
  2: "Mardi",
  3: "Mecredi",
  4: "Jeudi",
  5: "Vendredi",
  6: "Samedi",
  7: "Dimanche"
};
final List<String> _dropdownItems = range<double>(0, 24.5, 0.5)
    .map((e) => e
        .toStringAsFixed(1)
        .replaceFirst(".0", ":00")
        .replaceFirst(".5", ":30")
        .padLeft(5, "0"))
    .toList();

class OpeningCard extends StatefulWidget {
  final int day;
  final TimeOfDay? start;
  final TimeOfDay? end;
  final Function(TimeOfDay? start, TimeOfDay? end)? needSave;
  const OpeningCard(this.day, {super.key, this.start, this.end, this.needSave});
  @override
  State<OpeningCard> createState() => _OpeningCardState();
  static TimeOfDay? stringToTimeOfDay(Map? date, String key, String defTod) {
    if (date == null) {
      return null;
    }
    return _stringToTimeOfDay(date[key] ?? defTod);
  }

  static TimeOfDay _stringToTimeOfDay(String tod) {
    final format = DateFormat("hh:mm"); //"06:00"
    return TimeOfDay.fromDateTime(format.parse(tod));
  }
}

class _OpeningCardState extends State<OpeningCard> {
  TimeOfDay? start;
  TimeOfDay? end;
  @override
  void initState() {
    super.initState();
    start = widget.start;
    end = widget.end;
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        width: width / 4.4,
        decoration: const BoxDecoration(
          borderRadius: BorderRadius.all(
            Radius.circular(10),
          ),
          color: Color.fromARGB(255, 255, 247, 243),
        ),
        child: Column(
          children: [
            Row(
              children: [
                const CircleAvatar(
                  radius: 8.0,
                  backgroundColor: Color.fromARGB(255, 255, 124, 65),
                ),
                const SizedBox(
                  width: 6,
                ),
                Text(
                  _days[widget.day] ?? "??",
                  style: Theme.of(context).textTheme.labelMedium!,
                ),
                const Spacer(),
                InkWell(
                  onTap: () {
                    // TODO ajouter la fonction de suppression
                    setState(() {
                      end = null;
                      start = null;
                      widget.needSave?.call(start, end);
                    });
                  },
                  child: const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Icon(
                      Icons.delete,
                      size: 16,
                    ),
                  ),
                )
              ],
            ),
            const SizedBox(
              height: 10,
            ),
            SpGrid(
              crossAlignment: WrapCrossAlignment.center,
              alignment: WrapAlignment.spaceBetween,
              children: [
                SpGridItem(
                    xs: 6,
                    padding: const EdgeInsets.only(right: 5),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text("Ouverture",
                            style: Theme.of(context)
                                .textTheme
                                .labelSmall!
                                .copyWith(color: Colors.black54)),
                        Container(
                          margin: const EdgeInsets.only(top: 8),
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          height: 26,
                          decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(color: Colors.black12),
                              borderRadius:
                                  const BorderRadius.all(Radius.circular(5))),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<TimeOfDay>(
                              value:
                                  start, // Élément sélectionné initialement (si applicable)
                              onChanged: (TimeOfDay? newValue) {
                                setState(() {
                                  start = newValue;
                                  end ??=
                                      OpeningCard._stringToTimeOfDay("18:30");
                                  widget.needSave?.call(start, end);
                                });
                              },
                              icon: SvgPicture.asset(
                                "assets/images/Arrow-Down2.svg",
                                width: 16,
                              ),
                              items: _dropdownItems.map((String value) {
                                return DropdownMenuItem<TimeOfDay>(
                                  value: OpeningCard._stringToTimeOfDay(value),
                                  child: Text(
                                    value,
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelSmall!
                                        .copyWith(
                                            color: Colors.black54,
                                            fontWeight: FontWeight.w500),
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                        ),
                      ],
                    )),
                SpGridItem(
                    xs: 6,
                    padding: const EdgeInsets.only(left: 5),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text("Fermeture",
                            style: Theme.of(context)
                                .textTheme
                                .labelSmall!
                                .copyWith(color: Colors.black54)),
                        Container(
                          margin: const EdgeInsets.only(top: 8),
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          height: 26,
                          decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(color: Colors.black12),
                              borderRadius:
                                  const BorderRadius.all(Radius.circular(5))),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<TimeOfDay>(
                              value:
                                  end, // Élément sélectionné initialement (si applicable)
                              onChanged: (TimeOfDay? newValue) {
                                setState(() {
                                  end = newValue;
                                  start ??=
                                      OpeningCard._stringToTimeOfDay("08:00");

                                  widget.needSave?.call(start, end);
                                });
                              },
                              icon: SvgPicture.asset(
                                "assets/images/Arrow-Down2.svg",
                                width: 16,
                              ),
                              items: _dropdownItems.map((String value) {
                                return DropdownMenuItem<TimeOfDay>(
                                  value: OpeningCard._stringToTimeOfDay(value),
                                  child: Text(
                                    value,
                                    style: const TextStyle(
                                        fontSize: 12, color: Colors.black54),
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                        ),
                      ],
                    )),
              ],
            )
          ],
        ));
  }
}
