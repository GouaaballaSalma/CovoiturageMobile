import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class DriverPage extends StatefulWidget {
  const DriverPage({Key? key}) : super(key: key);

  @override
  State<DriverPage> createState() => _DriverPageState();
}

class _DriverPageState extends State<DriverPage> {
  final _formKey = GlobalKey<FormState>();
  var firstname = " ";
  var lastname = " ";
  var dparturecity = " ";
  var arrcity = " ";
  var carnumber = " ";
  var price = " ";
  var cin = " ";
  //text Controllers recuperer et moDifier le text 
  final _firstnameController = TextEditingController();
  final _lastnameController = TextEditingController();
  final _departureController = TextEditingController();
  final _arrcityController = TextEditingController();
  final _carnumberController = TextEditingController();
  final _priceController = TextEditingController();
  final _cinController = TextEditingController();

//sera masquer
  bool _obscureText = true;

  @override
  void dispose() {
    _firstnameController.dispose();
    _lastnameController.dispose();
    _departureController.dispose();
    _arrcityController.dispose();
    _carnumberController.dispose();
    _priceController.dispose();
    _cinController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Form(
        key: _formKey,
        child: Center(
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Icon(
              Icons.drive_eta,
              size: 90,
            ),
            Text(
              'Driver Information',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
                color: Colors.black,
              ),
            ),
           

            //first_name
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
                    controller: _firstnameController,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'Please enter your Name';
                      }
                      return null;
                    },
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: 'First Name',
                      hintStyle: TextStyle(
                        fontSize: 18.0,
                        color: Color.fromARGB(255, 102, 101, 101),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 5),

            //last_name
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
                    controller: _lastnameController,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'Please enter your Last Name';
                      }
                      return null;
                    },
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: 'Last Name',
                      hintStyle: TextStyle(
                        fontSize: 18.0,
                        color: Color.fromARGB(255, 102, 101, 101),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 6),

            //city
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
                    controller: _departureController,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'Please enter your Departure City';
                      }
                      return null;
                    },
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: 'Departure City',
                      hintStyle: TextStyle(
                        fontSize: 18.0,
                        color: Color.fromARGB(255, 102, 101, 101),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 6),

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
                    controller: _arrcityController,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'Please enter your City of arrival';
                      }
                      return null;
                    },
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: 'City of arrival',
                      hintStyle: TextStyle(
                        fontSize: 18.0,
                        color: Color.fromARGB(255, 102, 101, 101),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 6),

            //Matricule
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
                    controller: _carnumberController,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'Please enter your Car number';
                      }
                      return null;
                    },
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: 'Car Number',
                      hintStyle: TextStyle(
                        fontSize: 18.0,
                        color: Color.fromARGB(255, 102, 101, 101),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 6),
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
                    controller: _priceController,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'Please enter your Price';
                      }
                      return null;
                    },
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: 'Price',
                      hintStyle: TextStyle(
                        fontSize: 18.0,
                        color: Color.fromARGB(255, 102, 101, 101),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 6),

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
                    controller: _cinController,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'Please enter your CIN';
                      }
                      return null;
                    },
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: 'CIN',
                      hintStyle: TextStyle(
                        fontSize: 18.0,
                        color: Color.fromARGB(255, 102, 101, 101),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 6),

            //Save
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25.0),
              child: Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.yellow[500],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: TextButton(
                  onPressed: () async {
                    if (_formKey.currentState!.validate()) {
                      try {
                        final user = FirebaseAuth.instance.currentUser!;

                        // Create a reference to the collection
                        CollectionReference usersRef =
                            FirebaseFirestore.instance.collection('driver');
                        // Add a new document with an auto-generated ID
                        DocumentReference newUserRef = await usersRef.add({
                          // Add additional user data here after authentication is successful
                          'arrcity': _arrcityController.text,
                          'carnum': _carnumberController.text,
                          'cin': _cinController.text,
                          'departcity': _departureController.text,
                          'firstname': _firstnameController.text,
                          'lastname': _lastnameController.text,
                          'price': _priceController.text,
                        });
                        print('New driver added ');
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
                            backgroundColor: Colors.redAccent.withOpacity(0.1),
                          ),
                        );
                      }
                    }
                    ;
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30.0),
                    child: Center(
                      child: Text(
                        'Save',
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
            SizedBox(height: 8),
          ]),
        ),
      ),
    );
  }
}
