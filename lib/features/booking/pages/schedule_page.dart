import 'package:cure_project_1/features/booking/cubit/booking_cubit.dart';
import 'package:cure_project_1/core/constants/constant.dart';
import 'package:cure_project_1/features/booking/pages/add_note_page.dart';
import 'package:cure_project_1/features/booking/widgets/custom_text_field.dart';
import 'package:cure_project_1/features/booking/widgets/next_step_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class SchedulePage extends StatefulWidget {
  final String serviceName;
  const SchedulePage({super.key, required this.serviceName});

  @override
  State<SchedulePage> createState() => _SchedulePageState();
}

class _SchedulePageState extends State<SchedulePage> {
  TextEditingController durationController = TextEditingController();
  late String selectedDay;

  @override
  void initState() {
    super.initState();
    selectedDay = DateFormat('EEE').format(DateTime.now());
    
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final cubit = context.read<BookingCubit>();
      cubit.changeDay(selectedDay);
      cubit.setService(widget.serviceName); 
    });
  }

  @override
  void dispose() {
    durationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currentBookingCubit = BlocProvider.of<BookingCubit>(context);
    
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black, 
        iconTheme: const IconThemeData(
          color: Colors.grey, 
        ),
      ),
      backgroundColor: Colors.black,
      body: Padding( 
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 30), // زيادة الهامش ليكون متناسقاً
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: 80,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: ['Sat', 'Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri'].map((day) {
                  bool isSelected = selectedDay == day;
                  return GestureDetector(
                    onTap: () {
                      setState(() => selectedDay = day);
                      currentBookingCubit.changeDay(day); 
                    },
                    child: Container(
                      width: 60,
                      margin: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: isSelected ? const Color(0xFF343537) : Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: const Color(0xFF343537)),
                      ),
                      child: Center(
                        child: Text(day, style: TextStyle(color: isSelected ? Colors.white : Colors.blue)),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 50,),
            
            Row(
              children: [
                Expanded(
                  child: CustomTextField(
                    field_title: 'Duration',
                    controller: durationController,
                    validator: (value) {
                      if (value == '') {
                        return 'this field cannot be empty';
                      }
                      return null;
                    },
                    onTap: () async {
  final TimeOfDay? picked = await showTimePicker(
    context: context,
    initialTime: const TimeOfDay(hour: 1, minute: 0), 
    helpText: 'Select Duration (Hours & Minutes)',
  );

  if (picked != null) {

    final String currentPeriod = picked.period.name.toUpperCase();

    final localizations = MaterialLocalizations.of(context);
    final String timeForUI = localizations.formatTimeOfDay(picked, alwaysUse24HourFormat: false);
    
    setState(() {
      durationController.text = timeForUI; 
    });
    
    final String cleanDuration = "${picked.hourOfPeriod.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}:00";
    
    currentBookingCubit.changeDuration(cleanDuration);
    currentBookingCubit.changePeriod(currentPeriod); 
  }
},
                  ),
                ),
              ],
            ),
            const SizedBox(height: 40,),

            NextStepButton(
              text: 'Book',
              onTap: () {
                if (durationController.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Please select a duration')),
                  );
                  return;
                }

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (newContext) => BlocProvider.value(
                      value: currentBookingCubit,
                      child: const AddNotePage(),
                    ),
                  ),
                );
              },
            )
          ],
        ),
      ),
    );
  }
}