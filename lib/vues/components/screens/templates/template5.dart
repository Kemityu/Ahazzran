import 'dart:convert';
import 'dart:ui';
import 'package:app/models/cours_output_model.dart';

import '../../../../models/evaluation_output_model.dart';
import '../../../stateManagement/changeNotifier.dart';
import '../../../utils/color.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Template5 extends StatefulWidget {
  final List<dynamic> motLangues;
  final List<Audios> audios;

  const Template5({
    super.key,
    required this.motLangues,
    required this.audios,
  });

  @override
  Template5State createState() => Template5State();
}

class Template5State extends State<Template5> {
  final ScrollController _scrollController = ScrollController();
  final AudioPlayer _player = AudioPlayer();
  bool _isPlaying = false;
  int _isPlayingId = 0;
  String phraseSelectedId = '';
  String audioSelectedId = '';
  List<bool> phraseSelected = List.filled(4, false);
  List<bool> audioSelected = List.filled(4, false);
  List<int> numberaudioSelected = [];
  List<int> numberPhraseSelected = [];
  //Notifier? stateNotifier;

  int motSonSelectedM = 0;
  int motSonSelectedS = 0;

  void _logError(String message) {
    print('Error:  $message');
  }

    _playPause(String audio) async {
    print('$audio');
    if (_isPlaying) {
      _player.pause();
    } else {
      String encodedUrl = Uri.encodeFull(audio);
      await _player.play(UrlSource(encodedUrl));
    }
    setState(() {
      _isPlaying = !_isPlaying;
    });
    print("isplaying $_isPlaying");
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
    widget.motLangues.shuffle();
    widget.audios.shuffle();
  }

  evaluationCheckContinue() {
    if (phraseSelected.contains(true) && audioSelected.contains(true)) {
      int indexPhraseTrue =
          phraseSelected.indexWhere((element) => element == true);
      int indexaudioTrue =
          audioSelected.indexWhere((element) => element == true);
      Provider.of<Notifier>(context, listen: false).setOneIsSelcted(true);
    }
  }

  select() {
    if (phraseSelected.contains(true) && audioSelected.contains(true)) {
      int indexPhraseTrue =
          phraseSelected.indexWhere((element) => element == true);
      int indexaudioTrue =
          audioSelected.indexWhere((element) => element == true);
      numberaudioSelected.add(indexaudioTrue);
      numberPhraseSelected.add(indexPhraseTrue);
    }
    phraseSelected = List.filled(widget.motLangues.length, false);
    audioSelected = List.filled(widget.audios.length, false);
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
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: Center(
                child: Column(
                  children: [
                    Container(
                      //color: Colors.black,
                      width: 100,
                      height: 100,
                    ),
                    SizedBox(
                      height: 20,
                    ),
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
                                        phraseSelected[index] = true;
                                        phraseSelectedId = widget
                                            .motLangues[index].id
                                            .toString();
                                        setState(() {
                                          motSonSelectedM =
                                              widget.motLangues[index].id;
                                        });
                                      });
                                      if (phraseSelected.contains(true) &&
                                          audioSelected.contains(true)) {
                                        //Provider.of<Continuer>(context,
                                        //listen: false)
                                        //.setOneIsSelcted(true);
                                        select();
                                        final temp5Data = {
                                          "dictionnaireId": motSonSelectedS,
                                          "contenuLangueId": motSonSelectedM
                                        };
                                        setState(() {
                                          Provider.of<Notifier>(context,
                                                  listen: false)
                                              .addInMotSonSelected(temp5Data);
                                        });
                                      }
                                    }
                                    if (numberaudioSelected.length == widget.audios.length &&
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
                                        widget.motLangues[index]!.mot,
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
                              itemCount: widget.audios.length,
                              itemBuilder: (context, index) {
                                return GestureDetector(
                                  onTap: () {
                                    if (!numberaudioSelected.contains(index)) {
                                      setState(() {
                                        if (audioSelected.contains(true)) {
                                          int indexTrue =
                                              audioSelected.indexWhere(
                                                  (element) => element == true);
                                          audioSelected[indexTrue] = false;
                                        }

                                        audioSelected[index] = true;
                                        audioSelectedId = widget
                                            .audios[index].audio
                                            .toString();
                                        setState(() {
                                          motSonSelectedS =
                                              widget.audios[index].id;
                                        });
                                      });
                                      if (phraseSelected.contains(true) &&
                                          audioSelected.contains(true)) {
                                        //Provider.of<Continuer>(context,
                                        //       listen: false)
                                        //  .setOneIsSelcted(true);
                                        select();
                                        final temp5Data = {
                                          "dictionnaireId": motSonSelectedS,
                                          "contenuLangueId": motSonSelectedM
                                        };
                                        setState(() {
                                          Provider.of<Notifier>(context,
                                                  listen: false)
                                              .addInMotSonSelected(temp5Data);
                                        });
                                      }
                                    }
                                    if (numberaudioSelected.length ==widget.audios.length &&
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
                                        border: audioSelected[index] ||
                                                numberaudioSelected
                                                    .contains(index)
                                            ? Border.all(
                                                color: UtilsColors.myBlue)
                                            : null),
                                    width: 176,
                                    height: 76,
                                    // margin: EdgeInsets.only(left: 10),
                                    child: Center(
                                      child: IconButton(
                                        style: IconButton.styleFrom(
                                          backgroundColor: _isPlayingId == index
                                              ? UtilsColors.myBlueS
                                              : UtilsColors.myBlue,
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(7),
                                          ),
                                        ),
                                        icon: const Icon(
                                          Icons.volume_up,
                                          color: Colors.white,
                                          size: 23,
                                        ),
                                        // onPressed: _playPause(widget.audios[index].audio),
                                        onPressed: () => _playPause(widget.audios[index].audio),
                                      ),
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
            )
          ],
        ),
      ),
    ));
  }
}
