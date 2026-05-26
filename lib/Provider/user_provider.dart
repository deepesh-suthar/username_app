import 'package:flutter/material.dart';

class UserProvider extends ChangeNotifier{
  String userName;

  UserProvider({this.userName='Provider'});

  void changeUserName({required String newUserName}) {
    userName=newUserName;
    notifyListeners();
  }
}