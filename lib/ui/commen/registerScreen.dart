import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo/ui/commen/AppFormField.dart';
import 'package:todo/ui/commen/Dialogutlis.dart';
import 'package:todo/ui/commen/loginScreen.dart';
import 'package:todo/ui/firebaseUtlisCode.dart';
import 'package:todo/ui/home/homeScreen.dart';
import 'package:todo/ui/provider/AuthProvider.dart';
import 'package:todo/ui/utlisValiditor.dart';

import '../home/utlis.dart';

class registerScreen extends StatefulWidget {
  static const String routeNam = 'register';

  @override
  State<registerScreen> createState() => _registerScreenState();
}

class _registerScreenState extends State<registerScreen> {
  TextEditingController fullName = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController passwordConfirmation = TextEditingController();

  GlobalKey<FormState> formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.mainColor,
      body: Container(
        margin: EdgeInsets.symmetric(vertical: 24),
        padding: EdgeInsets.symmetric(horizontal: 12),
        child: SingleChildScrollView(
          child: Form(
            key: formkey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: 28),
                Image.asset('assets/logo.png', width: double.infinity),
                SizedBox(height: 4),

                AppFormField(
                  title: 'Full Name',
                  hint: 'enter your full name',
                  KeyboardType: TextInputType.name,
                  validator: (text) {
                    if (text?.trim().isEmpty == true) {
                      return 'Please enter your full name';
                    }
                  },
                  controller: fullName,
                ),

                AppFormField(
                  title: 'E-mail address',
                  hint: 'enter your email address',
                  KeyboardType: TextInputType.emailAddress,
                  validator: (text) {
                    if (text?.trim().isEmpty == true) {
                      return 'Please enter your email';
                    }
                    if (!isValidEmail(text!)) {
                      return 'Please enter valid email';
                    }
                  },
                  controller: email,
                ),

                AppFormField(
                  title: 'Password',
                  hint: 'enter your password',
                  KeyboardType: TextInputType.text,
                  ScurePassword: true,
                  validator: (text) {
                    if (text?.trim().isEmpty == true) {
                      return 'Please enter your password';
                    }
                    if (!isValidPassword(text!)) {
                      return 'Password at least 6 chars';
                    }
                  },
                  controller: password,
                ),

                AppFormField(
                  title: 'Password Confirmation',
                  hint: 'Please enter your password',
                  KeyboardType: TextInputType.text,
                  ScurePassword: true,
                  validator: (text) {
                    if (text?.trim().isEmpty == true) {
                      return 'Please enter your password';
                    }
                    if (password.text != text) {
                      return "Password doesn't match";
                    }
                  },
                  controller: passwordConfirmation,
                ),

                SizedBox(height: 12),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    backgroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(vertical: 12),
                  ),
                  onPressed: () {
                    register();
                  },
                  child: Text(
                    'Sign up',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: AppColors.mainColor,
                    ),
                  ),
                ),

                SizedBox(height: 18),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Already have an account?',
                      style: Theme.of(
                        context,
                      ).textTheme.titleSmall?.copyWith(color: Colors.white),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.pushReplacementNamed(
                          context,
                          loginScreen.routeNam,
                        );
                      },
                      child: Text(
                        ' login!',
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          color: Colors.white,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void register() {
    if (formkey.currentState?.validate() == false) {
      return;
    }
    CreateAccount();
  }

  void CreateAccount() async {
    var authProvider = Provider.of<AppAuthProvider>(context, listen: false);

    try {
      showLoadingDialog(context, message: 'please wait....');

      final appUser = await authProvider.createUserWithEmailAndPassword(
        email.text,
        password.text,
        fullName.text,
      );
      hideLoadingDialog(context);
      if (appUser == null) {
        showMessageDialog(
          context,
          message: 'Something went wrong',
          posButtenTitle: 'try again',
          posButtenAction: () {
            CreateAccount();
          },
        );
        return;
      }
      showMessageDialog(context,
        message: 'user created successfully',
        posButtenTitle: 'ok',
        posButtenAction: () {
          Navigator.pushReplacementNamed(context, HomeScreen.routeNam);
        },
      );
    } on FirebaseAuthException catch (e) {
      String message = 'Something went wrong';

      if (e.code == Firebaseutliscode.WEAK_PASSWORD) {
        message = 'The password provided is too weak.';
      } else if (e.code == Firebaseutliscode.EMAIL_IN_USE) {
        message = 'The account already exists for that email.';
      }

      hideLoadingDialog(context);

      showMessageDialog(context, message: message, posButtenTitle: 'ok');
    } catch (e) {
      hideLoadingDialog(context);

      showMessageDialog(
        context,
        message: 'Something went wrong',
        posButtenTitle: 'Try again',
        posButtenAction: () {
          register();
        },
      );
    }
  }
}
