import 'package:flutter/material.dart';


class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.green,
          title: Text("Alfa Sane App"),
          centerTitle: true,
        ),

        body:Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.lock_person, size: 80, color: Colors.blue,),
              SizedBox(height: 40),
              Text("Welcome Back", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),),
              SizedBox(height: 40),

              Container(
                width: 300,
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.grey)
                ),
                child: Row(
                  children: [
                    Icon(Icons.email, color: Colors.grey,),
                    SizedBox(width: 10),
                    Text("Enter Email", style: TextStyle(color: Colors.grey),)
                  ],
                ),
              ),
              SizedBox(height: 15,),
              Container(
                width: 300,
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.grey)
                ),
                child: Row(
                  children: [
                    Icon(Icons.password, color: Colors.grey,),
                    SizedBox(width: 10,),
                    Text("Passwoed", style: TextStyle(color: Colors.grey))

                  ],
                ),
              ),

              SizedBox(height: 15),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(horizontal: 100, vertical: 15)
                ),
                onPressed: (){
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content: Text("Login Successful!"),
                    backgroundColor: Colors.green,
                    duration: Duration(seconds: 2),
                    ));
                }, 
                child: Text("Log In", style: TextStyle(fontSize: 18),))



            ],
          ),
        )
      );
  }
}