import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:todo/database/models/appuser.dart';

class UserCollection{
 CollectionReference<AppUser> getUserCollection(){
    var db = FirebaseFirestore.instance;
    return db.collection('user').withConverter(
      fromFirestore: (snapshot, options) {
        return AppUser.fromFirestore(snapshot.data());
      },
      toFirestore: (obj, options) {
        return obj.toFirestore();
      },);
  }

  Future<void> createUser(AppUser user){
  return getUserCollection()
       .doc(user.authId).set(user);



  }

   Future<AppUser?> readUser(String uid)async {
   var doc= getUserCollection().doc(uid);
  var docSnapshot=  await doc.get();
 return docSnapshot.data();

  }


}