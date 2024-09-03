import '../../screens/auth/inscription/step5_email.dart';
import '../../utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class InputComponent extends StatefulWidget {
  final TextEditingController controller;
  final String name;
  final bool space;
  final String text;
  final bool obscureText;
  final IconButton? suffix;

  const InputComponent({
    super.key,
    required this.controller,
    required this.name,
    this.space = false,
    this.text = '',
    this.obscureText = false,
    this.suffix,
  });

  _InputComponent createState() => _InputComponent();
}

class _InputComponent extends State<InputComponent> {
  bool error = false;

  @override
  Widget build(BuildContext context) {
    List<TextInputFormatter> inputFormatters = [];

   

    
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10.0),
            border: Border.all(
              color: UtilsColors.black40,
            ),
          ),
          child: TextFormField(
            cursorColor: UtilsColors.black,
            controller: widget.controller,
            obscureText: widget.obscureText,
            inputFormatters: inputFormatters,
            onChanged: (value) {
              setState(() {
                error = value.isEmpty;
              });
            },
            validator: (value) {
              setState(() {
                error = value!.isEmpty;
              });
              return null;
            },
            style: TextStyle(
              fontFamily: 'Montserrat',
              fontWeight: FontWeight.w900,
              fontSize: 18,
              color: UtilsColors.black,
            ),
            decoration: InputDecoration(
              hintText: widget.name,
              hintStyle: TextStyle(
                fontFamily: 'Montserrat',
                fontWeight: FontWeight.w900,
                fontSize: 16,
                color: UtilsColors.black40,
              ),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(vertical: 14.0, horizontal: 16.0),
              suffixIcon: widget.suffix,
            ),
          ),
        ),
        if (error)
          Container(
            width: double.infinity,
            padding: EdgeInsets.only(top: 4),
            child: Text(
              'Saisissez un ${widget.name} correct',
              style: TextStyle(
                color: UtilsColors.red,
                fontSize: 12,
              ),
              textAlign: TextAlign.right,
            ),
          ),
      ],
    );
  }
}
