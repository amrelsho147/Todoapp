class AppUser{
  String?fullName;
  String?email;
  String?authId;
  AppUser({this.email,this.fullName,this.authId});

  AppUser.fromFirestore(Map<String,dynamic>?data)
    :this(
    fullName: data?['fullName'],
    authId: data?['authId'],
    email: data?['email']);

 Map<String,dynamic> toFirestore(){
   return {
     'authId':authId,
     'fullName':fullName,
     'email':email,

   };

  }




}