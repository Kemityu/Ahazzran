import 'dart:async';
import 'dart:convert';
import 'dart:io';
import '../../../../services/dataServices/niveau_api_service.dart';
import '../../../stateManagement/changeNotifier.dart';
import '../../../utils/color.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sound_record/flutter_sound_record.dart';
import 'package:provider/provider.dart';
import 'package:audio_waveforms/audio_waveforms.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:http/http.dart' as http;

class Template3 extends StatefulWidget {
  final String audio;
  final String enonce;

  const Template3({
    super.key,
    required this.enonce,
    required this.audio,
  });

  @override
  _Template3 createState() => _Template3();
}

class _Template3 extends State<Template3> with NiveauApiService {
  final FlutterSoundRecord _audioRecorder = FlutterSoundRecord();
  String? _filePathh;
  final AudioPlayer _player = AudioPlayer();
  late RecorderController recorderController;
  bool _isRecording = false;
  bool _isPlaying = false;
  bool isLoading = false;
  String? _recordingPath;
  Timer? _updateTimer;

  @override
  void initState() {
    super.initState();
    _initializeController();
    //_requestPermissions();
  }

  void _initializeController() {
    recorderController = RecorderController()
      ..androidEncoder = AndroidEncoder.aac
      ..androidOutputFormat = AndroidOutputFormat.mpeg4
      ..iosEncoder = IosEncoder.kAudioFormatMPEG4AAC
      ..sampleRate = 44100
      ..bitRate = 128000;
  }

  // Future<void> _requestPermissions() async {
  //   await [
  //     Permission.microphone,
  //     Permission.storage
  //   ].request();
  // }

  void _logError(String message) {
    print('Error: $message');
  }

  void _startUpdateTimer() {
    _updateTimer = Timer.periodic(const Duration(milliseconds: 50), (timer) {
      if (!_isRecording) {
        timer.cancel();
        _updateTimer = null;
      } else {
        setState(() {});
      }
    });
  }

  void _startRecording() async {
    try {
      if (await recorderController.checkPermission()) {
        await recorderController.record();
        await _audioRecorder.start();
        setState(() {
          _isRecording = true;
        });
        _startUpdateTimer();
        print("Debut de l'enregistrement");
      } else {
        _logError("Erreur sur l'autorisation du microphone");
      }
    } catch (e) {
      _logError("Erreur sur l'enregistrement: $e");
    }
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

  void _stopRecording() async {
    try {
      _updateTimer?.cancel();
      //_recordingPath = await recorderController.stop();
      _filePathh = await _audioRecorder.stop();
      await recorderController.stop();
      //testApi();
      setState(() {
        _isRecording = false;
      });
      if (_filePathh != null) {
        print("Enregistrement sauvegardé: $_filePathh");
        // Mettre à jour l'état dans le Provider
        Provider.of<Notifier>(context, listen: false)
            .setRecordingCompleted(true);
        Provider.of<Notifier>(context, listen: false)
            .filePathChange(_filePathh!);
        //File audioFile = File(_recordingPath!);
        // _uploadAudio(audioFile, widget.audio);
      }
    } catch (e) {
      _logError("Erreur lors de l'arrêt de l'enregistrement: $e");
    }
  }

  void _toggleRecording() {
    if (_isRecording) {
      _stopRecording();
    } else {
      _startRecording();
    }
  }

  @override
  void dispose() {
    _updateTimer?.cancel();
    recorderController.dispose();
    _player.dispose();
    super.dispose();
  }

  // testApi() async {
  //   await getNiveauTestEvaluation('[{"templateId":5,"reponses":[{"dictionnaireId":5,"dictionnaireIdSelected":5},{"dictionnaireId":6,"dictionnaireIdSelected":6},{"dictionnaireId":7,"dictionnaireIdSelected":7},{"dictionnaireId":8,"dictionnaireIdSelected":8}]},{"templateId":2,"contenuLangueId":6,"dictionnaireIdSelected":6},{"templateId":4,"reponses":[{"dictionnaireId":9,"dictionnaireIdSelected":6},{"dictionnaireId":8,"dictionnaireIdSelected":8},{"dictionnaireId":7,"dictionnaireIdSelected":9},{"dictionnaireId":6,"dictionnaireIdSelected":7}]},{"templateId":1,"contenuLangueId":5,"dictionnaireIdSelected":8}]', _filePathh);
  // }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Consumer<Notifier>(
      builder: (context, continuer, child) {
        return Expanded(
          child: Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(50.0),
                topRight: Radius.circular(50.0),
              ),
            ),
            width: screenWidth,
            height: screenHeight,
            child: Column(
              children: <Widget>[
                const SizedBox(height: 30),
                Container(
                  decoration: BoxDecoration(
                      //color: Color.fromARGB(255, 0, 0, 0),
                      ),
                  width: 100,
                  height: screenHeight * 1 / 6,
                ),
                // const SizedBox(height: 30),
                Container(
                  decoration: BoxDecoration(
                    color: UtilsColors.myBlue,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  width: screenWidth * 1 / 2,
                  height: screenHeight * 1 / 4,
                  margin: const EdgeInsets.all(20.0),
                  child: Center(
                    child: IconButton(
                      style: IconButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      icon: Icon(
                        isLoading ? Icons.volume_down : Icons.volume_up,
                        color: Colors.white,
                        size: screenHeight * 1 / 10,
                      ),
                      onPressed: () => _playPause(widget.audio),
                    ),
                  ),
                ),
                const SizedBox(height: 50),
                Container(
                  height: screenHeight * 0.06,
                  width: screenWidth * 0.8,
                  decoration: BoxDecoration(
                    color: UtilsColors.myBlue,
                    borderRadius: BorderRadius.circular(31),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.2),
                        spreadRadius: 2,
                        blurRadius: 5,
                        offset: const Offset(0, 3),
                      )
                    ],
                  ),
                  child: Row(
                    children: [
                      const SizedBox(width: 10),
                      Expanded(
                        child: AudioWaveforms(
                          enableGesture: true,
                          size: const Size(250, 40),
                          recorderController: recorderController,
                          waveStyle: WaveStyle(
                            waveColor: UtilsColors.white,
                            extendWaveform: true,
                            showDurationLabel: false,
                            spacing: 5,
                            waveThickness: 2,
                            showBottom: false,
                            showMiddleLine: false,
                            scaleFactor: 80,
                          ),
                          padding: const EdgeInsets.only(left: 18),
                          margin: const EdgeInsets.symmetric(horizontal: 15),
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.symmetric(horizontal: 3),
                        width: screenWidth * 0.1,
                        height: screenHeight * 0.1,
                        decoration: ShapeDecoration(
                          color: UtilsColors.white,
                          shape: const CircleBorder(),
                        ),
                        child: IconButton(
                          icon: Icon(_isRecording ? Icons.mic : Icons.mic_none),
                          color: UtilsColors.myBlue,
                          onPressed: _toggleRecording,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
