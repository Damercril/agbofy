import 'package:agbofy_merchant_app/core/constants.dart';
import 'package:flutter/material.dart';

class PageViewSetting extends StatefulWidget {
  const PageViewSetting({
    super.key,
    required this.height,
    required this.width,
  });

  final double height;
  final double width;

  @override
  State<PageViewSetting> createState() => _PageViewSettingState();
}

class _PageViewSettingState extends State<PageViewSetting> {
  int currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: MediaQuery.of(context).size.width,
          margin: const EdgeInsets.symmetric( vertical: 10),
          height: widget.height / 2.5,
          // width: widget.width/1.8,
          decoration:  BoxDecoration(
            color: primaryColor,
              borderRadius: BorderRadius.all(Radius.circular(10)),
              image: DecorationImage(
                  image: AssetImage("assets/images/Frame1.png"),
                  fit: BoxFit.fitHeight)),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            InkWell(
                onTap: currentPage > 0
                    ? () {
                        setState(() {
                          currentPage--;
                        });
                      }
                    : null,
                child: const Icon(
                  Icons.arrow_back_ios_new,
                  size: 20,
                  color: Colors.grey,
                )),
            Row(
              children: List.generate(4, (index) {
                return Container(
                  margin: const EdgeInsets.all(10),
                  height: 10,
                  width: 10,
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.all(Radius.circular(50)),
                    color: currentPage == index ? Colors.black : Colors.grey,
                  ),
                );
              }),
            ),
            InkWell(
                onTap: currentPage < 3
                    ? () {
                        setState(() {
                          currentPage++;
                        });
                      }
                    : null,
                child: const Icon(Icons.arrow_forward_ios,
                    size: 20, color: Colors.grey)),
          ],
        ),
      ],
    );
  }
}
