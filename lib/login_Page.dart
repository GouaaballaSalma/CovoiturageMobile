import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:salmajat/ForgotPage.dart';
import 'package:salmajat/RegisterPage.dart';
import 'package:salmajat/HomePage.dart';
import 'package:salmajat/auth/auth.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({Key? key}) : super(key: key);

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  var email = "";
  var password = "";
  final _formKey = GlobalKey<FormState>();
  final emailcontroller = TextEditingController();
  final passcontroller = TextEditingController();

  // () {
  //                Navigator.push(context,
  //             MaterialPageRoute(builder: (context) => const HomePage(),));
  //            },

  void login() async {
    Auth auth = Auth();
    try{
      await auth.signInWithEmailAndPassword(email: emailcontroller.text, password: passcontroller.text);
    }on FirebaseAuthException catch(e){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message??"error")));
    }
  }

  bool _obscureText = true;

  @override
  void dispose() {
    emailcontroller.dispose();
    passcontroller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Icon(
              Icons.car_repair,
              size: 120,
            ),
            //hello
            Text(
              'hello dear',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
            SizedBox(height: 15),
            Text(
              'User Login',
              style: TextStyle(
                fontSize: 20,
              ),
            ),
            SizedBox(height: 20),

            //email text
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25.0),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  border: Border.all(color: Colors.white),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(left: 20.0),
                  child: TextFormField(
                    controller: emailcontroller,
                    // validator: (value) {
                    //   if (value == null || value.isEmpty) {
                    //     return 'Please enter your email';
                    //   } else if (value.contains('@')) {
                    //     return 'Please enter valid email';
                    //   }
                    //   return null;
                    // },
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      icon: Icon(
                        Icons.email,
                        color: Colors.grey[800],
                        size: 19,
                      ),
                      border: InputBorder.none,
                      hintText: 'Email',
                      hintStyle: TextStyle(
                        fontSize: 18.0,
                        color: Color.fromARGB(255, 102, 101, 101),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 10),
            //passwo
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25.0),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  border: Border.all(color: Colors.white),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(left: 20.0),
                  child: TextFormField(
                    controller: passcontroller,
                    // validator: (value) {
                    //   if (value == null || value.isEmpty) {
                    //     return 'Please enter your password';
                    //   }
                    //   return null;
                    // },
                    obscureText: _obscureText,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: 'Password',
                      suffixIcon: GestureDetector(
                                onTap: () {
                                  setState(() {
                                    _obscureText = !_obscureText;
                                  });
                                },
                                child: Icon(
                                  _obscureText
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                  color: Colors.grey[800],
                                ),
                              ),
                      icon: Icon(
                        Icons.lock,
                        color: Colors.grey[800],
                        size: 19,
                      ),
                      hintStyle: TextStyle(
                        fontSize: 18.0,
                        color: Color.fromARGB(255, 102, 101, 101),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 10),
            //sign in button
            
            Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25.0),
                child: Container(
                  padding: EdgeInsets.all(16),
                  decoration:BoxDecoration (
                    color: Colors.yellow,
                    borderRadius :BorderRadius.circular(12),
                                           ),

                       child: TextButton(
                  onPressed: login ,
               child: Padding(
                 padding: const EdgeInsets.symmetric(horizontal: 40.0),

                child:Center(
                   child: Text(
                      'Login',
                       style: TextStyle(
                       color: Colors.black,
                       fontWeight: FontWeight.bold,
                       fontSize: 18,
                                       ),
                                 ),
                ),
                                ),
                               ),
                ),

                    ),

            // Padding(
            //   padding: const EdgeInsets.symmetric(horizontal: 25.0),
            //   child: Container(
            //     padding: EdgeInsets.all(16),
            //     child: Row(children: [
            //       ElevatedButton(
            //           onPressed: () {
            //             if (_formKey.currentState!.validate()) {
            //               setState(() {
            //                 email = emailcontroller.text;
            //                 password = passcontroller.text;
            //               });
            //               login();
            //             }
            //           },
            //           child: Text(
            //             'Login',
            //             style: TextStyle(
            //               color: Colors.black,
            //               fontWeight: FontWeight.bold,
            //               fontSize: 18,
            //             ),
            //           ),
            //           // onLongPress: () {
            //           //   Navigator.push(
            //           //     context,
            //           //     MaterialPageRoute(builder: (context) => HomePage()),
            //           //   );
            //           // }
            //           ),
            //     ]),
            //   ),
            // ),
            
            SizedBox(height: 5),
            //forget passworD

            Padding(
              padding: const EdgeInsets.only(left:200.0),
              child: GestureDetector(
                  child: Text(
                    'Forgot Password ?',
                    style: TextStyle(
                      decoration: TextDecoration.underline,
                      color: Theme.of(context).colorScheme.secondary,
                      fontSize: 15,
                      
                    ),
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const ForgotPage()),
                    );
                  }
                  // onTap: () => Navigator.of(context).push(MaterialPageRoute(
                  //   builder: (context) => ForgotPage(),
                  //   )),
                  // onPressed: () {
                  //     Navigator.push(context,
                  //     MaterialPageRoute(builder: (context) => const HomePage(),));
                  //   },
                  ),
            ),
            //not a member?register
          SizedBox(height:15),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              // ignore: prefer_const_literals_to_create_immutables
              children: [
                Text(
                  'Not a member?',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => RegisterPage()),
                    );
                  },
                  child: Text(
                    ' Sign Up Now',
                    style: TextStyle(
                      color: Colors.yellow.shade800,       
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ]),
        ),
      ),
    );
  }
}
