import 'package:flutter/material.dart';
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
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
      _contactsRemaining =
          prefs.getInt('ff_contactsRemaining') ?? _contactsRemaining;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  List<ContactStruct> _contacts = [];
  List<ContactStruct> get contacts => _contacts;
  set contacts(List<ContactStruct> value) {
    _contacts = value;
  }

  void addToContacts(ContactStruct value) {
    contacts.add(value);
  }

  void removeFromContacts(ContactStruct value) {
    contacts.remove(value);
  }

  void removeAtIndexFromContacts(int index) {
    contacts.removeAt(index);
  }

  void updateContactsAtIndex(
    int index,
    ContactStruct Function(ContactStruct) updateFn,
  ) {
    contacts[index] = updateFn(_contacts[index]);
  }

  void insertAtIndexInContacts(int index, ContactStruct value) {
    contacts.insert(index, value);
  }

  int _contactsRemaining = 0;
  int get contactsRemaining => _contactsRemaining;
  set contactsRemaining(int value) {
    _contactsRemaining = value;
    prefs.setInt('ff_contactsRemaining', value);
  }

  String _tempEmail = '';
  String get tempEmail => _tempEmail;
  set tempEmail(String value) {
    _tempEmail = value;
  }

  String _verificationToken = '';
  String get verificationToken => _verificationToken;
  set verificationToken(String value) {
    _verificationToken = value;
  }

  bool _isNewUser = false;
  bool get isNewUser => _isNewUser;
  set isNewUser(bool value) {
    _isNewUser = value;
  }

  String _authMethod = '';
  String get authMethod => _authMethod;
  set authMethod(String value) {
    _authMethod = value;
  }

  String _phoneVerificationId = '';
  String get phoneVerificationId => _phoneVerificationId;
  set phoneVerificationId(String value) {
    _phoneVerificationId = value;
  }

  String _phoneNumberForVerification = '';
  String get phoneNumberForVerification => _phoneNumberForVerification;
  set phoneNumberForVerification(String value) {
    _phoneNumberForVerification = value;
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
