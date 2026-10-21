import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginController extends GetxController{

  FirebaseAuth auth = FirebaseAuth.instance;
  RxBool isLoading = false.obs;
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  bool obscurePassword = false;
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  Future<void> LoginCont()async{
    try {
      isLoading.value = true;
      await auth.signInWithEmailAndPassword(
          email: email.text,
          password: password.text
      );
      Get.snackbar("Success", "Successfully Login");
    }on FirebaseAuthException catch(e){
      String message;

      if(e.code == 'invalid-email'){
        message = 'Please enter a valid email address.';
      }else if(e.code == 'wrong-password'){
        message = 'Incorrect password.';
      }else{
        message = 'Login failed.';
      }
      Get.snackbar("Error!!", message);
    }catch(e){
      print(e);
      Get.snackbar("Error!!", "Login Failed");
    } finally {
      isLoading.value = false;
    }
  }

}
