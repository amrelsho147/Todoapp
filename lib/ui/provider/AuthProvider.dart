import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:todo/collection/userCollection/user_collection.dart';
import 'package:todo/database/models/appuser.dart';

class AppAuthProvider extends ChangeNotifier{
  User ? authUser;
  AppUser? appUser;

  UserCollection userCollection = UserCollection();
  AppAuthProvider(){
    authUser= FirebaseAuth.instance.currentUser;
    if(authUser!=null){
      signInWithUid(authUser!.uid);
      notifyListeners();

    }

  }
 void signInWithUid(String uid)async{
    appUser= await  userCollection.readUser(uid);
  }
  bool isLoggedIN(){
    return authUser!=null;
  }
  void login(User newUser){
    authUser = newUser;

  }
  void logout(){
    authUser = null;
    FirebaseAuth.instance.signOut();
  }
  Future<AppUser?> createUserWithEmailAndPassword(String email,String password,String fullName)async{
    final credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
      email: email,
      password: password,);
    if(credential.user!=null){
      login(credential.user!);
      appUser= AppUser(
          authId: credential.user?.uid,
          email: email,
          fullName:fullName

      );
      var result= await  userCollection.createUser(appUser!);
      return appUser!;
    }
    return null;

  }
  Future<AppUser?> signInWithEmailAndPassword(String email,String password)async{
    final credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
      email: email,
      password: password,);
    if(credential.user!=null){
      login(credential.user!);
    appUser= await  userCollection.readUser(credential.user!.uid);

    }
    return appUser;

  }

}