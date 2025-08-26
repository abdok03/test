import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hiwelcome/auth/homePage.dart';
import 'package:hiwelcome/auth/signin.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  GlobalKey<FormState> fkey = GlobalKey<FormState>();
  String? Function(String?)? validator;
  bool viewpassword = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        // لحل مشكلة RenderBox + إضافة Scroll
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: Form(
            key: fkey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    padding: const EdgeInsets.only(top: 40),
                    height: 200,
                    width: 150,
                    child: Image.asset(
                      'assets/download (1).png',
                      fit: BoxFit.cover,
                      height: 80,
                      width: 80,
                    ),
                  ),
                ),
                Text(
                  'Login',
                  style: GoogleFonts.cairo(
                    fontWeight: FontWeight.bold,
                    fontSize: 25,
                    color: Colors.black,
                  ),
                  textAlign: TextAlign.start,
                ),
                SizedBox(height: 20),
                const Text('Enter your email and password'),
                SizedBox(height: 20),
                const Text('Email', style: TextStyle(color: Colors.grey)),
                const SizedBox(height: 10),
                TextFormField(
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Email is required';
                    }
                    if (!value.contains('@')) {
                      return 'enter a valid email';
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    labelText: 'enter your email',
                    labelStyle: TextStyle(color: Colors.black),
                    border: UnderlineInputBorder(),
                    focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.black),
                    ),
                  ),
                  controller: email,
                ),
                const SizedBox(height: 20),
                const Text('Password', style: TextStyle(color: Colors.grey)),
                const SizedBox(height: 10),

                TextFormField(
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Password is required';
                    }
                    if (value.length < 6) {
                      return 'Password must be at least 6 characters';
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    labelText: 'enter your password',
                    labelStyle: TextStyle(color: Colors.black),
                    border: UnderlineInputBorder(),
                    focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.black),
                    ),
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          viewpassword = !viewpassword; // إصلاح تغيير الحالة
                        });
                      },
                      icon: Icon(
                        viewpassword ? Icons.visibility : Icons.visibility_off,
                      ),
                    ),
                  ),
                  controller: password,
                  obscureText: !viewpassword,
                ),

                Container(
                  alignment: Alignment.topRight,
                  child: TextButton(
                    onPressed: () async {
                      if (email.text == '') {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Center(
                              child: Text(
                                ' please enter your email   ',
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                      try {
                        await FirebaseAuth.instance.sendPasswordResetEmail(
                          email: email.text,
                        );
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Center(
                              child: Text(
                                ' please cheek email verfied  ',
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                            backgroundColor: Colors.red,
                          ),
                        );
                      } catch (e) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Center(
                              child: Text(
                                ' please cheek the email correct  ',
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                    },
                    child: Text(
                      'Forget password ?',
                      textAlign: TextAlign.end,
                      style: TextStyle(color: Colors.black),
                    ),
                  ),
                ),

                Container(
                  //padding: EdgeInsets.all(5),
                  margin: EdgeInsets.all(10),
                  height: 50,
                  width: double.infinity,
                  child: MaterialButton(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                    height: 40,
                    color: Colors.green[400],
                    onPressed: () async {
                      if (fkey.currentState!.validate()) {
                        try {
                          // ignore: unused_local_variable
                          final credential = await FirebaseAuth.instance
                              .signInWithEmailAndPassword(
                                email: email.text,
                                password: password.text,
                              );
                          if (credential.user!.emailVerified) {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => Homepage(),
                              ),
                            );
                          } else {
                            FirebaseAuth.instance.currentUser!
                                .sendEmailVerification();
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Center(
                                  child: Text(
                                    ' please cheek email verfied  ',
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ),
                                backgroundColor: Colors.red,
                              ),
                            );
                          }
                        } on FirebaseAuthException catch (e) {
                          // ignore: unused_local_variable
                          String message = 'No user found for that email';
                          if (e.code == 'user-not-found') {
                            message = 'No user found for that email.';
                          } else if (e.code == 'wrong-password') {
                            message = ' incorrect password .';
                          }
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Center(
                                child: Text(
                                  'email or password error',
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                              backgroundColor: Colors.red,
                            ),
                          );
                        }
                      } else {
                        print('not valid');
                      }
                    },
                    child: Text(
                      'Log In',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
                Container(
                  alignment: Alignment.bottomCenter,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Dont have an account?',
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (context) => signup()),
                          );
                        },
                        child: Text(
                          'Singup',
                          style: TextStyle(color: Colors.green[400]),
                        ),
                      ),
                    ],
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
