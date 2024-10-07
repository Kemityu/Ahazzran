import 'package:app/vues/utils/color.dart';
import 'package:d_chart/d_chart.dart';
import 'package:flutter/material.dart';
import 'package:app/vues/utils/color.dart';

class Progression extends StatelessWidget {
  const Progression({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Container(
      width: screenWidth,
      height: screenHeight * 0.3,
      child: Column(
        children: [
          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Progression',
              style: TextStyle(
                fontFamily: 'Montserrat',
                fontWeight: FontWeight.bold,
                fontSize: 25,
              ),
            ),
          ),
          AspectRatio(
            aspectRatio: 16 / 9,
            child: DChartLineT(
              groupList: [
                TimeGroup(
                  id: '1',
                  data: [
                    TimeData(domain: DateTime(2024, 8, 26), measure: 3),
                    TimeData(domain: DateTime(2024, 8, 27), measure: 5),
                    TimeData(domain: DateTime(2024, 8, 28), measure: 30),
                    TimeData(domain: DateTime(2024, 8, 29), measure: 130),
                    TimeData(domain: DateTime(2024, 8, 30), measure: 45),
                     TimeData(domain: DateTime(2024, 9, 1), measure: 45),
                       TimeData(domain: DateTime(2024, 9, 2), measure: 150),
                  ],
                )
              ],
              animate: true,
              animationDuration: const Duration(milliseconds: 500),
              configRenderLine: ConfigRenderLine(
                strokeWidthPx: 3, // Épaisseur de la ligne
              ),
              domainAxis:  DomainAxis(
                  showLine: true,
                  lineStyle: LineStyle(
                    color: UtilsColors.myBlueS1,
                    thickness: 3,
                  ),
                  labelStyle: const LabelStyle(
                    fontSize: 12,
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  )),
              measureAxis:  MeasureAxis(
                  showLine: true,
                  lineStyle: LineStyle(
                    color:  UtilsColors.myBlueS1,
                    thickness: 3,
                  ),
                  labelStyle: const LabelStyle(
                    fontSize: 12,
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  )),
            ),
          ),
        ],
      ),
    );
  }
}
