import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

String Documentid = "";

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.yellow[600],
        title: Container(
            child: Text(
          'Home Page',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        )),
      ),
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Container(
          height: 1300,
          width: 1300,
          child: StreamBuilder(
            stream: FirebaseFirestore.instance.collection("driver").snapshots(),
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
                    Documentid = snapshot.data!.docs[index].id;
                    return Column(children: [
                      Container(
                        margin: EdgeInsets.only(bottom: 15),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(20),
                              bottomRight: Radius.circular(20)),
                          color: Colors.yellow[400],
                        ),
                        child: ListTile(
                          title: Text('Full name : ' +
                              snapshot.data!.docs[index]['firstname'] +
                              ' ' +
                              snapshot.data!.docs[index]['lastname'],
                               style: TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                              ),
                            
                             
                          subtitle: Text('from : ' +
                              snapshot.data!.docs[index]['departcity'] +
                              ' To: ' +
                              snapshot.data!.docs[index]['arrcity'] +
                              '\nCar Number :' +
                              snapshot.data!.docs[index]['carnum'],
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                              ),),
                          trailing: SingleChildScrollView(
                            physics: NeverScrollableScrollPhysics(),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                    Text(
                                  snapshot.data!.docs[index]['price'] + 'DHs',
                                  style: TextStyle(
                                    fontSize: 16,
                                    
                                  ),
                                ),
                                IconButton(
                                  icon: Icon(
                                    Icons.delete,
                                    size: 16,
                                  ),
                                  onPressed: () {
                                    // Get the DocumentReference for the document to be deleted
                                    DocumentReference documentReference =
                                        FirebaseFirestore.instance
                                            .collection('driver')
                                            .doc(Documentid);
                                    // Delete the document from the Firestore database
                                    documentReference.delete();
                                    print("Deleted Succesfully");
                                  },
                                ),
                            
                              ],
                            ),
                          ),
                          leading: Icon(
                            Icons.account_circle_rounded,
                            size: 50,
                          ),
                          onTap: () {},
                          iconColor: Colors.black,
                        ),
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
  }
}
      
      
  //////////////////////////////////////////////////////////    
      
      
      
      
      
      
      
      
      
      
      
      
      
          
            
           
            
