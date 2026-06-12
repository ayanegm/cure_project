import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class NextStepButton extends StatelessWidget {
  const NextStepButton({super.key,required this.onTap, required this.text});
final VoidCallback onTap;
final String text;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 50,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Color(0xFF1f1f1d)
        ),
        child: Center(child: Text(text,style: TextStyle(color: Colors.white,fontSize: 17,fontWeight: FontWeight.bold),)),
      ),
    );
  }
}