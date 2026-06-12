import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cure_project_1/features/auth/cubit/auth_state.dart';
import 'package:cure_project_1/features/auth/models/user_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
class AuthCubit extends Cubit<AuthState> {
  final FirebaseAuth _auth=FirebaseAuth.instance;
 final FirebaseFirestore _firestore=FirebaseFirestore.instance;
 UserModel?currentUser;
AuthCubit() : super(AuthInitial());
Future<void>signUpWithEmailAndPassword({required String email,required password,required String name})async{
    emit(AuthLoadingState());
      try {
        final credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: email,
          password: password,
        );
        final String uid = credential.user!.uid;

    UserModel newUser = UserModel(
      uid: uid,
      name: name, 
      email: email,
    );
    
    await _firestore.collection('users').doc(uid).set(newUser.toMap());
    final authBox =Hive.box('auth_box');
      await authBox.put('isLoggedIn',true);
      await authBox.put('userId',uid);
    currentUser = newUser;
        emit(AuthSignedUp(email: email, uid: credential.user!.uid));
      } on FirebaseAuthException catch (e) {
        String errorMessage="something wrong happened";
        if (e.code == 'weak-password') {
          errorMessage='The password provided is too weak.';
        } else if (e.code == 'email-already-in-use') {
          errorMessage='The account already exists for that email.';
        }
        else{
          errorMessage=e.message??errorMessage;
        }
        emit(AuthFailureState(errorMessage: errorMessage));
      } catch (e) {
        emit(AuthFailureState(errorMessage: e.toString()));
      }

}
Future<void> setupUserProfile({
    required String name,
    required String email,
    required String uid,

  }) async {
    emit(AuthLoadingState());
    try {
      UserModel newUser = UserModel(
        uid: uid,
        name: name,
        email: email,
      );
      
      await _firestore.collection('users').doc(uid).set(newUser.toMap());
      
      currentUser = newUser; 
      
      emit(AuthProfileSetupSuccess());
    } catch (e) {
      emit(AuthFailureState(errorMessage: e.toString()));
    }
  }
  Future<void>signInWithEmailAndPassword({required String email,required String password})async{
    emit(AuthLoadingState());
    try{

final credential =await FirebaseAuth.instance.signInWithEmailAndPassword(
                    email: email,
                    password: password
                  );
                  final userDoc = await _firestore.collection('users').doc(credential.user!.uid).get();
    if (userDoc.exists) {
      currentUser = UserModel.fromMap(userDoc.data()!);
    }
    final authBox=Hive.box('auth_box');
    await authBox.put('isLoggedIn',true);
    await authBox.put('userId',credential.user!.uid);
      emit(AuthLoggedIn());
    }on FirebaseAuthException catch(e){
      emit(AuthFailureState(errorMessage: e.message??"somwthing went wrong"));
    }
  }
}