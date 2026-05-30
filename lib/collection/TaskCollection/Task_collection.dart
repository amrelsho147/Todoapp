import 'dart:ffi';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:todo/database/models/Task.dart';

class TasksCollection {
  CollectionReference<Task> getTasksCollection(String userId) {
    var db = FirebaseFirestore.instance;
    return db.collection("users").doc(userId).
    collection('tasks').withConverter(
      fromFirestore: (snapshot, options) {
        return Task.formFireStore(snapshot.data());
      },
      toFirestore: (task, options) {
        return task.toFireStore();
      },);
  }

  Future<void> createTask(String userId, Task task) {
    print(userId);
    print(task.toFireStore());
    var docRef = getTasksCollection(userId).doc();
    task.id = docRef.id;
    return docRef.set(task);
  }


  Future<List<Task>> getAllTasks(String userId, int selectedDate) async {
    var querySnapShot = await getTasksCollection(userId).
    where('date', isEqualTo: selectedDate)
        .orderBy('time', descending: false)
        .get();
    var tasksList = querySnapShot.docs
        .map((docSnapShot) => docSnapShot.data())
        .toList();
    return tasksList;
  }

  Stream<QuerySnapshot<Task>> listenForTasks(String userId,
      int selectedDate) async* {
    yield* getTasksCollection(userId).
    where('date', isEqualTo: selectedDate)
        .orderBy('time', descending: false)
        .snapshots();
  }

  Future<void> removeTasks(String userId, Task task) async {
    var docRef = getTasksCollection(userId,).doc(task.id ?? '');
    return docRef.delete();
  }


}
