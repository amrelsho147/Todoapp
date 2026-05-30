import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
typedef Validator =  String? Function (String?text);
class MatrialTextFormField extends StatefulWidget {
  String hint;
  int liens;
  VoidCallback ?onClick;
  bool editable=true;
  TextInputType KeyboardType;
  bool ScurePassword  ;
  Validator? validator=null;
  TextEditingController? controller=null;
  MatrialTextFormField({required this.hint,this.KeyboardType =TextInputType.text,
  this.ScurePassword =false,
    this.validator,
    this.controller,this.liens=1,
    this.onClick,
    this.editable=true

  }
);

  @override
  State<MatrialTextFormField> createState() => _MatrialTextFormFieldState();
}

class _MatrialTextFormFieldState extends State<MatrialTextFormField> {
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

          TextFormField(
            onTap: (){
              widget.onClick?.call();
            },
            enableInteractiveSelection: widget.editable,
            focusNode: FocusNode(),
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
              hintStyle: Theme.of(context).textTheme.titleSmall?.copyWith(color: Colors.black,
              ),
              labelText: widget.hint,
              floatingLabelBehavior: FloatingLabelBehavior.auto

              ),
            keyboardType: widget.KeyboardType,
            obscureText:isVisibileText,
            validator:widget.validator ,
            controller:widget.controller ,
            maxLines: widget.liens,
              minLines: widget.liens,

            ),

        ],
      ),
    );
  }
}
