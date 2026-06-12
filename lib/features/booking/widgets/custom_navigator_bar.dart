
import 'package:cure_project_1/features/booking/pages/dashdoard_page.dart';
import 'package:cure_project_1/features/booking/pages/home_page.dart';
import 'package:flutter/material.dart';


class DoctorBottomNavigatorBar extends StatelessWidget {
   DoctorBottomNavigatorBar({super.key, required this.selectedIndex,});
  final int selectedIndex;
  @override
  Widget build(BuildContext context) {
    
    return  Container(
      color: Colors.black,
        padding: EdgeInsets.symmetric(vertical: 10,horizontal: 40),
        child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween, 
      children: [
        _buildNavItem(Icons.home_outlined, 'Home', 0,
        (){
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) {
          return HomePage();
        },)
        );
        }
        ),
        _buildNavItem(Icons.calendar_month_outlined, 'Appointment', 1,
        (){
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) {
          return DashdoardPage();
        },)
        );
        }),
       
        
      ]
      ),
       );
  }
Widget _buildNavItem(IconData icon,String label,int index,VoidCallback onTap){
  bool isSelected =selectedIndex==index;
  Color itemColor=isSelected?Colors.white:Colors.grey;
  return GestureDetector(
    onTap: onTap,
    behavior: HitTestBehavior.opaque,
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
      Icon(icon, color: itemColor, size: 26),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: itemColor,
              fontSize: 11,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
    ],),
  );
}
  }