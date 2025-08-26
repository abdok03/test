import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:hiwelcome/auth/login.dart';

class signup extends StatefulWidget {
  const signup({super.key});

  @override
  State<signup> createState() => _signupState();
}

class _signupState extends State<signup> {
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController name = TextEditingController();
  String? Function(String?)? validator;

  GlobalKey<FormState> fkey = GlobalKey<FormState>();
  bool z = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        // لحل مشكلة RenderBox + إضافة Scroll
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Form(
            key: fkey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    padding: const EdgeInsets.only(top: 40),
                    height: 120,
                    width: 100,
                    child: Image.asset(
                      'assets/download (1).png',
                      fit: BoxFit.cover,
                      height: 80,
                      width: 80,
                    ),
                  ),
                ),
                Container(
                  //margin: const EdgeInsets.all(10),
                  //padding: const EdgeInsets.all(10),
                  child: const Text(
                    'Sign Up',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
                    textAlign: TextAlign.start,
                  ),
                ),
                SizedBox(height: 20),
                Container(
                  // margin: const EdgeInsets.all(10),
                  //padding: const EdgeInsets.all(10),
                  child: const Text(
                    'Enter your credentials to continue',
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
                SizedBox(height: 20),
                const Text('UserName', style: TextStyle(color: Colors.grey)),
                const SizedBox(height: 10),
                TextFormField(
                  decoration: InputDecoration(
                    labelText: 'enter your UserName',
                    labelStyle: TextStyle(color: Colors.black),
                    border: UnderlineInputBorder(),
                    focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.black),
                    ),
                  ),
                  controller: name,
                ),
                SizedBox(height: 20),
                const Text('Email', style: TextStyle(color: Colors.grey)),
                const SizedBox(height: 10),
                TextFormField(
                  // ignore: body_might_complete_normally_nullable
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Email is required';
                    }
                    if (!value.contains('@')) {
                      return 'enter a valid email';
                    }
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
                          z = !z; // إصلاح تغيير الحالة
                        });
                      },
                      icon: Icon(z ? Icons.visibility : Icons.visibility_off),
                    ),
                  ),
                  controller: password,
                  obscureText: !z,
                ),
                SizedBox(height: 20),
                Text('By continuing you agree to our '),
                SizedBox(height: 20),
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
                              .createUserWithEmailAndPassword(
                                email: email.text,
                                password: password.text,
                              );
                               FirebaseAuth.instance.currentUser!
                          .sendEmailVerification();
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (context) => Login()),
                          );
                        } on FirebaseAuthException catch (e) {
                          if (e.code == 'weak-password') {
                            print('The password provided is too weak.');
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Center(
                                  child: Text(
                                    'The password provided is too weak',
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ),
                                backgroundColor: Colors.red,
                              ),
                            );
                          } else if (e.code == 'email-already-in-use') {
                            print('The account already exists for that email.');
                          }
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Center(
                                child: Text(
                                  'The account already exists for that email',
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                              backgroundColor: Colors.red,
                            ),
                          );
                        } catch (e) {
                          print(e);
                        }
                      }
                    },
                    child: Text(
                      'Sing Up',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
                SizedBox(height: 10),
                Container(
                  alignment: Alignment.bottomCenter,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Already have an account?',
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (context) => Login()),
                          );
                        },
                        child: Text(
                          'Log In',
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
