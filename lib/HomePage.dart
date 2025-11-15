import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:salmajat/DriverPage.dart';
import 'package:salmajat/auth/auth.dart';
import 'package:salmajat/navbar.dart';

class HomePage extends StatefulWidget {
  static const String idPage = "home";
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.yellow[400],
      body: SafeArea(
        child: Center(
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Icon(
              Icons.car_repair,
              size: 150,
            ),
            SizedBox(height: 15),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25.0),
              child: Container(
                  height: 50,
                  width: 150,
                  decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: Colors.white),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.amber,
                          spreadRadius: 3,
                          blurRadius: 8,
                        ),
                      ]),
                  child: TextButton(
                    onPressed: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const navbar(),
                          ));
                    },
                    child: Text(
                      'User',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 30,
                        color: Colors.amber,
                      ),
                    ),
                  )),
            ),

            SizedBox(height: 10),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25.0),
              child: Container(
                  height: 50,
                  width: 150,
                  decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: Colors.white),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.amber,
                          spreadRadius: 3,
                          blurRadius: 8,
                        ),
                      ]),
                  child: TextButton(
                    onPressed: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const DriverPage(),
                          ));
                    },
                    child: Text(
                      'Driver',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 30,
                        color: Colors.amber,
                      ),
                    ),
                  )),
            ),

            SizedBox(height: 10),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25.0),
              child: Container(
                  height: 50,
                  width: 150,
                  decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: Colors.white),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.amber,
                          spreadRadius: 3,
                          blurRadius: 8,
                        ),
                      ]),
                  child: TextButton(
                    onPressed: () async {
                      if (FirebaseAuth.instance.currentUser != null) {
                        await FirebaseAuth.instance.signOut();
                      }
                    },
                    child: Text(
                      'Sign Out',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 30,
                        color: Colors.amber,
                      ),
                    ),
                  )),
            ),
            // Padding(
            //         padding: const EdgeInsets.symmetric(horizontal: 10.0),
            //         child: Container(
            //           padding: EdgeInsets.all(16),
            //           decoration:BoxDecoration (
            //             color: Colors.white,
            //             border: Border.all(color:Colors.white),
            //             borderRadius :BorderRadius.circular(12),
            //                                    ),

            //                child: TextButton(
            //           onPressed: () async {
            //                 if (FirebaseAuth.instance.currentUser != null) {
            //                   await FirebaseAuth.instance.signOut();
            //                 }
            //               },

            //         child:Center(
            //            child: Text("Sign Out",
            //                style: TextStyle(
            //                color: Colors.amber,
            //                fontWeight: FontWeight.bold,
            //                fontSize: 24,
            //                                ),
            //                          ),
            //         ),
            //                         ),
            //                        ),
            //         ),

            // ElevatedButton(
            //                 onPressed: () async {
            //                   if (FirebaseAuth.instance.currentUser != null) {
            //                     await FirebaseAuth.instance.signOut();
            //                   }
            //                 },
            //                 child: Text("signOut"))
          ]),
        ),
      ),
    );
  }
}
