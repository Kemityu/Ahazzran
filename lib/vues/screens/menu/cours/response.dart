import 'package:app/vues/stateManagement/changeNotifier.dart';
import 'package:app/vues/utils/color.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ResponseAfterCheckAnswer extends StatefulWidget {
  final String? isCorrect;
  final String correctAnswer;
  final VoidCallback toContinue;

  const ResponseAfterCheckAnswer(
      {super.key,
      this.isCorrect,
      required this.correctAnswer,
      required this.toContinue});

  @override
  _ResponseAfterCheckAnswerState createState() {
    return _ResponseAfterCheckAnswerState();
  }
}

class _ResponseAfterCheckAnswerState extends State<ResponseAfterCheckAnswer> {
  final AudioPlayer _player = AudioPlayer();
  bool _isPlaying = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return widget.isCorrect == "echec"
        ? Positioned(
            width: screenWidth,
            height: 165,
            bottom: 0,
            child: Container(
                decoration: BoxDecoration(
                  color: UtilsColors.myBlue,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(10.0),
                    topRight: Radius.circular(10.0),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.25),
                      blurRadius: 30,
                    ),
                  ],
                ),
                padding:
                    EdgeInsets.only(left: 10, top: 7, bottom: 3, right: 10),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Erreur !',
                              style: TextStyle(
                                fontFamily: 'Montserrat',
                                fontWeight: FontWeight.w800,
                                fontSize: 18,
                                color: UtilsColors.white,
                              ),
                            ),
                            const SizedBox(
                              height: 5,
                            ),
                            Expanded(child: Row(
                              children: [
                                IconButton(
                                  style: ButtonStyle(
                                    backgroundColor:
                                        WidgetStateProperty.all<Color>(
                                            UtilsColors.myBlueS),
                                    shape: WidgetStateProperty.all<
                                        RoundedRectangleBorder>(
                                      RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(7),
                                      ),
                                    ),
                                    minimumSize: WidgetStateProperty.all<Size>(
                                      const Size(5, 5),
                                    ),
                                  ),
                                  icon: Icon(
                                    Icons.volume_up,
                                    color: UtilsColors.white,
                                    size: 23,
                                  ),
                                  onPressed: () async {
                                    try {
                                      if (_isPlaying) {
                                        await _player.stop();
                                        setState(() {
                                          _isPlaying = false;
                                        });
                                      } else {
                                        await _player.play(
                                            AssetSource('sons/mecano.mp3'));
                                        setState(() {
                                          _isPlaying = true;
                                        });
                                      }
                                    } catch (e) {
                                      print(
                                          'Erreur lors du chargement de la source audio : $e');
                                    }
                                  },
                                ),
                                Text(
                                  "La bonne réponse est: ",
                                  textAlign: TextAlign.left,
                                  style: TextStyle(
                                    fontFamily: 'Montserrat',
                                    fontWeight: FontWeight.w500,
                                    fontSize: 16,
                                    color: UtilsColors.white,
                                  ),
                                ),
                              ],
                            )),
                            Text(widget.correctAnswer,
                                textAlign: TextAlign.left,
                                style: TextStyle(
                                  fontFamily: 'Montserrat',
                                  fontStyle: FontStyle.italic,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 16,
                                  color: UtilsColors.white,
                                )),
                            const SizedBox(
                              height: 5,
                            ),
                          ],
                        ),
                      ),
                      ElevatedButton(
                        style: ButtonStyle(
                          backgroundColor:
                              WidgetStateProperty.resolveWith<Color>(
                            (Set<WidgetState> states) {
                              return UtilsColors.myBlueS;
                            },
                          ),
                          shape:
                              WidgetStateProperty.all<RoundedRectangleBorder>(
                            RoundedRectangleBorder(
                              borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(6),
                                  topRight: Radius.circular(6)),
                            ),
                          ),
                          minimumSize: WidgetStateProperty.all<Size>(
                            const Size(400, 40),
                          ),
                        ),
                        onPressed: () {
                          Provider.of<Notifier>(context, listen: false)
                              .setAnswer(false);

                          widget.toContinue();
                        },
                        child: Text(
                          'Continuer',
                          style: TextStyle(
                            fontFamily: 'Montserrat',
                            fontWeight: FontWeight.w500,
                            fontSize: 18,
                            color: UtilsColors.white,
                          ),
                        ),
                      ),
                    ])))
        : Positioned(
            width: screenWidth,
            height: MediaQuery.of(context).size.height * 0.16,
            bottom: 0,
            child: Container(
                decoration: BoxDecoration(
                  color: UtilsColors.myBlue,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(10.0),
                    topRight: Radius.circular(10.0),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.25),
                      blurRadius: 30,
                    ),
                  ],
                ),
                padding:
                    EdgeInsets.only(left: 10, top: 7, bottom: 3, right: 10),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Excellent !',
                                style: TextStyle(
                                  fontFamily: 'Montserrat',
                                  fontWeight: FontWeight.w800,
                                  fontSize: 18,
                                  color: UtilsColors.white,
                                ),
                              ),
                              const SizedBox(
                                height: 5,
                              ),
                              Text(
                                "Continue comme ça...",
                                textAlign: TextAlign.left,
                                style: TextStyle(
                                  fontFamily: 'Montserrat',
                                  fontWeight: FontWeight.w300,
                                  fontSize: 16,
                                  color: UtilsColors.white,
                                ),
                              ),
                              const SizedBox(
                                height: 5,
                              ),
                            ]),
                      ),
                      ElevatedButton(
                        style: ButtonStyle(
                          backgroundColor:
                              WidgetStateProperty.resolveWith<Color>(
                            (Set<WidgetState> states) {
                              return UtilsColors.myBlueS;
                            },
                          ),
                          shape:
                              WidgetStateProperty.all<RoundedRectangleBorder>(
                            RoundedRectangleBorder(
                              borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(6),
                                  topRight: Radius.circular(6)),
                            ),
                          ),
                          minimumSize: WidgetStateProperty.all<Size>(
                            const Size(400, 40),
                          ),
                        ),
                        onPressed: () {
                          
                          Provider.of<Notifier>(context, listen: false)
                              .setAnswer(false);

                          widget.toContinue();
                        },
                        child: Text(
                          'Continuer',
                          style: TextStyle(
                            fontFamily: 'Montserrat',
                            fontWeight: FontWeight.w500,
                            fontSize: 18,
                            color: UtilsColors.white,
                          ),
                        ),
                      ),
                    ])));
  }
}
