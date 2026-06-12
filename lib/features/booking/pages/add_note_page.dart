import 'package:cure_project_1/features/booking/cubit/booking_cubit.dart';
import 'package:cure_project_1/features/booking/cubit/booking_state.dart';
import 'package:cure_project_1/features/booking/pages/dashdoard_page.dart';
import 'package:cure_project_1/features/booking/widgets/custom_text_field.dart';
import 'package:cure_project_1/features/booking/widgets/next_step_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddNotePage extends StatefulWidget {
  const AddNotePage({super.key});

  @override
  State<AddNotePage> createState() => _AddNotePageState();
}

class _AddNotePageState extends State<AddNotePage> {
  final TextEditingController notenController = TextEditingController();

  @override
  void dispose() {
    notenController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<BookingCubit, BookingState>(
      listener: (BuildContext context, BookingState state) { 
        if (state is BookingSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Booking Confirmed Successfully!'),
              backgroundColor: Colors.green,
            )
          );
          Navigator.pushAndRemoveUntil(
            context, 
            MaterialPageRoute(builder: (context) => const DashdoardPage()), 
            (route) => false,
          );
        }

        if (state is BookingError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Firebase Error: ${state.errorMessage}'),
              backgroundColor: Colors.red,
              duration: const Duration(seconds: 5),
            )
          );
        }
      },
      builder: (BuildContext context, BookingState state) {  
        return Scaffold(
          backgroundColor: Colors.black,
          appBar: AppBar(
            backgroundColor: Colors.black, 
            iconTheme: const IconThemeData(color: Colors.grey),
          ),
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Column(
              children: [
                CustomTextField(
                  field_title: 'Add a note (Optional)', 
                  controller: notenController, 
                  validator: (val) => null,
                ),
                const SizedBox(height: 40),
                
                state is BookingLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : NextStepButton(
                        text: 'Book',
                        onTap: () {
                          context.read<BookingCubit>().submitBooking(notenController.text.trim());
                        },
                      )
              ],
            ),
          ),
        );
      },
    ); 
  }
}