import 'dart:convert';
import 'dart:ui';
import '../../../../models/evaluation_output_model.dart';
import '../../../../models/cours_output_model.dart';
import '../../../stateManagement/changeNotifier.dart';
import '../../../utils/color.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Template4 extends StatefulWidget {
  final List<dynamic> motLangues;
  final List<Pictures> picture;
  final bool test;

  const Template4(
      {super.key,
      required this.motLangues,
      required this.picture,
      this.test = false});

  @override
  Template4State createState() => Template4State();
}

class Template4State extends State<Template4> {
  List<bool> phraseSelected = List.filled(4, false);
  List<bool> imageSelected = List.filled(4, false);
  List<String> phraseSelectedIds = List.filled(4, '');
  List<String> imageSelectedIds = List.filled(4, '');
  String phraseSelectedId = '';
  String imageSelectedId = '';
  List<int> numberImageSelected = [];
  List<int> numberPhraseSelected = [];
  final ScrollController _scrollController = ScrollController();
  Notifier? stateNotifier;
  List<Color> myColors = [
    UtilsColors.myBlue,
    UtilsColors.myOrange,
    UtilsColors.myPurple,
    UtilsColors.myYellow
  ];

  int motImageSelectedM = 0;
  int motImageSelectedI = 0;

  @override
  void initState() {
    super.initState();
    //widget.motLangues.shuffle();
    widget.picture.shuffle();
  }

  evaluationCheckContinue() {
    if (phraseSelected.contains(true) && imageSelected.contains(true)) {
      int indexPhraseTrue =
          phraseSelected.indexWhere((element) => element == true);
      int indexImageTrue =
          imageSelected.indexWhere((element) => element == true);
      Provider.of<Notifier>(context, listen: false).setOneIsSelcted(true);
    }
  }

  select() {
    if (phraseSelected.contains(true) && imageSelected.contains(true)) {
      int indexPhraseTrue =
          phraseSelected.indexWhere((element) => element == true);
      int indexImageTrue =
          imageSelected.indexWhere((element) => element == true);
      numberImageSelected.add(indexImageTrue);
      numberPhraseSelected.add(indexPhraseTrue);
    }
    phraseSelected = List.filled(widget.motLangues.length, false);
    imageSelected = List.filled(widget.picture.length, false);
  }

  buildColor() {
    Color colorReturned;
    myColors.shuffle();
    colorReturned = myColors[0];
    myColors.removeAt(0);
    return colorReturned;
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
        child: Container(
      padding: EdgeInsets.only(left: 20, right: 20, top: 20),
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(50.0),
          topRight: Radius.circular(50.0),
        ),
      ),
      child: NotificationListener<ScrollNotification>(
        onNotification: (scrollNotification) {
          if (scrollNotification is ScrollStartNotification ||
              scrollNotification is ScrollUpdateNotification ||
              scrollNotification is ScrollEndNotification) {
            return true;
          }
          return false;
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Container(
                      //color: Colors.black,
                      width: 100,
                      height: 100,
                    ),
                    SizedBox(height: 10,),
                    Expanded(
                      child: Row(
                        children: [
                          Expanded(
                            child: ListView.builder(
                              controller: _scrollController,
                              itemCount: widget.motLangues.length,
                              itemBuilder: (context, index) {
                                return GestureDetector(
                                  onTap: () {
                                    if (!numberPhraseSelected.contains(index)) {
                                      setState(() {
                                        if (phraseSelected.contains(true)) {
                                          int indexTrue =
                                              phraseSelected.indexWhere(
                                                  (element) => element == true);
                                          phraseSelected[indexTrue] = false;
                                        }
                                        phraseSelected[index] =
                                            !phraseSelected[index];
                                        phraseSelectedId = widget
                                            .motLangues[index].id
                                            .toString();
                                        setState(() {
                                          motImageSelectedM =
                                              widget.motLangues[index].id;
                                        });
                                      });
                                      if (phraseSelected.contains(true) &&
                                          imageSelected.contains(true)) {
                                        // Provider.of<Notifier>(context,
                                        //         listen: false)
                                        //     .setOneIsSelcted(true);
                                        select();
                                        final temp4Data = {
                                          "dictionnaireId": motImageSelectedI,
                                          "contenuLangueId":
                                              motImageSelectedM
                                        };
                                        setState(() {
                                          Provider.of<Notifier>(context,
                                                  listen: false)
                                              .addInMotImageSelected(
                                                  temp4Data);
                                        });
                                      }
                                    }
                                    print(numberImageSelected.length);
                                    print(numberPhraseSelected.length);
                                    if (numberImageSelected.length == widget.picture.length &&
                                        numberPhraseSelected.length == widget.motLangues.length) {
                                      Provider.of<Notifier>(context,
                                              listen: false)
                                          .setAllIsSelcted(true);
                                    }
                                  },
                                  child: Container(
                                    margin: EdgeInsets.only(bottom: 10),
                                    decoration: BoxDecoration(
                                      color: UtilsColors.fondCardTempColor,
                                      boxShadow: [
                                        BoxShadow(
                                          color: Color.fromRGBO(0, 0, 0, 0.25)
                                              .withOpacity(0.25),
                                          blurRadius: 2,
                                        )
                                      ],
                                      border: phraseSelected[index] ||
                                              numberPhraseSelected
                                                  .contains(index)
                                          ? Border.all(
                                              color: UtilsColors.myBlue)
                                          : null,
                                      borderRadius:
                                          BorderRadiusDirectional.circular(10),
                                    ),
                                    width: 176,
                                    height: 76,
                                    // margin: EdgeInsets.only(left: 10),
                                    child: Center(
                                      child: Text(
                                        widget.motLangues[index].mot,
                                        style: TextStyle(
                                            fontFamily: 'Montserrat',
                                            fontWeight: FontWeight.w500,
                                            color: UtilsColors.black,
                                            fontSize: 14),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                          SizedBox(
                            width: 10,
                          ),
                          Expanded(
                            child: ListView.builder(
                              controller: _scrollController,
                              itemCount: widget.picture.length,
                              itemBuilder: (context, index) {
                                return GestureDetector(
                                  onTap: () {
                                    if (!numberImageSelected.contains(index)) {
                                      setState(() {
                                        if (imageSelected.contains(true)) {
                                          int indexTrue =
                                              imageSelected.indexWhere(
                                                  (element) => element == true);
                                          imageSelected[indexTrue] = false;
                                        }
                                        imageSelected[index] =
                                            !imageSelected[index];
                                        imageSelectedId = widget
                                            .picture[index].picture
                                            .toString();
                                        setState(() {
                                          motImageSelectedI =
                                              widget.picture[index].id;
                                          print(motImageSelectedI);
                                        });
                                      });
                                      if (phraseSelected.contains(true) &&
                                          imageSelected.contains(true)) {
                                        // Provider.of<Notifier>(context,
                                        //         listen: false)
                                        //     .setOneIsSelcted(true);
                                        select();
                                        final temp4Data = {
                                          "dictionnaireId": motImageSelectedI,
                                          "contenuLangueId":
                                              motImageSelectedM
                                        };
                                        setState(() {
                                          Provider.of<Notifier>(context,
                                                  listen: false)
                                              .addInMotImageSelected(temp4Data);
                                        });
                                      }
                                    }
                                    print(numberImageSelected.length);
                                    print(numberPhraseSelected.length);

                                    if (numberImageSelected.length == widget.picture.length &&
                                        numberPhraseSelected.length == widget.motLangues.length) {
                                      Provider.of<Notifier>(context,
                                              listen: false)
                                          .setAllIsSelcted(true);
                                    }
                                  },
                                  child: Container(
                                    margin: EdgeInsets.only(bottom: 10),
                                    decoration: BoxDecoration(
                                        color: UtilsColors.fondCardTempColor,
                                        boxShadow: [
                                          BoxShadow(
                                            color: Color.fromRGBO(0, 0, 0, 0.25)
                                                .withOpacity(0.25),
                                            blurRadius: 2,
                                          )
                                        ],
                                        borderRadius:
                                            BorderRadiusDirectional.circular(
                                                10),
                                        border: imageSelected[index] ||
                                                numberImageSelected
                                                    .contains(index)
                                            ? Border.all(
                                                color: UtilsColors.myBlue)
                                            : null),
                                    width: 176,
                                    height: 76,
                                    child: Center(
                                      child: Image.network(
                                          widget.picture[index].picture),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            
          ],
        ),
      ),
    ));
  }
}
