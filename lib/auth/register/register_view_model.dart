import 'package:events_app/auth/register/register_navigator.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';

import '../../utils/dialog_utils.dart';

class RegisterViewModel extends ChangeNotifier {
  late RegisterNavigator registerNavigator;

  // todo: hold data
  //todo:handle logic
  void register(String email,String password)async{
    registerNavigator.hideMyloading();
    try {
      final credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
     /* MyUser myUser=MyUser(
          ID:credential.user?.uid??"" ,
          name: nameController.text,
          email: emailController.text);
      await FirebaseUtils.addUserToFireStore(myUser);
      */
    registerNavigator.hideMyloading();
    registerNavigator.showMyMessage("register successfully");
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        registerNavigator.hideMyloading();
       registerNavigator.showMyMessage("password Provided is too weak");

      } else if (e.code == 'email-already-in-use') {
      registerNavigator.hideMyloading();
        registerNavigator.showMyMessage("Email already exists");
      }
    } catch (e) {
      registerNavigator.hideMyloading();
     registerNavigator.showMyMessage(e.toString());
    }
    }
  }
