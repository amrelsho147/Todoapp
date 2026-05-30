import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo/ui/commen/AppFormField.dart';
import 'package:todo/ui/commen/registerScreen.dart';
import 'package:todo/ui/firebaseUtlisCode.dart';
import 'package:todo/ui/provider/AuthProvider.dart';
import 'package:todo/ui/utlisValiditor.dart';

import '../home/homeScreen.dart';
import '../home/utlis.dart';
import 'Dialogutlis.dart';

class loginScreen extends StatefulWidget {
  static const String routeNam= 'login';

  @override
  State<loginScreen> createState() => _loginScreenState();
}

class _loginScreenState extends State<loginScreen> {
//  TextEditingController fullName = TextEditingController();
  TextEditingController email = TextEditingController();

  TextEditingController password = TextEditingController();

 // TextEditingController passwordConfirmation = TextEditingController();
  GlobalKey<FormState> formkey =GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:AppColors.mainColor ,
      body: Container(
        margin: EdgeInsets.symmetric(vertical: 24),
        padding: EdgeInsets.symmetric(horizontal: 12),
        child: SingleChildScrollView(
          child: Form(
            key: formkey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: 28,),
                Image.asset('assets/logo.png',width: double.infinity,),
                SizedBox(height: 4,),
                AppFormField(
                  title: 'E-mail address',
                  hint: 'enter your email address',
                  KeyboardType: TextInputType.emailAddress,
                  validator: (text) {
                    if(text?.trim().isEmpty==true){
                      return 'Pleas enter your email';
                    }
                    if(!isValidEmail(text!)){
                      return 'Pleas enter valid  email';
                    }
                  },
                  controller: email,
                ),
                AppFormField(
                  title: 'password',
                  hint: 'enter your password',
                  KeyboardType: TextInputType.text,
                  ScurePassword: true,
                  validator: (text) {
                    if(text?.trim().isEmpty==true){
                      return 'Pleas enter your password';
                    }
                    if(!isValidPassword(text!)){
                      return 'Password at least 6 chars';
                    }
                  },
                  controller: password,

                ),
                SizedBox(height: 12,),
                ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(borderRadius:BorderRadius.circular(12)),
                        backgroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(vertical: 12)),
                    onPressed: (){
                      login();
                    }, child: Text('Login',style: Theme.of(context).textTheme.titleSmall?.copyWith(color: AppColors.mainColor),)),
                SizedBox(height: 18,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Don’t have an account?',style: Theme.of(context).textTheme.titleSmall?.copyWith(color: Colors.white),
                    ),
                    TextButton(onPressed: (){
                      Navigator.pushReplacementNamed(context, registerScreen.routeNam);
                    }, child: Text(' Create Account',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(color: Colors.white,
                    decoration: TextDecoration.underline),
                    )
                    )
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );

  }

  void login(){
   if(formkey.currentState?.validate()==false) {
     return;
   }signIN();
  }

  void signIN()async{
    var authProvider =  Provider.of<AppAuthProvider>(context,listen: false);
    try {
      showLoadingDialog(context, message: 'please wait....');
      final appUser =await  authProvider.signInWithEmailAndPassword(email.text, password.text);
      hideLoadingDialog(context);
      if(appUser==null){
        showMessageDialog(context, message: ' Something went wrong',
          posButtenTitle: 'Try again',posButtenAction: (){
            signIN();
          });
        return;


      }
      showMessageDialog(context, message: 'Logged in successfully',
          posButtenTitle: 'ok',posButtenAction: (){
            Navigator.pushReplacementNamed(context, HomeScreen.routeNam);
          });
    } on FirebaseAuthException catch (e) {
      String message = 'Something went wrong';
      if(e.code==Firebaseutliscode.WRIONG_PASSWORD||e.code==Firebaseutliscode.USER_NOT_FOUND||e.code==Firebaseutliscode.INVALID_CREDENTIAL){
           message= 'Wrong Email or Password';
      }
      hideLoadingDialog(context);
      showMessageDialog(context, message: message,posButtenTitle: 'ok');
    } catch (e) {
      String message = 'Something went wrong';
      hideLoadingDialog(context);
      showMessageDialog(context, message: message,posButtenTitle: 'Tray again',posButtenAction: (){
        login();
      });
    }
  }
}
