import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../commen/MatrialTextFormFiald.dart';

class DateTimeFiled extends StatelessWidget {
  String title;
  String hint;
  VoidCallback onclick;
   DateTimeFiled({required this.title,required this.hint,required this.onclick});
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title,style: Theme.of(context).textTheme.titleSmall?.copyWith(color: Colors.blue),),
        MatrialTextFormField(hint: hint,onClick: onclick,editable: false,)
      ],
    );
  }
}
