import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      _isIncomeSelected =
          prefs.getBool('ff_isIncomeSelected') ?? _isIncomeSelected;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  bool _isIncomeSelected = false;
  bool get isIncomeSelected => _isIncomeSelected;
  set isIncomeSelected(bool value) {
    _isIncomeSelected = value;
    prefs.setBool('ff_isIncomeSelected', value);
  }

  String _selectedAccount = '';
  String get selectedAccount => _selectedAccount;
  set selectedAccount(String value) {
    _selectedAccount = value;
  }

  String _selectedCategory = '';
  String get selectedCategory => _selectedCategory;
  set selectedCategory(String value) {
    _selectedCategory = value;
  }

  String _tempImageUrl = '';
  String get tempImageUrl => _tempImageUrl;
  set tempImageUrl(String value) {
    _tempImageUrl = value;
  }

  String _tempUID = '';
  String get tempUID => _tempUID;
  set tempUID(String value) {
    _tempUID = value;
  }

  double _tempCashTotal = 0.0;
  double get tempCashTotal => _tempCashTotal;
  set tempCashTotal(double value) {
    _tempCashTotal = value;
  }

  double _tempVisaTotal = 0.0;
  double get tempVisaTotal => _tempVisaTotal;
  set tempVisaTotal(double value) {
    _tempVisaTotal = value;
  }

  double _tempMastercardTotal = 0.0;
  double get tempMastercardTotal => _tempMastercardTotal;
  set tempMastercardTotal(double value) {
    _tempMastercardTotal = value;
  }

  double _amountToIncrementTemp = 0.0;
  double get amountToIncrementTemp => _amountToIncrementTemp;
  set amountToIncrementTemp(double value) {
    _amountToIncrementTemp = value;
  }

  double _currentAmountInput = 0.0;
  double get currentAmountInput => _currentAmountInput;
  set currentAmountInput(double value) {
    _currentAmountInput = value;
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}
