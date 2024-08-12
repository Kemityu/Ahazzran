import '../utils/color.dart';
import 'package:flutter/material.dart';

class Result extends StatelessWidget {
  final double width;
  final double height;
  final Color color;
  final String titre;
  final String content;
  Result(
      {super.key,
      this.width = 90,
      this.height = 75,
      this.color = const Color(0xFF099ECD),
      this.titre = "Cauris",
      this.content = '00'});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(10)),
        border: Border.all(color: color, width: 2),
      ),
      child: Column(
        children: [
          Container(
            width: width,
            height: height * 30 / 100,
            decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(7), topRight: Radius.circular(7))),
            child: Center(
                child: Text(
              titre,
              style: TextStyle(
                  fontFamily: 'Montserrat',
                  fontWeight: FontWeight.w500,
                  color: UtilsColors.white,
                  fontSize: 11),
              textAlign: TextAlign.center,
            )),
          ),
          Expanded(
            child: Center(
                child: Text(
              content,
              style: TextStyle(
                  fontFamily: 'Montserrat',
                  fontWeight: FontWeight.w500,
                  color: color,
                  fontSize: width != 90 ? 32 : 20),
              textAlign: TextAlign.center,
            )),
          )
        ],
      ),
    );
  }
}
