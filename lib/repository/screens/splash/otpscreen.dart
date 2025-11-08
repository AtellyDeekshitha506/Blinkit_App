import 'package:blinkit_app/repository/screens/splash/signup.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class Otpscreen extends StatelessWidget {
  final String verificationId;
  final TextEditingController otpcontroller = TextEditingController();
  Otpscreen({super.key, required this.verificationId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Text(
              " OTP",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                decoration: TextDecoration.underline,
              ),
            ),
            Row(
              children: [
                TextField(
                  controller: otpcontroller,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: "Enter the otp",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(width: 2),
                    ),
                    prefixIcon: const Icon(Icons.lock),
                  ),
                ),
                ElevatedButton(
                  onPressed: () async {
                    try {
                      PhoneAuthCredential credential =
                          PhoneAuthProvider.credential(
                            verificationId: verificationId, // corrected
                            smsCode: otpcontroller.text.trim(),
                          );

                      await FirebaseAuth.instance.signInWithCredential(
                        credential,
                      );

                      // Navigate only if sign-in successful
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Signup()),
                      );
                    } catch (ex) {
                      debugPrint("OTP error:$ex");
                    }
                  },

                  child: Text("otp"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
