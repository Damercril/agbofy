import 'dart:math';

import 'package:agbofy_merchant_app/agbofy/agbofy.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:simple_grid/simple_grid.dart';

import '../components/opening_time/opening_card.dart';

class OpeningTimeScreen extends AgbofyStreamScreen<Boutique> {
  OpeningTimeScreen({super.key});
  bool _needSave = false;
  Map _openHours = {};

  static AgbofyStream<Boutique>? live;
  // static Boutique? lastValues;
  @override
  Boutique? get values => Agbofy.boutique;
  @override
  set values(values) {
    // lastValues = values;
  }

  @override
  AgbofyStream<Boutique> get initialStream =>
      (live ??= Agbofy.boutique.watch());

  @override
  Widget layoutBuilder(BuildContext context, Widget child) {
    // TODO: implement layoutBuilder
    return Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
            padding: const EdgeInsets.all(8),
            decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.all(Radius.circular(14))),
            child: Row(
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: const BoxDecoration(
                      color: Color.fromARGB(255, 255, 124, 65),
                      borderRadius: BorderRadius.all(Radius.circular(20))),
                  child: const Text(
                    "Heures d'ouverture",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                if(_needSave)
                Expanded(
                    child: Align(
                  alignment: Alignment.centerRight,
                  child: InkWell(
                    onTap: () {
                      Agbofy.boutique.set("openHours", _openHours);
                      Agbofy.boutique.save();
                      setState(() {
                        _needSave = false;
                      });

                    },
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Icon(Icons.save_rounded),
                    ),
                  ),
                ))
              ],
            ),
          ),
          Expanded(child: child)
        ]);
  }

  @override
  Widget build(BuildContext context, value) {
    _openHours = value.get<Map>("openHours") ?? {};
    return SingleChildScrollView(
      child: Container(
        width: MediaQuery.of(context).size.width,
        margin: const EdgeInsets.symmetric(horizontal: 20),
        padding: EdgeInsets.symmetric(
          vertical: 10,
        ),
        decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.all(Radius.circular(14))),
        // padding: const EdgeInsets.all(10),
        child: SpGrid(
          spacing: 10,
          runSpacing: 10,
          children: List.generate(7, (index) {
            var d = (value.get<Map>("openHours") ?? {})[(index + 1).toString()];
            return SpGridItem(
                lg: 3,
                md: 4,
                sm: 6,
                xs: 12,
                child: OpeningCard(
                  index + 1,
                  needSave: (start, end) {
                    if (start == null && end == null) {
                      _openHours.remove((index + 1).toString());
                    } else {
                      var am = false;
                      var pm = false;
                      var hours = range<int>(min(start!.hour, end!.hour),
                          max(start.hour, end.hour), 1);
                      for (var hour in hours) {
                        var t = TimeOfDay(hour: hour, minute: 30);
                        if (!am && t.period == DayPeriod.am) {
                          am = true;
                        } else if (!pm && t.period == DayPeriod.pm) {
                          pm = true;
                        }
                      }
                      _openHours[(index + 1).toString()] = <String, String>{
                        "morning": am ? "AM" : "",
                        "evening": pm ? "PM" : "",
                        "start":
                            "${start.hour.toString().padLeft(2, "0")}:${start.minute.toString().padLeft(2, "0")}",
                        "end":
                            "${end.hour.toString().padLeft(2, "0")}:${end.minute.toString().padLeft(2, "0")}",
                      };
                      _needSave = true;
                      setState(() { });
                    }
                  },
                  start: OpeningCard.stringToTimeOfDay(d, "start", "08:30"),
                  end: OpeningCard.stringToTimeOfDay(d, "end", "18:30"),
                ));
          }),
        ),
      ),
    );
  }
}
