import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';
import 'dart:convert';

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
      _emailsingin = prefs.getString('ff_emailsingin') ?? _emailsingin;
    });
    _safeInit(() {
      _totalprice = prefs.getDouble('ff_totalprice') ?? _totalprice;
    });
    _safeInit(() {
      _totalitems = prefs.getInt('ff_totalitems') ?? _totalitems;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  String _emailsingin = '';
  String get emailsingin => _emailsingin;
  set emailsingin(String value) {
    _emailsingin = value;
    prefs.setString('ff_emailsingin', value);
  }

  int _productqty = 0;
  int get productqty => _productqty;
  set productqty(int value) {
    _productqty = value;
  }

  double _totalprice = 0.0;
  double get totalprice => _totalprice;
  set totalprice(double value) {
    _totalprice = value;
    prefs.setDouble('ff_totalprice', value);
  }

  int _totalitems = 0;
  int get totalitems => _totalitems;
  set totalitems(int value) {
    _totalitems = value;
    prefs.setInt('ff_totalitems', value);
  }

  bool _issearch = false;
  bool get issearch => _issearch;
  set issearch(bool value) {
    _issearch = value;
  }

  DateTime? _deliverydate = DateTime.fromMillisecondsSinceEpoch(1769620320000);
  DateTime? get deliverydate => _deliverydate;
  set deliverydate(DateTime? value) {
    _deliverydate = value;
  }

  String _deliverynote = '';
  String get deliverynote => _deliverynote;
  set deliverynote(String value) {
    _deliverynote = value;
  }

  DateTime? _deliveryTime = DateTime.fromMillisecondsSinceEpoch(1769621760000);
  DateTime? get deliveryTime => _deliveryTime;
  set deliveryTime(DateTime? value) {
    _deliveryTime = value;
  }

  String _orderId = '';
  String get orderId => _orderId;
  set orderId(String value) {
    _orderId = value;
  }

  String _selectedcategorie = '';
  String get selectedcategorie => _selectedcategorie;
  set selectedcategorie(String value) {
    _selectedcategorie = value;
  }

  List<dynamic> _listcategoriy = [
    jsonDecode(
        '{\"nom\":\"Homme\",\"image\":\"https://img.ltwebstatic.com/images3_pi/2023/08/28/15/169318887068e8d858bf3676d7257df7cf871160f4_thumbnail_750x999.jpg\"}'),
    jsonDecode(
        '{\"nom\":\"Beauté\",\"image\":\"https://img.ltwebstatic.com/images3_pi/2024/09/25/48/17272586690d20f6b898caefd402c284035ba4ba66_thumbnail_405x552.jpg\"}')
  ];
  List<dynamic> get listcategoriy => _listcategoriy;
  set listcategoriy(List<dynamic> value) {
    _listcategoriy = value;
  }

  void addToListcategoriy(dynamic value) {
    listcategoriy.add(value);
  }

  void removeFromListcategoriy(dynamic value) {
    listcategoriy.remove(value);
  }

  void removeAtIndexFromListcategoriy(int index) {
    listcategoriy.removeAt(index);
  }

  void updateListcategoriyAtIndex(
    int index,
    dynamic Function(dynamic) updateFn,
  ) {
    listcategoriy[index] = updateFn(_listcategoriy[index]);
  }

  void insertAtIndexInListcategoriy(int index, dynamic value) {
    listcategoriy.insert(index, value);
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
