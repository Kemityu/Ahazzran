

// import 'package:app/models/evaluation_output_model.dart';
// import 'package:app/vues/stateManagement/changeNotifier.dart';
// import 'package:app/vues/utils/color.dart';
// import 'package:flutter/material.dart';
// import 'package:audioplayers/audioplayers.dart';
// import 'package:provider/provider.dart';

// class Template2 extends StatefulWidget {
//   List<Proposition> propositionLang;
//   String correctAudio;
//   String correctMotLangue;

//   Template2({
//     required this.propositionLang,
//     required this.correctMotLangue,
//     required this.correctAudio,
//   });

//   @override
//   _Template2 createState() => _Template2();
// }

// class _Template2 extends State<Template2> {

//   @override
//   Widget build(BuildContext context) {
//     return Expanded(
//       child: Container(
//         decoration: const BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.only(
//             topLeft: Radius.circular(50.0),
//             topRight: Radius.circular(50.0),
//           ),
//         ),
//         width: 390,
//         height: 678,
//         child: Column(children: [
//           const SizedBox(
//             height: 30,
//           ),
//           Container(color: UtilsColors.black, width: 120, height: 120,),
//           const SizedBox(
//             height: 20,
//           ),
//           Container(
//             decoration: BoxDecoration(
//               border: Border.all(color: UtilsColors.myBlue, width: 2),
//               borderRadius: BorderRadius.circular(10),
//             ),
//             padding: EdgeInsets.symmetric(horizontal: 5, vertical: 0),
//             width: 261,
//             height: 60,
//             alignment: Alignment.center,
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.start,
//               children: [
//                 Expanded(
//                   child: Text(
//                     widget.correctMotLangue,
//                     style: TextStyle(
//                         fontFamily: 'Montserrat',
//                         fontWeight: FontWeight.w500,
//                         color: UtilsColors.black,
//                         fontSize: 16),
//                     textAlign: TextAlign.center,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           const SizedBox(height: 50),
//           Expanded(
//               child: ListView.builder(
//                   itemCount: widget.propositionLang.length,
//                   itemBuilder: (context, index) {
//                     return GestureDetector(onTap: () {
//                       setState(() {
//                         print(index);
//                         Provider.of<Notifier>(context, listen: false)
//                             .actived(index);
//                       });
//                     }, child: Consumer<Notifier>(
//                         builder: (context, notifier, child) {
//                       return Container(
//                         margin: const EdgeInsets.symmetric(
//                             vertical: 5.0, horizontal: 16.0),
//                         decoration: BoxDecoration(
//                           color: notifier.selectedBoxIndex == index
//                               ? UtilsColors.green
//                               : UtilsColors.myBlue,
//                           boxShadow: [
//                             BoxShadow(
//                               color: Colors.black.withOpacity(0.25),
//                               blurRadius: 4,
//                             ),
//                           ],
//                           borderRadius: BorderRadiusDirectional.circular(10),
//                         ),
//                         width: 326,
//                         height: 52,
//                         alignment: Alignment.center,
//                         padding: const EdgeInsets.all(12),
//                         // child: Text(
//                         //   widget.propositionLang[index].mot,
//                         //   style: GoogleFonts.montserrat(
//                         //     color: Colors.white,
//                         //     fontSize: 21,
//                         //     fontWeight: FontWeight.w600,
//                         //   ),
//                         // ),
//                       );
//                     }));
//                   })),
//           const SizedBox(height: 10)
//         ]),
//       ),
//     );
//   }
// }
