/*import 'package:email_otp/email_otp.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitialState());

  final formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  login() async {
    emit(AuthLoadingState());
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      emit(AuthSuccessState());
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        emit(AuthFailureState("No user found with this email."));
      } else if (e.code == 'wrong-password') {
        emit(AuthFailureState("Incorrect password."));
      } else {
        emit(AuthFailureState("An error occurred, please try again."));
      }
    } catch (_) {
      emit(AuthFailureState("An error occurred, please try again."));
    }
  }

  register() async {
    emit(AuthLoadingState());
    try {
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      User? user = credential.user;
      await user?.updateDisplayName(nameController.text.trim());

      await FirebaseFirestore.instance
          .collection("users")
          .doc(user?.uid)
          .set({
        "uid": user?.uid,
        "name": nameController.text.trim(),
        "email": emailController.text.trim(),
      });

      emit(AuthSuccessState());
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        emit(AuthFailureState("Password is too weak."));
      } else if (e.code == 'email-already-in-use') {
        emit(AuthFailureState("Email is already in use."));
      } else {
        emit(AuthFailureState("An error occurred, please try again."));
      }
    } catch (_) {
      emit(AuthFailureState("An error occurred, please try again."));
    }
  }

  Future<void> sendOtp(String email) async {
    emit(AuthLoading());

    bool ok = await EmailOTP.sendOTP(email: email);

    if (ok) {
      emit(OtpSentSuccess());
    } else {
      emit(AuthError("فشل إرسال OTP"));
    }
  }

  Future<void> verifyOtp(String otp) async {
    emit(AuthLoading());

    bool ok = await EmailOTP.verifyOTP(otp: otp);

    if (ok) {
      emit(OtpVerifiedSuccess());
    } else {
      emit(AuthError("OTP غير صحيح"));
    }
  }

  // Register
  Future<void> registerUser({
    required String email,
    required String password,
    required String name,
  }) async {
    emit(AuthLoading());

    try {
      final cred = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);

      await FirebaseFirestore.instance
          .collection("users")
          .doc(cred.user!.uid)
          .set({
        "uid": cred.user!.uid,
        "name": name,
        "email": email,
        "createdAt": DateTime.now(),
      });

      emit(RegisterSuccess());
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }
}*/

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:email_otp/email_otp.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:planit/feature/main/home.dart';

import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  /// -------------------------
  /// LOGIN
  /// -------------------------
  Future<void> login() async {
    emit(AuthLoading());

    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      emit(AuthSuccessState());
    } on FirebaseAuthException catch (e) {
      emit(AuthError(e.message ?? "Login error"));
    }
  }

  /// -------------------------
  /// SEND OTP
  /// -------------------------
  Future<void> sendOtp(String email) async {
    emit(AuthLoading());

    EmailOTP.config(
      appEmail: "yourapp@gmail.com",
      appName: "MyApp",
      otpLength: 6,
      otpType: OTPType.numeric,
    );

    bool ok = await EmailOTP.sendOTP(email: email);

    if (ok) {
      emit(OtpSentSuccess());
    } else {
      emit(AuthError("فشل إرسال OTP"));
    }
  }

  /// -------------------------
  /// VERIFY OTP
  /// -------------------------
  Future<void> verifyOtp(String otp) async {
    emit(AuthLoading());

    bool ok = await EmailOTP.verifyOTP(otp: otp);

    if (ok) {
      emit(OtpVerifiedSuccess());
    } else {
      emit(AuthError("OTP غير صحيح"));
    }
  }

  /// -------------------------
  /// REGISTER USER
  /// -------------------------
  Future<void> register({required String email, required String name, required String password}) async {
    emit(AuthLoading());

    try {
      final cred = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      await FirebaseFirestore.instance
          .collection("users")
          .doc(cred.user!.uid)
          .set({
        "uid": cred.user!.uid,
        "name": nameController.text.trim(),
        "email": emailController.text.trim(),
        "createdAt": DateTime.now(),
      });

      emit(RegisterSuccess());
    } on FirebaseAuthException catch (e) {
      emit(AuthError(e.message ?? "Register Error"));
    }
  }
}

