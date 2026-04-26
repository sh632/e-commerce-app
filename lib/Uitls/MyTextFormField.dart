import 'package:flutter/material.dart';

class Mytextformfield extends StatefulWidget {
  final String hentText ;
  final Icon prefixicon;
  final TextEditingController controller;
  final String?Function(String?)validator;
  final bool isPasseord;

  const Mytextformfield({super.key,
    required this.hentText,
    required this.prefixicon,
    required this.controller,
    this.isPasseord=false,
    required this.validator,
  });

  @override
  State<Mytextformfield> createState() => _MytextformfieldState();
}

class _MytextformfieldState extends State<Mytextformfield> {
  bool secureText  = false;
  @override
  void initState() {
    super.initState();
    secureText=widget.isPasseord;
  }
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      obscureText: secureText,
      validator: widget.validator,
      decoration:InputDecoration(
          hintText:widget.hentText,
          border: const OutlineInputBorder(
              borderSide: BorderSide(
                  width: 1,
                  color:Colors.black
              )
          ),
          errorBorder: const OutlineInputBorder(
              borderSide: BorderSide(
                  width: 1,
                  color: Colors.redAccent
              )
          ),
          focusedBorder: const OutlineInputBorder(
              borderSide: BorderSide(
                  width: 1,
                  color: Colors.black
              )
          ),
          prefixIcon: widget.prefixicon,
          suffixIcon: widget.isPasseord ?IconButton(onPressed: () {
            setState(() {
              secureText = !secureText;
            });
          },
              icon:Icon(
                secureText?
                Icons.visibility_off_outlined
                    :
                Icons.visibility,
              )
          ) : null
      ),
    );
  }
}