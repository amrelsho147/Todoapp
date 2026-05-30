import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo/ui/commen/loginScreen.dart';
import 'package:todo/ui/commen/registerScreen.dart';
import 'package:todo/ui/home/homeScreen.dart';
import 'package:todo/ui/provider/AuthProvider.dart';
import 'package:todo/ui/provider/TasksPrrovider.dart';
import 'firebase_options.dart';

void main()async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform);
  runApp(MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (_)=>AppAuthProvider()),
      ChangeNotifierProvider(create: (_)=>TasksProvider())
    ],
      child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    var provider =Provider.of<AppAuthProvider>(context);
    return MaterialApp(
      routes: {
        HomeScreen.routeNam :(_)=>HomeScreen(),
        registerScreen.routeNam :(_)=>registerScreen(),
        loginScreen.routeNam : (_)=>loginScreen()
      },
      initialRoute:provider.isLoggedIN()?HomeScreen.routeNam:loginScreen.routeNam,

      theme: ThemeData(
        textTheme:TextTheme(
          titleMedium: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold
          ),
          titleSmall: TextStyle(

            fontWeight: FontWeight.normal,
            fontSize: 18,
            color: Colors.white
          )
        ),
        scaffoldBackgroundColor: Color(0xffDFECDB),
        appBarTheme: AppBarTheme(backgroundColor: Colors.blue,),
        floatingActionButtonTheme: FloatingActionButtonThemeData(backgroundColor: Colors.blue),
        bottomNavigationBarTheme: BottomNavigationBarThemeData(
          unselectedItemColor: Color(0xffC8C9CB),
          selectedItemColor:Colors.blue ,
          backgroundColor: Colors.transparent,
              elevation: 0
        ),
        colorScheme: .fromSeed(seedColor: Colors.blue),
        useMaterial3: false,
      ),

    );
  }
}
