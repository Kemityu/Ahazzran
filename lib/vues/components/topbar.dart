import 'package:water_drop_nav_bar/water_drop_nav_bar.dart';

import '../screens/menu/MenuView.dart';
import '../utils/color.dart';
import 'package:flutter/material.dart';

class TopbarComponent extends StatefulWidget {
  final Widget currentWidget;

  TopbarComponent({super.key, required this.currentWidget});

  _TopbarComponent createState() => _TopbarComponent();
}

class _TopbarComponent extends State<TopbarComponent> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(color: UtilsColors.myBlueS, boxShadow: [
        BoxShadow(color: UtilsColors.black, blurRadius: 5, offset: Offset(0, 3))
      ]),
      width: MediaQuery.of(context).size.width,
      height: 90,
      child: Row(
        children: [
          Text(
            'Baoulé',
            textAlign: TextAlign.center,
            style: TextStyle(
                fontFamily: 'MontserratA',
                fontWeight: FontWeight.w700,
                color: UtilsColors.white,
                fontSize: 24),
          ),
          Expanded(child: SizedBox()),
          Row(
            children: [
              Text(
                '5',
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontFamily: 'MontserratA',
                    fontWeight: FontWeight.w500,
                    color: UtilsColors.white,
                    fontSize: 20),
              ),
              SizedBox(width: 5),
              Icon(Icons.favorite, color: Colors.white),
            ],
          ),
          SizedBox(width: 20),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                '150',
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontFamily: 'MontserratA',
                    fontWeight: FontWeight.w500,
                    color: UtilsColors.white,
                    fontSize: 20),
              ),
              Icon(Icons.whatshot, color: Colors.white),
              SizedBox(width: 5),
            ],
          )
        ],
      ),
    );
  }
}
