import 'package:app/models/cours_output_model.dart';

import '../../../../models/evaluation_output_model.dart';
import '../../../stateManagement/changeNotifier.dart';
import '../../../utils/color.dart';
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:provider/provider.dart';

class Template1 extends StatefulWidget {
  List<Mot> propositions;
  String correctAudio;
  String correctMotLangue;
  List<MotsForCour> proposition1;

  Template1({
    required this.correctMotLangue,
    required this.correctAudio,
    required this.propositions,
    required this.proposition1,
  });

  @override
  _Template1 createState() => _Template1();
}

class _Template1 extends State<Template1> {
  final AudioPlayer _player = AudioPlayer();
  bool _isPlaying = false;

  void _logError(String message) {
    print('Error: $message');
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
  }

  @override
  Widget build(BuildContext context) {
    print('Correct Mot Langue: ${widget.proposition1}');
  print('Correct Audio: ${widget.propositions}');
    return Expanded(
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(50.0),
            topRight: Radius.circular(50.0),
          ),
        ),
        width: 390,
        height: 678,
        child: Column(children: [
          const SizedBox(
            height: 30,
          ),

          Container(
            decoration: BoxDecoration(
              border: Border.all(color: UtilsColors.myBlue, width: 2),
              borderRadius: BorderRadius.circular(10),
            ),
            padding: EdgeInsets.symmetric(horizontal: 5, vertical: 0),
            width: 261,
            height: 60,
            alignment: Alignment.center,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                if (widget.correctAudio != '')
                  IconButton(
                      style: IconButton.styleFrom(
                        backgroundColor: UtilsColors.myBlue,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(7),
                        ),
                      ),
                      icon: const Icon(
                        Icons.volume_up,
                        color: Colors.white,
                        size: 23,
                      ),
                      onPressed: () => _playPause(widget.correctAudio)),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    widget.correctMotLangue ?? "rien",
                    style: TextStyle(
                        fontFamily: 'Montserrat',
                        fontWeight: FontWeight.w500,
                        color: UtilsColors.black,
                        fontSize: 16),
                    textAlign: widget.correctAudio != ''
                        ? TextAlign.left
                        : TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          Container(
            //color: UtilsColors.black,
            width: 120,
            height: 120,
          ),

          // Expanded(child: SizedBox()),
          // const SizedBox(height: 0),
          Expanded(
              child: ListView.builder(
                  itemCount:  widget.propositions.isEmpty? widget.proposition1.length:widget.propositions.length,
                  itemBuilder: (context, index) {
                    return GestureDetector(onTap: () {
                      setState(() {
                        Provider.of<Notifier>(context, listen: false)
                            .actived(index);
                        print(Provider.of<Notifier>(context, listen: false)
                            .selectedBoxIndex);
                        print(widget.propositions.isEmpty? widget.proposition1[index].id:widget.propositions[index].id);
                        Provider.of<Notifier>(context, listen: false)
                            .selectedBoxIdChange(widget.propositions.isEmpty? widget.proposition1[index].id:widget.propositions[index].id);
                      });
                    }, child:
                        Consumer<Notifier>(builder: (context, notifier, child) {
                      return Container(
                        margin: const EdgeInsets.symmetric(
                            vertical: 5.0, horizontal: 16.0),
                        decoration: BoxDecoration(
                          color: notifier.selectedBoxIndex == index
                              ? UtilsColors.green
                              : UtilsColors.myBlue,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.25),
                              blurRadius: 4,
                            ),
                          ],
                          borderRadius: BorderRadiusDirectional.circular(10),
                        ),
                        width: 326,
                        height: 52,
                        alignment: Alignment.center,
                        padding: const EdgeInsets.all(12),
                        child: Text(
                         widget.propositions.isEmpty? widget.proposition1[index].mot:widget.propositions[index].mot,
                          style: TextStyle(
                              fontFamily: 'Montserrat',
                              fontWeight: FontWeight.w700,
                              color: UtilsColors.white,
                              fontSize: 16),
                        ),
                      );
                    }));
                  })),
          const SizedBox(height: 10)
        ]),
      ),
    );
  }
}
