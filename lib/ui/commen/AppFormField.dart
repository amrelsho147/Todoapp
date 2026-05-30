import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
typedef Validator =  String? Function (String?text);
class AppFormField extends StatefulWidget {
  String title;
  String hint;
  TextInputType KeyboardType;
  bool ScurePassword  ;
  Validator? validator=null;
  TextEditingController? controller=null;
  AppFormField({required this.title,required this.hint,this.KeyboardType =TextInputType.text,
  this.ScurePassword =false,
    this.validator,
    this.controller
  }
);

  @override
  State<AppFormField> createState() => _AppFormFieldState();
}

class _AppFormFieldState extends State<AppFormField> {
  bool isVisibileText = true ;
  @override
  void initState() {
    super.initState();
    isVisibileText = widget.ScurePassword;
  }
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all( 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(widget.title,style: Theme.of(context).textTheme.titleSmall,),
          SizedBox(height: 12,),
          TextFormField(
            decoration: InputDecoration(
              errorStyle: TextStyle(fontSize: 16,
                color: Colors.red
              ),
              suffixIcon:widget.ScurePassword? InkWell(
                onTap: (){
                  setState(() {
                    isVisibileText = !isVisibileText;
                  });
                },
                  child: Icon(
                    isVisibileText?
                      Icons.visibility_off_outlined:Icons.visibility

                    )):null,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              filled: true,
              fillColor: Colors.white,
              hintText: widget.hint,
              hintStyle: Theme.of(context).textTheme.titleSmall?.copyWith(color: Colors.black
              )
              ),
            keyboardType: widget.KeyboardType,
            obscureText:isVisibileText,
            validator:widget.validator ,
            controller:widget.controller ,
            ),

        ],
      ),
    );
  }
}
