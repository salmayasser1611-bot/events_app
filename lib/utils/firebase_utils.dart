import 'dart:ffi';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:events_app/models/event.dart';
import 'package:events_app/models/my_user.dart';
import 'package:firebase_core/firebase_core.dart';

class FirebaseUtils {
  static CollectionReference<Event> getEventCollection(String uID){
    return getUserCollection().doc(uID).
    collection(Event.collectionName).
    withConverter<Event>(
      fromFirestore: (snapshot, options) => Event.fromFirestore(snapshot.data()!),
      toFirestore: (event, options) =>event.toFirestore() ,);
  }
  static Future<void> addEventToFirestore( Event event,String uID){
    var collectionRef=getEventCollection(uID);
    var docRef=collectionRef.doc();
    event.id=docRef.id;
    return docRef.set(event);
  }
  static CollectionReference<MyUser> getUserCollection(){
  return  FirebaseFirestore.instance.collection(MyUser.collectionName).
  withConverter<MyUser>(fromFirestore: (snapshot, options) =>
      MyUser.fromFireStore(snapshot.data()!),
      toFirestore: (myUser, options) =>myUser.toFireStore(myUser));

  }
  static Future<void> addUserToFireStore(MyUser myUser){
     return getUserCollection().doc(myUser.ID).set(myUser);
  }
  static Future<MyUser?> readUserFromFireStore(String ID)async
  {
   var querySnapshot=  await getUserCollection().doc(ID).get();
   return querySnapshot.data();
  }
}