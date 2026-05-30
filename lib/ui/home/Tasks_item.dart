import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:todo/AppDateUtlis.dart';
import 'package:todo/database/models/Task.dart';
import 'package:todo/ui/commen/Dialogutlis.dart';
typedef OnTaskClickDelete = void Function(Task task);
class tasksItem extends StatelessWidget {
  OnTaskClickDelete onClickDelete;
   Task task;
   tasksItem({required this.task,required this.onClickDelete});

  @override
  Widget build(BuildContext context  ) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12),
      child: Slidable(
        startActionPane:ActionPane(motion: ScrollMotion(),children: [
          SlidableAction(onPressed: (buildContext) {

            showMessageDialog(context,
              message: 'Are you sure to delete task ?',
              posButtenTitle: 'confirm',
                posButtenAction: () {
                  onClickDelete(task);},
              negButtenTitle: 'Cancel',
            );

            },
          icon: Icons.delete,
            label: 'delete',
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(12),
                topLeft: Radius.circular(12)),
          backgroundColor: Colors.red,)
        ],),
        child: Card(
          color: Colors.white,
          child: Container(
            padding: EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 24),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 24
                  ),
                  width: 4, height: 64,
                  color: Theme.of(context).primaryColor,
                ),
                SizedBox(width: 4,),
                Expanded(child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('${task.title}',style: Theme.of(context).textTheme.titleMedium,),
                    Row(
                      children: [
                        Icon(Icons.watch_later_outlined),
                        SizedBox(height: 8,),
                        Text('${task.time?.formatTime()}')
                      ],
                    )
                  ],
                )),
                Container(
                  padding: EdgeInsets.symmetric(vertical: 8,
                  horizontal: 24),
                  decoration: BoxDecoration(
                    color: Theme.of(context).primaryColor,
                    borderRadius: BorderRadius.circular(12)
                  ),
                  child:ImageIcon(color: Colors.white,
                      AssetImage('assets/Ic-check.png')
                  ),
                )
              ],
            ),

          ),

        ),
      ),
    );
  }
}
