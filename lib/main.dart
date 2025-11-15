import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:salmajat/navbar.dart';
import 'firebase_options.dart';
import 'package:flutter/material.dart';
import 'login_Page.dart';
import 'RegisterPage.dart';
import 'HomePage.dart';
import 'DriverPage.dart';
import 'ForgotPage.dart';
import 'First.dart';



void main()async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
 
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  final Future<FirebaseApp>_initialization= Firebase.initializeApp();

   @override
  Widget build(BuildContext context) {
 
        return MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Driver Hiring App',
    theme: ThemeData(
      primarySwatch: Colors.amber,
      ),
      home: StreamBuilder(
        stream:  FirebaseAuth.instance.userChanges(),
        builder:(context, snapshot) {
          if(snapshot.hasData){
            return HomePage();
          }
          else{
            return FirstPage(); 
          }
        },
      ),
      );
      
  

  }
}