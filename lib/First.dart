import 'package:flutter/material.dart';
import 'package:salmajat/RegisterPage.dart';
import 'package:salmajat/login_Page.dart';
import 'main.dart';



class FirstPage extends StatefulWidget {
 const FirstPage({Key? key}): super(key: key);

  @override
  State<FirstPage> createState() => _FirstPageState();
}

class _FirstPageState extends State<FirstPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.yellow[500],
      body: Padding(
        padding: const EdgeInsets.only(top: 140),
        child: Column(
          children: [
          
            Center(
              child: CircleAvatar(
                radius: 100,
                child: ClipOval(
                  child: Image(
                    image:AssetImage('assets/img2.png'),
                      width: 350,
                      height: 350,
                      fit: BoxFit.cover,),
                ),
              ),
                  
            ),
            SizedBox(height: 80,),
                Container(
                
                  height: 45,
                  width: 130,
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(15),
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.amber,
                      spreadRadius: 1,
                      blurRadius: 5,
                      offset: Offset(2,2),
                    ),
                       BoxShadow(
                      color: Colors.amber,
                      spreadRadius: 1,
                      blurRadius: 5,
                      offset: Offset(-2,-2),
                    )
                  ],
                  ),
                   child: GestureDetector(
                        child:Center(
                          child:Text(
                           'Sign In',
                          style: TextStyle(
                          color: Theme.of(context).colorScheme.secondary,
                            fontSize: 18,
                            fontWeight: FontWeight.bold
                          
                          ),) , 

                        ), 
                        onTap: () {
                          Navigator.push(context,
                           MaterialPageRoute(builder:(context) => LoginPage()),
                          );
                        }),
                    
                ),
                SizedBox(height: 8,),
                Container(
                  height: 45,
                  width: 130,
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(15),
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.amber,
                      spreadRadius: 1,
                      blurRadius: 5,
                      offset: Offset(2,2),
                    ),
                       BoxShadow(
                      color: Colors.amber,
                      spreadRadius: 1,
                      blurRadius: 5,
                      offset: Offset(-2,-2),
                    )
                  ],
                  ),
                   child: GestureDetector(
                        child:Center(
                          child:Text(
                           'Sign Up',
                          style: TextStyle(
                          color: Theme.of(context).colorScheme.secondary,
                            fontSize: 18,
                            fontWeight: FontWeight.bold
                          
                          ),) , 
              
                        ), 
                        onTap: () {
                          Navigator.push(context,
                           MaterialPageRoute(builder:(context) => RegisterPage()),
                          );
                        }),
                ),
                
          ],
        ),
    
        
      ),
      
    );
  }
}