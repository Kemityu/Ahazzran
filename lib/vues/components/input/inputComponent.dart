import '../../screens/auth/inscription/step5_email.dart';
import '../../utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class InputComponent extends StatefulWidget {
  final TextEditingController controller;
  final String name;
  final bool space;
  final String text;

  const InputComponent(
      {super.key,
      required this.controller,
      required this.name,
      this.space = false, this.text = ''});

  _InputComponent createState() => _InputComponent();
}

class _InputComponent extends State<InputComponent> {
  late bool error = false;
  

  @override
  Widget build(BuildContext context) {
    List<TextInputFormatter> inputFormatters = [];

    // if (widget.type == 'numTel') {
    //   inputFormatters.add(FilteringTextInputFormatter.allow(RegExp(r'[0-9]')));
    //   inputFormatters.add(LengthLimitingTextInputFormatter(10));
    // } else if (widget.type == 'text') {
    //   widget.space ? inputFormatters.add(FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z ]'))) : inputFormatters.add(FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z]')));
    //   inputFormatters.add(FilteringTextInputFormatter.singleLineFormatter);
    // }
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10.0),
              border: Border.all(
                color: UtilsColors.black40,
              )),
          child: TextFormField(
            cursorColor: UtilsColors.black,
            controller: widget.controller,
            inputFormatters: inputFormatters,
            onChanged: (value) => {
              setState(() {
                widget.controller.text = value;
              })
            },
            validator: (value) {
              if (value!.isEmpty) {
                setState(() {
                  error = true;
                });
              }
              else {
                setState(() {
                  error = false;
                });
              } 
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
              contentPadding:
                  EdgeInsets.symmetric(vertical: 14.0, horizontal: 16.0),
            ),
          ),
        ),
        if (error)
          Container(
            width: 500,
            child: Text(
              'Saisissez un ${widget.name} correct',
              style: TextStyle(
                color: UtilsColors.red,
                fontSize: 12,
              ),
              textAlign: TextAlign.right,
            ),
          )
      ],
    );
  }
}
