import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo/AppDateUtlis.dart';
import 'package:todo/collection/TaskCollection/Task_collection.dart';
import 'package:todo/database/models/Task.dart';
import 'package:todo/ui/commen/Dialogutlis.dart';
import 'package:todo/ui/commen/MatrialTextFormFiald.dart';
import 'package:todo/ui/home/DateTimeFiled.dart';
import 'package:todo/ui/provider/AuthProvider.dart';
import 'package:todo/ui/provider/TasksPrrovider.dart';

class AddTaskBottomSheet extends StatefulWidget {

   AddTaskBottomSheet({super.key});
   var titel =TextEditingController();
   var description =TextEditingController();
   var formKey=  GlobalKey<FormState>();
   @override
  State<AddTaskBottomSheet> createState() => _AddTaskBottomSheetState();
}

class _AddTaskBottomSheetState extends State<AddTaskBottomSheet> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12),
      child: SingleChildScrollView(
        child: Form(
          key: widget.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              MatrialTextFormField(hint:'Task title' ,validator:(text) {
                if(text==null || text.trim().isEmpty ){
                  return "Please enter Task title";

                }
                return null;
              } ,controller: widget.titel,),
              MatrialTextFormField(hint:'Task Description',liens: 3,validator:(text) {
                if (text == null || text
                    .trim()
                    .isEmpty) {
                  return "Please enter Task Description";
                }
                return null;
              },controller:widget.description , ),
                 Row(children: [
                  Expanded(child: DateTimeFiled(title:'Task Date' , hint: selectDate==null?'Select Date':'${selectDate?.formatDate()}',onclick: (){
                    showDatePickerOfDate();

                  },)),
                  Expanded(child: DateTimeFiled(title: 'Task Time', hint: selectTime==null?
                  'Select time':'${selectTime?.formatTime()}',onclick:(){
                    showDatePickerOfTime();
                    },)),
                ],),
              SizedBox(height: 12,),
              ElevatedButton(onPressed: (){
                print("Button Clicked");
                addTask();
              }, child: Text('Add Task'))
            ],
          ),
        ),
      ),
    );
  }
DateTime ?selectDate;
   showDatePickerOfDate() async{
   var date= await showDatePicker(context: context,initialDate:selectDate??DateTime.now()
        , firstDate: DateTime.now(), lastDate: DateTime.now().add(Duration(days: (365))));
   if(date == null) return;
   setState(() {
     selectDate=date;
   });

   }
TimeOfDay ?selectTime;
  showDatePickerOfTime()async {
    var time =  await showTimePicker(context: context, initialTime: selectTime??TimeOfDay.now());
    if(time == null) return;
    setState(() {
      selectTime = time;
    });
   }
   bool isValidTask(){
    bool isValid = true;
     if(widget.formKey.currentState?.validate()==false){
isValid=false;
     }
     if(selectDate==null){
       showMessageDialog(context, message: 'please select date ',posButtenTitle: 'ok');
       isValid=false;

     }
     if(selectTime==null){
       showMessageDialog(context, message: 'please select time ',posButtenTitle: 'ok');
       isValid=false;
     }
     return isValid;
   }

  void addTask()async {
    print("addTask Started");
    if(isValidTask()==false)return;
    var authProvider = Provider.of<AppAuthProvider>(context,listen: false);
    var tasksProvider =TasksProvider.getInstance(context);
    TasksCollection collection = TasksCollection();
    var task= Task(
      title: widget.titel.text,
        description: widget.description.text,
      time: selectTime?.timeSinceEpoch(),
      date: selectDate?.dateOnly()
    );

    try{
      showLoadingDialog(context, message: 'Adding Task please waite....');
      var result =await tasksProvider.addTasks(authProvider.appUser?.authId??"", task);
      print(authProvider.appUser?.authId);
      hideLoadingDialog(context);
      showMessageDialog(context, message: 'Task Add Successfully',posButtenTitle: 'ok',posButtenAction: (){
        Navigator.pop(context);
      });

    }catch(e){
      hideLoadingDialog(context);
      showMessageDialog(context, message: e.toString(),posButtenTitle: 'ok');

    }
  }
   }


