import 'package:caloriesburned/homescreen.dart';
import 'package:flutter/material.dart';

class ResultScreen extends StatelessWidget {
  final double calories;
final Activities selectedActivity;
  final double time;
  final int weight;

  const ResultScreen({super.key, required this.calories,required this. selectedActivity,required this.time,required this.weight});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:Center(
        child: Column(
          children: [
            SizedBox(height:70 ,),
            Container(
              decoration:BoxDecoration(
              color:Colors.white.withOpacity(0.2),
                borderRadius:BorderRadius.circular(30) 
              ) ,
              height:400 ,
              child:Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("All Details",
                  style: TextStyle(
                    fontSize:30 ,
                    fontWeight:FontWeight.bold ,
                    color:Colors.white,
                  ),
                  ),

                  Text("Activity: $selectedActivity",
                      style: const TextStyle(fontSize: 22, color: Colors.white)),
                  SizedBox(height: 5,),
                  Text("Time: ${time.round()} min",
                      style: const TextStyle(fontSize: 22, color: Colors.white)),
                  SizedBox(height: 5,),
                  Text("Weight: $weight kg",
                      style: const TextStyle(fontSize: 22, color: Colors.white)),
                  const SizedBox(height: 5),
                  Text("Calories burned: ${calories.toStringAsFixed(1)}",
                      style: const TextStyle(
                          fontSize: 28,
                          color: Colors.orange,
                          fontWeight: FontWeight.bold)),

                ],
              ) ,
            ),
            Container(
              height: 60,
              width: double.infinity,
              color:  Color(0xFF556B2F),
              child: MaterialButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text(
                  "RE - CALCULATE",
                  style: TextStyle(fontSize: 25, color: Colors.white),
                ),
              ),
            ),
          ],

        ),


      ) ,
      backgroundColor:Color(0xFF556B2F) ,
    );
  }
}
