import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:events_app/utils/toast_utils.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../generated/l10n.dart';
import '../models/event.dart';
import '../utils/firebase_utils.dart';

class EventListProvider extends ChangeNotifier {
  List<String>eventNameList=[];
  List<Event>eventsList=[];
  List<Event>filterList=[];
  List<Event>favoriteList=[];
  int selectedIndex=0;
  void getEventNameList(BuildContext context){
    eventNameList=[
      S.of(context).all,
      S.of(context).sport,
      S.of(context).birthday,
      S.of(context).meeting,
      S.of(context).exhibtion,
      S.of(context).bookClub,];
  }
  void getAllEventFromFireStore(String uID)async
  {
    QuerySnapshot<Event>querySnapshot=await FirebaseUtils.getEventCollection(uID).
    orderBy("eventTime").
    get();
     eventsList=querySnapshot.docs.map((doc) => doc.data()).toList();
    filterList=eventsList;
  notifyListeners();
  }
  void changeSelectedIndex(int newSelectedIndex,String uID){
    selectedIndex=newSelectedIndex;
    selectedIndex==0?getAllEventFromFireStore(uID):
        getFilterEventList(uID);
    notifyListeners();
  }
  void getFilterEventList(String uID)async{
var querySnapshot= await FirebaseUtils.getEventCollection(uID).get();
var eventsList= querySnapshot.docs.map((querySnapshot) => querySnapshot.data(),).toList();
 filterList=eventsList.where((event) =>
event.eventName==eventNameList[selectedIndex] )
    .toList();
notifyListeners();
  }
  void updateIsFavorite(Event event,String uID){
    FirebaseUtils.getEventCollection(uID)
        .doc(event.id).
  update({"isFavorite":!event.isFavorite}).
        then((value) {
      selectedIndex==0?getAllEventFromFireStore(uID):
      getFilterEventList(uID);
      getAllFavoriteEvents(uID);
      ToastUtils.toastMessage(
          message:"event updated successfully" ,
          backgroundColor: Colors.green,
          textColor: Colors.white);
        },).
    timeout(Duration(seconds: 1),
        onTimeout: (){
      selectedIndex==0?getAllEventFromFireStore(uID):
          getFilterEventList(uID);
      getAllFavoriteEvents(uID);
      ToastUtils.toastMessage(
          message:"event updated successfully" ,
          backgroundColor: Colors.green,
          textColor: Colors.white);
        });
    notifyListeners();
}
void getAllFavoriteEvents(String uID)async
{
var querySnapshot=await FirebaseUtils.getEventCollection(uID)
     .orderBy("eventDate").
     where("isFavorite",isEqualTo: true).
      get();
 favoriteList=querySnapshot.docs.
map((docs) => docs.data()).toList();
 notifyListeners();

}
}