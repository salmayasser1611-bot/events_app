import 'package:events_app/auth/log_in/login_navigator.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';

import '../../utils/dialog_utils.dart';

class LoginViewModel extends ChangeNotifier {
  late LoginNavigator loginNavigator;
  void login(String email ,String password)async
  {
   loginNavigator.showMyLoading();
    try {
      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: email,
          password: password
      );
   /*   var user= await  FirebaseUtils.readUserFromFireStore(credential.user?.uid??"");
      if(user==null)
        return;
      var userProvider=Provider.of<UserProvider>(context,listen: false);
      userProvider.UpdateUser(user);
      var eventListProvider=Provider.of<EventListProvider>(context,listen: false);
      eventListProvider.changeSelectedIndex(0, user.ID)

    */
     loginNavigator.hideLoading();
      loginNavigator.showMyMessage("Login Successfully");
    } on FirebaseAuthException catch (e) {
     loginNavigator.hideLoading();
      if (e.code == 'user-not-found') {
        loginNavigator.showMyMessage(
          "user not found"
        );
      } else if (e.code == 'wrong-password') {
        loginNavigator.showMyMessage(
            "Wrong Password");
      }
    }
    catch(e){
      loginNavigator.hideLoading();
     loginNavigator.showMyMessage(
         e.toString());
    }
  }
}