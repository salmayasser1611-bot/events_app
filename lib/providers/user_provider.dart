import 'package:events_app/models/my_user.dart';
import 'package:flutter/cupertino.dart';

class UserProvider extends ChangeNotifier{
  MyUser? currentUser;
  void UpdateUser(MyUser newUser){
    currentUser=newUser;
    ChangeNotifier;
  }
}