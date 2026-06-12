import 'package:cure_project_1/features/booking/cubit/booking_cubit.dart';
import 'package:cure_project_1/core/constants/constant.dart';
import 'package:cure_project_1/features/booking/pages/schedule_page.dart';
import 'package:cure_project_1/features/booking/widgets/cards_widget.dart';
import 'package:cure_project_1/features/booking/widgets/custom_navigator_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final globalBookingCubit = BlocProvider.of<BookingCubit>(context);
    
    return Scaffold(
      bottomNavigationBar: DoctorBottomNavigatorBar(selectedIndex: 0,),
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800), 
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start, 
              children: [
                const Padding(
                  padding: EdgeInsets.only(left: 44.0, top: 40.0, bottom: 10.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Welcome,',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Select a Care Category',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        int crossAxisCount = 2;
                        double aspectRatio = 1.6;

                        if (constraints.maxWidth > 600) {
                          crossAxisCount = 2;
                          aspectRatio = 2.1; 
                        }

                        return GridView.builder(
                          padding: const EdgeInsets.symmetric(vertical: 40,horizontal: 20),
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: crossAxisCount,
                            crossAxisSpacing: 30, 
                            mainAxisSpacing: 25,  
                            childAspectRatio: aspectRatio,
                          ),
                          itemCount: categories.length,
                          itemBuilder: (context, index) {
                            final item = categories[index];
                            
                            return GestureDetector(
                              onTap: () {
                                globalBookingCubit.setService(item['name']!);

                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (newContext) => BlocProvider.value(
                                      value: globalBookingCubit, 
                                      child: SchedulePage(serviceName: item['name']!),
                                    ),
                                  ),
                                );
                              },
                              child: CardsWidget(
                                text: item['name']!,
                                description: item['desc']!,
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),
                ),  
              ],
            ),
          ),
        ),
      ),
    );
  }
}