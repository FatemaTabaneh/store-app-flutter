import 'package:flutter/material.dart';

class text_field extends StatelessWidget {
  final String? text;
  Function(String)? onchange;
  TextInputType? input;
  text_field({this.text,this.onchange,this.input});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: TextField(
        keyboardType: input,
        onChanged: onchange,
        decoration: InputDecoration(
            hintText: '$text',
            hintStyle: TextStyle(
            ),
            border: OutlineInputBorder(
                borderSide: BorderSide(
                ),
                borderRadius: BorderRadius.circular(8)

            ),
            enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(
                ),
              borderRadius: BorderRadius.circular(8)
            ),
            focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color:Color(0xff708993),
                ),
              borderRadius: BorderRadius.circular(8)
            )
        ),
      ),
    );
  }
}
