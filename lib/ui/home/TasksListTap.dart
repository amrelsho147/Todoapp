import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:easy_date_timeline/easy_date_timeline.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo/AppDateUtlis.dart';
import 'package:todo/collection/TaskCollection/Task_collection.dart';
import 'package:todo/database/models/Task.dart';
import 'package:todo/ui/commen/Dialogutlis.dart';
import 'package:todo/ui/home/Tasks_item.dart';
import 'package:todo/ui/provider/AuthProvider.dart';
import 'package:todo/ui/provider/TasksPrrovider.dart';

class TasksListTap extends StatefulWidget {
  const TasksListTap({super.key});

  @override
  State<TasksListTap> createState() => _TasksListTapState();
}

class _TasksListTapState extends State<TasksListTap> {
  List<Task>? tasksList;
  late AppAuthProvider authProvider;


  @override
  void initState() {
    super.initState();
    authProvider = Provider.of<AppAuthProvider>(context,listen: false);
  }
var selectedDate =DateTime.now();
  @override
  Widget build(BuildContext context) {
    var tasksProvider =TasksProvider.getInstance(context,listen: true);
    return Column(
      children: [
        EasyDateTimeLine(initialDate: selectedDate,
        onDateChange: (onCliceDate){
          setState(() {
            selectedDate =onCliceDate;
          });

        },),

        Expanded(
          child:StreamBuilder<QuerySnapshot<Task>>(
            stream: tasksProvider.tasksCollection.listenForTasks(authProvider.authUser?.uid ?? '',selectedDate.dateOnly()),
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return Column(
                  children: [
                    Center(child: Text('SomeThing went wrong')),
                    TextButton(
                      onPressed: () {
                        setState(() {});
                      },
                      child: Text('Try again'),
                    ),
                  ],
                );
              }
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Center(child: CircularProgressIndicator());
              }
              var tasksList = snapshot.data?.docs.map((doc) => doc.data()).toList();
              return ListView.separated(
                itemBuilder: (context, index) {
                  return tasksItem(
                    task: tasksList![index],
                    onClickDelete: deleteTask,
                  );
                },
                separatorBuilder: (context, index) => Container(height: 4),
                itemCount: tasksList?.length ?? 0,
              );
            },
          ),
        ),
      ],
    );
  }

  void deleteTask(Task task) async {
    showLoadingDialog(context, message: 'Please waite.....');
    var tasksProvider =TasksProvider.getInstance(context,listen: false);
    try {
      await tasksProvider.removeTasks(authProvider.authUser?.uid ?? '', task);
      hideLoadingDialog( context);
    } catch (e) {
      hideLoadingDialog(context);
      showMessageDialog(
        context,
        message: 'something went wrong ',
        posButtenTitle: 'try again',
        posButtenAction: () {
          deleteTask(task);
        },
      );
    }
  }
}
          // FutureBuilder<List<Task>>(
          //   future: tasksProvider.getAllTasks(authProvider.authUser?.uid ?? '',selectedDate),
          //   builder: (context, snapshot) {
          //     if (snapshot.hasError) {
          //       return Column(
          //         children: [
          //           Center(child: Text('SomeThing went wrong')),
          //           TextButton(
          //             onPressed: () {
          //               setState(() {});
          //             },
          //             child: Text('Try again'),
          //           ),
          //         ],
          //       );
          //     }
          //     if (snapshot.connectionState == ConnectionState.waiting) {
          //       return Center(child: CircularProgressIndicator());
          //     }
          //     var tasksList = snapshot.data;
          //     return ListView.separated(
          //       itemBuilder: (context, index) {
          //         return tasksItem(
          //           task: tasksList![index],
          //           onClickDelete: deleteTask,
          //         );
          //       },
          //       separatorBuilder: (context, index) => Container(height: 4),
          //       itemCount: tasksList?.length ?? 0,
          //     );
          //   },
          // ),


