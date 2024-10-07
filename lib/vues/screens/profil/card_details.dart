
import 'package:flutter/material.dart';

class cardDetails extends StatelessWidget {
  final Color color;
  final String text;
  final IconData icons;
  final String title;
  final String description;
  cardDetails(
      {super.key,
      required this.color,
      required this.text,
      required this.icons,
      required this.title, required this.description});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      height: 100,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child:  Padding(
        padding: EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  icons,
                  color: Colors.white,
                ),
                SizedBox(width: 10,),
                Text(title,  style: const TextStyle(
                fontFamily: 'Montserrat',
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),)
              ],
            ),
           const SizedBox(
              height: 10,
            ),
             Text(
             description,
              style: const TextStyle(
                fontFamily: 'Montserrat',
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
            ),
           const SizedBox(
              height: 5,
            ),
            Text(
              text,
              style: const TextStyle(
                fontFamily: 'Montserrat',
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            )
          ],
        ),
      ),
    );
  }
}
