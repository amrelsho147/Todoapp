import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo/ui/commen/loginScreen.dart';
import 'package:todo/ui/home/Settings.dart';
import 'package:todo/ui/home/TasksListTap.dart';
import 'package:todo/ui/home/AddTaskBottomSheet.dart';
import 'package:todo/ui/provider/AuthProvider.dart';

class HomeScreen extends StatefulWidget {
  static const String routeNam ='home';
   HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
   int SelextedTabIndex=0;

   var Taps=[TasksListTap(),SettingsTap()];

  @override
  Widget build(BuildContext context) {
    var provide = Provider.of<AppAuthProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text("Welcome :${provide.appUser?.fullName}"),
        actions: [
          InkWell(
            onTap: (){
              provide.logout();
              Navigator.pushReplacementNamed(context, loginScreen.routeNam);

            },
              child: Icon(Icons.logout_outlined))
        ],
      ),
      floatingActionButton: FloatingActionButton(onPressed: (){
        showAddTaskBottomSheet();
      },
        shape: StadiumBorder(
          side: BorderSide(width: 3,color: Colors.white)
        ),
        child: Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      bottomNavigationBar: BottomAppBar(
        shape: CircularNotchedRectangle(),
        notchMargin: 12,
        child: BottomNavigationBar(
          currentIndex: SelextedTabIndex,
            onTap:(newSelectedIndex) {
            setState(() {
              SelextedTabIndex=newSelectedIndex;
            });

            } ,
            items:[
          BottomNavigationBarItem(icon: Icon(Icons.list),label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.settings),label: '')
        ]
        ),
      ),
      body: Taps[SelextedTabIndex],
    );
  }

  void showAddTaskBottomSheet() {
    showModalBottomSheet(context: context, builder:(context) {
      return AddTaskBottomSheet();
    }, );
}}
