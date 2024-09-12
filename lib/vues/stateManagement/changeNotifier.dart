import 'package:flutter/material.dart';

class Notifier extends ChangeNotifier {
  int _currentIndexData = 0;
  int get currentIndexData => _currentIndexData;
  int _selectedBoxIndex = 100;
  int get selectedBoxIndex => _selectedBoxIndex;
  bool answer = false;
  String _correctAnswer = '';
  String get correctAnswer => _correctAnswer;
  bool _allIsSelcted = false;
  bool _oneIsSelcted = false;
  bool get allIsSelcted => _allIsSelcted;
  bool get oneIsSelcted => _oneIsSelcted;
  bool _isRecordingCompleted = false;
  bool get isRecordingCompleted => _isRecordingCompleted;

  // For verifications only
  //TEMP1 & TEMP2
  int _selectedBoxId = 109;
  int get selectedBoxId => _selectedBoxId;
  void selectedBoxIdChange(int z) {
    _selectedBoxId = z;
    notifyListeners();
  }

  //TEMP3
  String _filePath = '';
  String get filePath => _filePath;
  void filePathChange(String z) {
    _filePath = z;
    notifyListeners();
  }
  //TEMP4
  List<dynamic> _motImageSelected = [];
  List<dynamic> motImageSelected() {
    return _motImageSelected;
  }

  void addInMotImageSelected(dynamic value) {
    _motImageSelected.add(value);
    notifyListeners();
  }

  void renitializeMotImageSelected() {
    _motImageSelected = [];
    notifyListeners();
  }

  //TEMP5
  List<dynamic> _motSonSelected = [];
  List<dynamic> motSonSelected() {
    return _motSonSelected;
  }

  void addInMotSonSelected(dynamic value) {
    _motSonSelected.add(value);
    notifyListeners();
  }

  void renitializeMotSonSelected() {
    _motSonSelected = [];
    notifyListeners();
  }

  // End for verification
  var itemQuiz1Selected = false;
  void setAnswer(bool z) {
    answer = z;
    notifyListeners();
  }

  void setAllIsSelcted(bool z) {
    _allIsSelcted = z;
    notifyListeners();
  }

  void setOneIsSelcted(bool z) {
    _oneIsSelcted = z;
    notifyListeners();
  }

  void incrementCurrentIndexData() {
    _currentIndexData++;
    notifyListeners();
  }

  void setCorrectAnswer(String answer) {
    _correctAnswer = answer;
    notifyListeners();
  }

  void actived(int i) {
    _selectedBoxIndex = i;
    notifyListeners();
  }

  void setRecordingCompleted(bool value) {
    _isRecordingCompleted = value;
    notifyListeners();
  }

  void reset() {
    _isRecordingCompleted = false;
    notifyListeners();
  }
}