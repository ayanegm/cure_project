import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cure_project_1/features/booking/models/booking_model.dart';
import 'package:cure_project_1/features/booking/widgets/appointement_container.dart';
import 'package:cure_project_1/features/booking/widgets/custom_navigator_bar.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DashdoardPage extends StatefulWidget {
  const DashdoardPage({super.key});

  @override
  State<DashdoardPage> createState() => _DashdoardPageState();
}

class _DashdoardPageState extends State<DashdoardPage> {
  Widget _buildAppointmentsStream(String status){
    return StreamBuilder<QuerySnapshot>(stream: FirebaseFirestore.instance.collection('bookings').where('status',isEqualTo: status).snapshots(), 
    builder: (context, snapshot) {
      if(snapshot.connectionState==ConnectionState.waiting){
        return Center(child: CircularProgressIndicator(),);
      }
      if(!snapshot.hasData||snapshot.data!.docs.isEmpty){
        return Center(child: Text('No $status bookings found.',style: TextStyle(color: Colors.grey, fontSize: 16),));
      }
      return ListView.builder(
         padding: EdgeInsets.all(10),
         itemCount: snapshot.data!.docs.length,
      itemBuilder: (context, index) {
        var doc = snapshot.data!.docs[index];
        var data = snapshot.data!.docs[index].data() as Map<String, dynamic>;
        BookingModel booking = BookingModel.fromMap(data,doc.id);
        return AppointmentsWidget(bookingModel: booking);
      },);
    });
  }

@override
  Widget build(BuildContext context) {
    return Scaffold(
            bottomNavigationBar: DoctorBottomNavigatorBar(selectedIndex: 1,),

      appBar: AppBar(
        backgroundColor: Colors.black, 
  iconTheme: const IconThemeData(
    color: Colors.grey, 
  ),),
      backgroundColor: Colors.black,
      body:SafeArea(
        child: DefaultTabController(
          length: 3,
          child: Column(children: [
                    TabBar(
                      indicatorColor: Colors.white,
                labelColor: Colors.white,
                unselectedLabelColor: Colors.grey,
                indicator: UnderlineTabIndicator(
                  borderSide: BorderSide(width: 3.0, color: Colors.white),
                  insets: EdgeInsets.symmetric(horizontal: 115.0), 
                ),
                labelStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      tabs: [
                        Tab(text: 'Upcoming',),
                        Tab(text: 'Completed',),
                        Tab(text: 'Cancelled',)
                      ],

                    ),
                    SizedBox(height: 10),
                       Expanded(
                child: TabBarView(
                  children: [
                    _buildAppointmentsStream('Upcoming'),
                    _buildAppointmentsStream('Completed'),
                    _buildAppointmentsStream('Cancelled'),
                  ],
                ),
              ),
                  
                ])
          )
      )
      
    );
  }
}
