import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';

class LoginController extends GetxController{

  final FirebaseAuth auth = FirebaseAuth.instance;
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();

  RxBool isLoading = false.obs;
  final loginKey = GlobalKey<FormState>();

  Future<void> LoginCont(String email,String password)async{
    try {
      isLoading.value = true;
      await auth.signInWithEmailAndPassword(
          email: email,
          password: password
      );

      // await auth.createUserWithEmailAndPassword(
      //     email: email, password: password
      // );

      Get.snackbar("Success",
          "Login Successfully",
          backgroundColor: Colors.green);

    } on FirebaseAuthException catch(e){
      String message;

      if(e.code == 'invalid-email'){
        message = 'Please enter a valid email address.';
      }else if(e.code == 'wrong-password'){
        message = 'Incorrect password.';
      }else{
        message = 'Login failed.';
      }

      Get.snackbar("Error!!!", message);

    }catch(e){
      Get.snackbar("Error!!!",
          "Login Failed",
          backgroundColor: Colors.red);
    } finally{
      isLoading.value = false;
    }
  }

  Future<void> signInWithGoogle() async {
    try {
      isLoading.value = true;

      final GoogleAuthProvider provider = GoogleAuthProvider();

      if (kIsWeb) {
        await auth.signInWithPopup(provider);
      }
      // else {
      //   final GoogleSignInAccount? googleUser = await googleSignIn.signIn();
      //
      //   if (googleUser == null) return;
      //
      //   final GoogleSignInAuthentication googleAuth =
      //   await googleUser.authentication;
      //
      //   final credential = GoogleAuthProvider.credential(
      //     accessToken: googleAuth.accessToken,
      //     idToken: googleAuth.idToken,
      //   );
      //
      //   await auth.signInWithCredential(credential);
      // }
      Get.snackbar(
        'Success',
        'Google sign-in successful',
        snackPosition: SnackPosition.BOTTOM,
      );
    } on FirebaseAuthException catch (e) {
      print(e);
      Get.snackbar(
        'Google Sign-In Failed',
        e.message ?? 'Authentication failed.',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      print(e);
      Get.snackbar(
        'Error',
        'Unable to sign in with Google.',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    await auth.signOut();
    // await googleSignIn.signOut();
  }

}