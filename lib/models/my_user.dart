class MyUser //data class
 {
   static const String collectionName="my_user";
   String ID;
   String name;
   String email;
   MyUser({required this.ID,required this.name,required this.email});
   MyUser.fromFireStore(Map<String,dynamic>data):this(
     ID: data["ID"],
     name: data["name"],
     email: data["email"]
   );
 Map<String,dynamic> toFireStore(MyUser myUser){
     return {
       "ID":myUser.ID,
       "name":myUser.name,
       "email":myUser.email
     };
   }


}