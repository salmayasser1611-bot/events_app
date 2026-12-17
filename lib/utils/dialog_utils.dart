import 'dart:nativewrappers/_internal/vm/lib/ffi_allocation_patch.dart';

import 'package:events_app/utils/app_colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class DialogUtils {
  static void showLoading({required BuildContext context}){
    showDialog(context: context,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
          content: Row(
            children: [
              CircularProgressIndicator(
                color: Theme.of(context).cardColor,),
              Text("Loading",
              style: Theme.of(context).textTheme.headlineLarge,)
            ],
          ),
        ));

}
static void showMessage({required BuildContext context,
  required String message,
  String? tittle,
 String? positiveActionName,
  VoidCallback? positiveAction,
  String? negativeActionName,
  VoidCallback? negativeAction
})  {
    List<Widget>actions=[];
    if(positiveActionName!=null)
     actions.add(
         TextButton(onPressed: (){
           Navigator.pop(context);
           positiveAction?.call;
         },
             child: Text(positiveActionName)));
    if(negativeActionName!=null)
      actions.add(
          TextButton(onPressed: (){
            Navigator.pop(context);
            positiveAction?.call;
          },
              child: Text(negativeActionName)));
    showDialog(context: context,
        builder:(context) => AlertDialog(
          content:Text(message,
          style: Theme.of(context).textTheme.headlineLarge,),
          title: Text(tittle??"",
          style: Theme.of(context).textTheme.headlineMedium,),
          actions: actions
        )
    );

}
}