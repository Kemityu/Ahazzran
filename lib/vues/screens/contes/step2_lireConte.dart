import 'package:app/vues/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class Step2_LireConte extends StatefulWidget {
  final Function(String, String, String, bool) comeBackStep;
  final String nom;
  final String contenu;
  final String audio;
  final bool like;

  Step2_LireConte({
    super.key,
    required this.comeBackStep,
    required this.nom,
    required this.contenu,
    required this.audio,
    required this.like,
  });

  @override
  _Step2_LireConte createState() => _Step2_LireConte();
}

class _Step2_LireConte extends State<Step2_LireConte> {
  final ScrollController _controller = ScrollController();
  final FlutterTts _flutterTts = FlutterTts();
  bool _isSpeaking = false;
  bool _isBegin = false;
    String _textToSpeak = "";


  @override
  void initState() {
    super.initState();
    _flutterTts.setLanguage("en-FR");
    _flutterTts.setSpeechRate(0.5);
    _flutterTts.setStartHandler(() {
      setState(() {
        _isSpeaking = true;
      });
    });
    _flutterTts.setCompletionHandler(() {
      setState(() {
        _isSpeaking = false;
      });
    });
    _flutterTts.setPauseHandler(() {
      setState(() {
        _isSpeaking = false;
      });
    });
  }

  Future<void> _speak(String text) async {
    if (_isSpeaking) {
      await _flutterTts.stop();
    }
    setState(() {
      _textToSpeak = text;
    });
    await _flutterTts.speak(_textToSpeak);
  }

  Future<void> _pause() async {
    await _flutterTts.stop();
    setState(() {
      _isSpeaking = false;
    });
  }

  Future<void> _resume() async {
    await _speak(_textToSpeak);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(15),
      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.height - 100, // Ajustez selon vos besoins
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 20),
          
          Row(
            children: [
              Container(
            width: 300,
            child: Text(
                widget.nom,
                textAlign: TextAlign.left,
                style: TextStyle(
                  fontFamily: 'MontserratA',
                  fontWeight: FontWeight.w700,
                  color: UtilsColors.black,
                  fontSize: 24,
                ),
              ),
          ),
              
              Expanded(child: SizedBox()),
              Image.asset(
                'assets/imgs/case1.png',
                width: 80,
              ),
            ],
          ),
          SizedBox(height: 20),
          Expanded(
            child: Container(
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                color: UtilsColors.backgroundColor,
                borderRadius: BorderRadius.all(Radius.circular(10)),
                boxShadow: [
                  // BoxShadow properties if needed
                ],
              ),
              child: Stack(
                children: [
                  Scrollbar(
                    controller: _controller,
                    thickness: 8.0,
                    radius: Radius.circular(10),
                    thumbVisibility: true,
                    child: SingleChildScrollView(
                      controller: _controller,
                      scrollDirection: Axis.vertical,
                      padding: const EdgeInsets.all(16.0),
                      child: Text(
                        widget.contenu,
                        textAlign: TextAlign.left,
                        style: TextStyle(
                          fontFamily: 'Montserrat',
                          fontWeight: FontWeight.w400,
                          color: UtilsColors.black,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 20),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 20),
            margin: EdgeInsets.symmetric(horizontal: 60),
            width: MediaQuery.of(context).size.width,
            height: 70,
            decoration: BoxDecoration(
              color: UtilsColors.black.withOpacity(0.2),
              borderRadius: BorderRadius.all(Radius.circular(10)),
            ),
            child: Row(
              children: [
                IconButton(
                  onPressed: () => widget.comeBackStep('', '', '', true),
                  icon: Align(
                    alignment: Alignment.centerLeft,
                    child: Icon(
                      Icons.arrow_back_rounded,
                      color: UtilsColors.myBlueS,
                      size: 40,
                    ),
                  ),
                ),
                Expanded(child: SizedBox()),
                IconButton(
                  onPressed: () {},
                  icon: Align(
                    alignment: Alignment.center,
                    child: Icon(
                      Icons.play_arrow_rounded,
                      color: UtilsColors.myBlueS,
                      size: 50,
                    ),
                  ),
                ),
                Expanded(child: SizedBox()),
                IconButton(
                  onPressed: () {
                    if(!_isBegin && !_isSpeaking){
                      setState(() {
                        _isSpeaking = true;
                        _isBegin = true;
                      });
                      _speak(widget.contenu);
                    } else if (_isBegin && _isSpeaking){
                      setState(() {
                        _isSpeaking = false;
                        _isBegin = true;
                      });
                      _pause();
                    } else if (_isBegin && !_isSpeaking){
                      setState(() {
                        _isSpeaking = true;
                        _isBegin = true;
                      });
                      _resume();
                    }
                  },
                  icon: Align(
                    alignment: Alignment.centerRight,
                    child: Icon(
                      widget.like ? Icons.favorite : Icons.favorite_border,
                      color: UtilsColors.myBlueS,
                      size: 40,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
