import 'package:cure_project_1/features/booking/pages/schedule_page.dart';
import 'package:flutter/material.dart';

class CardsWidget extends StatelessWidget {
  const CardsWidget({super.key,  this.text="hell",  this.description="asddsf"});
final String text;
final String description;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 500,
      width: 200,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(9),
        color: Color(0xFF343537)
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(text,style: TextStyle(color: Color(0xFFadafaf)),),
          SizedBox(height: 9,),
          Text(description,style: TextStyle(color: Color(0xFFadafaf)),),
        ],
      ),
    );
  }
}