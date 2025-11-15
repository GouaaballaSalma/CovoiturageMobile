import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  User? userId = FirebaseAuth.instance.currentUser;
  
  @override
  Widget build(BuildContext context) {
   return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.yellow[600],
        title: Container(
            child: Text(
          'Profile Page',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        )),
      ),
      
    body: Container(
      child:  Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.yellow,Colors.amber]
          ),
        ),
                height: 700,
                child: StreamBuilder(
                  stream: FirebaseFirestore.instance
                      .collection("users")
                      .where("uid", isEqualTo: userId?.uid)
                      .snapshots(),
                  builder: (context, AsyncSnapshot<QuerySnapshot> snapshot) {
                    if (snapshot.hasError) {
                      return Text("Something Wrong Here");
                    }
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return Center(
                        child: CupertinoActivityIndicator(),
                      );
                    }
                    if (snapshot.data!.docs.isEmpty) {
                      return Text("No data Found ");
                    }
                    if (snapshot != null && snapshot.data != null) {
                      return ListView.builder(
                        itemCount: snapshot.data!.docs.length,
                        itemBuilder: (context, index) {
                          return Column(children: [
SizedBox(height: 20,),
                   CircleAvatar(
                radius: 100,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: ClipOval(
                    child: Image(
                      image:AssetImage('assets/img2.png'),
                        width: 350,
                        height: 350,
                        fit: BoxFit.cover,),
                  ),
                ),
              ),
              SizedBox(height: 20,),
                            Card(
                              shadowColor:Colors.amber,
                          
                              shape: RoundedRectangleBorder(borderRadius:BorderRadius.circular(24) ),
                              child: ListTile(
                                title: Text("Name",
                                    style: TextStyle(color: Colors.amber)),
                                subtitle: Text(
                                  snapshot.data!.docs[index]['name'],
                                  style: TextStyle(color: Colors.grey[800]),
                                ),
                                
                              ),
                              elevation: 15,
                            ),
                         SizedBox(height: 10,),
                            Card(
                              shadowColor:Colors.amber,
                              shape: RoundedRectangleBorder(borderRadius:BorderRadius.circular(24) ),
                              child: ListTile(
                                  title: Text("Email :",
                                      style: TextStyle(color: Colors.amber)),
                                  
                                  subtitle: Text(
                                    snapshot.data!.docs[index]['email'],
                                    style: TextStyle(color: Colors.grey[800]),
                                  )),
                              elevation: 15,
                            ),
                      SizedBox(height: 10,),

                            Card(
                              shadowColor:Colors.amber,
                              shape: RoundedRectangleBorder(borderRadius:BorderRadius.circular(24) ),
                              child: ListTile(
                                  title: Text("Phone Number :",
                                      style: TextStyle(color: Colors.amber)),
                                 
                                  subtitle: Text(
                                    snapshot.data!.docs[index]['phonenumber'],
                                    style: TextStyle(color: Colors.grey[800]),
                                  )),
                              elevation: 15,
                            ),

                          ]);
                        },
                      );
                    }
                    return Container();
                  },
                ),
              ),
    ),
   );
   
   
   }}
  