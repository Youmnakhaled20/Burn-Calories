import 'package:caloriesburned/homescreen.dart';
import 'package:flutter/material.dart';

class Splashscreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(Duration(seconds:3 ),(){
        Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context)=>Homescreen())
        );
      });
    });
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Container(
          height: 150,
          width: 150,
          decoration: BoxDecoration(
            color: Color(0xFF556B2F),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              "Burn Calories",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),

    );
  }

}