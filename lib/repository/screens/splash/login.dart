import 'package:blinkit_app/repository/screens/navigationscreen.dart';
import 'package:blinkit_app/repository/screens/splash/signup.dart';
import 'package:flutter/material.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.fromLTRB(10, 30, 10, 0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Image.asset("assets/images/Blinkit Onboarding Screen.png"),
            SizedBox(height: 10),
            Image.asset("assets/images/logo.png"),
            SizedBox(height: 10),
            Text(
              "India's last minute app",
              style: TextStyle(
                color: Colors.black,
                fontFamily: 'poppins',
                fontWeight: FontWeight.bold,
                fontSize: 25,
              ),
            ),

            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              child: Container(
                height: 150,
                width: 350,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.white,
                ),
                child: Column(
                  children: [
                    Text(
                      'Deekshitha',
                      style: TextStyle(
                        fontSize: 14,
                        fontFamily: 'poppins',
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                    ),

                    Text(
                      '78277XXXX',
                      style: TextStyle(
                        fontSize: 14,
                        fontFamily: 'poppins',
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),

                    SizedBox(
                      height: 30,
                      width: 295,

                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => Navigationscreen(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0XFFE23744),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Login with',
                              style: TextStyle(
                                fontSize: 14,
                                fontFamily: 'poppins',
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(width: 5),
                            Image.asset('assets/images/zomato.png'),
                          ],
                        ),
                      ),
                    ),

                    Text(
                      'Access your saved addresses from Zomato automatically!',
                      style: TextStyle(
                        fontSize: 11,
                        fontFamily: 'poppins',
                        fontWeight: FontWeight.w400,
                        color: const Color.fromARGB(255, 83, 85, 86),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => Signup()),
                        );
                      },
                      child: Text(
                        'or Sign up with phone number',
                        style: TextStyle(
                          color: Color.fromARGB(255, 38, 146, 55),
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          fontFamily: 'poppins',
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
