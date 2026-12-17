import 'dart:core';

class Event {
  static String collectionName="Events";
   String id;
   String tittle;
  String description;
   String eventTime;
  String eventName;
   String eventImage;
  DateTime eventDate;
  bool isFavorite;
  Event({
    this.id="",
   required this.tittle,
    required this.description,
  required this.eventTime,
    required this.eventName,
    required this.eventImage,
    required this.eventDate,
    this.isFavorite=false
});
  Event.fromFirestore(Map<String,dynamic>data):this(
    id: data["id"] as String,
    tittle: data["tittle"] as String,
    description: data["description"] as String,
    eventTime: data["eventTime"] as String,
    eventName: data["eventName"] as String,
    eventImage: data["eventImage"] as String,
    eventDate: data["eventDate"],
    isFavorite: data["isFavorite"] as bool
  );
  Map<String,dynamic>toFirestore(){
    return {
      "id":id,
      "title":tittle,
      "description":description,
      "eventTime":eventTime,
      "eventName":eventName,
      "eventImage":eventImage,
      "eventDate" :eventDate,
      "isFavorite":isFavorite
    };
  }


}