// ignore_for_file: prefer_const_constructors

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:salmajat/login_Page.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({Key? key}) : super(key: key);
  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  var name = " ";
  var email = " ";
  var password = " ";
  var confirmpassword = " ";
  var phone = " ";
  //text Controllers
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmpasswordController = TextEditingController();
  final _phoneController = TextEditingController();

  bool _obscureText = true;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmpasswordController.dispose();
    _phoneController.dispose();
    super.dispose();
  }



  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Form(
        key: _formKey,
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
            SizedBox(height: 10),
            Text(
              'User Register',
              style: TextStyle(
                fontSize: 20,
              ),
            ),
            SizedBox(height: 10),

            //User Name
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
                    controller: _nameController,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'Please enter your Name';
                      }
                      return null;
                    },
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: 'Name',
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
                    controller: _emailController,
                    validator: (value) {
                      if (value!.isEmpty ||
                          !value.contains(
                            "@gmail.com",
                          )) {
                        return 'Exemple@gmail.com';
                      }
                      return null;
                    },
                    decoration: InputDecoration(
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
                    controller: _passwordController,
                    validator: (value) {
                      if (value!.isEmpty || value.length < 6) {
                        return 'Minimum length is 6 characters';
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: 'Password',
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

            //confirm pass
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
                    controller: _confirmpasswordController,
                    validator: (value) {
                      if (value!.isEmpty ||
                          value.length < 6
                          ) {
                        return 'Minimum length is 6 characters';
                      }
                      else if(value != _passwordController.text){
                        return 'Please Enter The same password';
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: 'Confirm Password',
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

            //Phone number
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
                    controller: _phoneController,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'Please enter your phone Number';
                      }
                      return null;
                    },
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: 'Phone Number',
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
                decoration: BoxDecoration(
                  color: Colors.yellow,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: TextButton(
                  
                    onPressed: () async {
                            if (_formKey.currentState!.validate()) {
                              try {
                                UserCredential userCredential =
                                    await FirebaseAuth.instance
                                        .createUserWithEmailAndPassword(
                                            email: _emailController.text,
                                            password: _passwordController.text);
                                String uid = userCredential.user!.uid;

                                // Create a reference to the collection
                                CollectionReference usersRef = FirebaseFirestore
                                    .instance
                                    .collection('users');
                                // Add a new document with an auto-generated ID
                                DocumentReference newUserRef =
                                    await usersRef.add({
                                  'uid': uid,
                                  // Add additional user data here after authentication is successful
                                  'name': _nameController.text,
                                  'email': _emailController.text,
                                  'password': _passwordController.text,
                                  'confirmpassword ':_confirmpasswordController.text,
                                  'phonenumber': _phoneController.text,
                                });
                                print(
                                    'New user added with ID: ${newUserRef.id}');
                              } on FirebaseException catch (e) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      e.message ?? "error",
                                      style: TextStyle(color: Colors.red),
                                    ),
                                    action: SnackBarAction(
                                      label: 'Undo',
                                      onPressed: () {},
                                    ),
                                    backgroundColor:
                                        Colors.redAccent.withOpacity(0.1),
                                  ),
                                );
                              }
                            };
                          },
                  
                  child: Padding(
                 padding: const EdgeInsets.symmetric(horizontal: 40.0),
                    child: Center(
                      child: Text(
                        'Create Account',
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
            //         onPressed: () {
            //           if (_formKey.currentState!.validate()) {
            //             setState(() {
            //               email = _emailController.text;
            //               password = _passwordController.text;
            //               confirmpassword = _confirmpasswordController.text;
            //               name = _nameController.text;
            //               phone = _phoneController.text;
            //             });
            //             SignUp();
            //           }
            //         },
            //         child: Text(
            //           'Create Account',
            //           style: TextStyle(
            //             color: Colors.black,
            //             fontWeight: FontWeight.bold,
            //             fontSize: 18,
            //           ),
            //         ),
            //       ),
            //     ]),
            //   ),
            // ),

            SizedBox(height: 10),
            //not a member?register
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              // ignore: prefer_const_literals_to_create_immutables
              children: [
                Text(
                  'Already have an account ?',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => LoginPage(),
                      ),
                    );
                  },
                  child: Text(
                    ' Sign In here',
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
