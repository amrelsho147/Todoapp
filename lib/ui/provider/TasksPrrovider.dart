import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo/AppDateUtlis.dart';
import 'package:todo/collection/TaskCollection/Task_collection.dart';
import 'package:todo/database/models/Task.dart';

class TasksProvider extends ChangeNotifier{
 var tasksCollection= TasksCollection();

Future<List<Task>> getAllTasks(String userId,DateTime selectedDate )async{
   var tasksList = await tasksCollection.getAllTasks(userId,selectedDate.dateOnly());
   return tasksList;
 }
 Future<void>removeTasks(String userId,Task task)async{
  await tasksCollection.removeTasks(userId, task);
  notifyListeners();
  return ;

 }
 Future<void>addTasks(String userId,Task task)async{
   await tasksCollection.createTask(userId, task);
   notifyListeners();
   return ;}


  static TasksProvider getInstance(BuildContext context,{bool listen =false}){
  return Provider.of<TasksProvider>(context,listen: listen);
  }
}