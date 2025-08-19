import 'package:flutter/material.dart';
import 'package:caloriesburned/resultscreen.dart';
enum Activities{Walking,running,biking}
class Homescreen extends StatefulWidget {
  const Homescreen({super.key});
  @override
  State<StatefulWidget> createState() => _Homescreen();
}
class _Homescreen extends State<Homescreen>{
  double time=10;
  int weight = 20;
  Activities?SelectedActivity;
  double calories = 0;
  void calculateCalories() {
    if (SelectedActivity== Activities.running) {
      calories = weight * time * 0.12;
    } else if (SelectedActivity == Activities.Walking) {
      calories = weight * time * 0.06;
    } else if (SelectedActivity == Activities.biking) {
      calories = weight * time * 0.08;
    }
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ResultScreen(
          calories: calories,
          selectedActivity: SelectedActivity!,
          time: time,
          weight: weight,
        ),

      ),
    );
  }
  void incrasew() {
    setState(() {
      weight++;
    });
  }

  void decraesew() {
    setState(() {
      weight--;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:Color(0xFF556B2F),
      body:Center(
        child:Column(
          children: [
            Expanded(
              child:Padding(
                padding:EdgeInsets.all(16) ,
              child: Row(
                children: [
                  Expanded(child:Padding(padding:
                  EdgeInsets.all(10.0),
                  child:GestureDetector(
                    onTap:(){
                      setState(() {
                        SelectedActivity=Activities.Walking;
                      });
                    },
                    child:Container(
                      height:170 ,
                      decoration:BoxDecoration(
                        borderRadius:BorderRadius.circular(20) ,
                        color:SelectedActivity==Activities.Walking?Color(0xFFB9FBC0):Colors.white.withOpacity(0.2),
                      ) ,
                      child:Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.directions_walk),
                          Text("Walk",
                            style: TextStyle(
                              fontSize: 20,
                              color: Colors.black,
                            ),
                          )
                        ],
                      ) ,
                    ) ,
                  ) ,
                  ),
                  ),
                  SizedBox(width: 5,),
                  Expanded(child:Padding(padding:
                  EdgeInsets.all(8.0),
                    child:GestureDetector(
                      onTap:(){
                        setState(() {
                          SelectedActivity=Activities.biking;
                        });
                      },
                      child:Container(
                        height:170 ,
                        decoration:BoxDecoration(
                          borderRadius:BorderRadius.circular(20) ,
                          color:SelectedActivity==Activities.biking?Color(0xFFB9FBC0):Colors.white.withOpacity(0.2),
                        ) ,
                        child:Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.directions_bike_outlined),
                            Text("Bike",
                              style: TextStyle(
                                fontSize: 20,
                                color: Colors.black,
                              ),
                            )
                          ],
                        ) ,
                      ) ,
                    ) ,
                  ),
                  ),
                  SizedBox(width: 5,),
                  Expanded(child:Padding(padding:
                  EdgeInsets.all(8.0),
                    child:GestureDetector(
                      onTap:(){
                        setState(() {
                          SelectedActivity=Activities.running;
                        });
                      },
                      child:Container(
                        height:170 ,
                        decoration:BoxDecoration(
                          borderRadius:BorderRadius.circular(20) ,
                          color:SelectedActivity==Activities.running?Color(0xFFB9FBC0):Colors.white.withOpacity(0.2),
                        ) ,
                        child:Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.run_circle_outlined),
                            Text("Run",
                              style: TextStyle(
                                fontSize: 20,
                                color: Colors.black,
                              ),
                            )
                          ],
                        ) ,
                      ) ,
                    ) ,
                  ),
                  ),
                  SizedBox(width: 5,),
                ],
              ),
                ) ,
              ),
            Expanded(
                child:Padding(padding:EdgeInsets.all(8),
                  child:Container(
                    height:170 ,
                    decoration: BoxDecoration(
                      borderRadius:BorderRadius.circular(20) ,
                      color: Colors.white.withOpacity(0.2),
                    ),
                    child: Column(
                      mainAxisAlignment:MainAxisAlignment.center ,
                      children: [
                       Text("Time",style:
                         TextStyle(
                           color:Colors.black,
                           fontSize:40,
                           fontWeight: FontWeight.bold,
                         )
                         ,),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment:CrossAxisAlignment.baseline ,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Text("${time.round()}",
                                style:
                                TextStyle(
                                  color:Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                            ),
                            Text("Mn",
                              style:
                              TextStyle(
                                color:Colors.white,
                              ),
                            ),
                              ],
                        ),
                        Slider(
                            thumbColor:Color(0xFF0B6623) ,
                              activeColor:Color(0xFF0B6623) ,
                            value:time ,
                          min: 10,
                          max: 120,
                          onChanged:(value){
                              setState(() {
                                time=value;
                              });
                          },
                        ),
                      ],
                    ),
                  ) ,
                ),
            ),
            Expanded(
              child:Padding(
                padding:EdgeInsets.all(7.0),
                child:Container(
                  decoration: BoxDecoration(
                    borderRadius:BorderRadius.circular(20) ,
                    color: Colors.white.withOpacity(0.2),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "WEIGHT",
                        style: TextStyle(fontSize: 20, color: Colors.black),
                      ),
                      Text(
                        "$weight",
                        style: TextStyle(fontSize: 50, color: Colors.white),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          FloatingActionButton(
                            heroTag: "btn1",
                            onPressed: decraesew,
                            child: Icon(Icons.remove),
                            mini: true,
                          ),
                          SizedBox(width: 20),
                          FloatingActionButton(
                            heroTag: "btn2",
                            onPressed: incrasew,
                            child: Icon(Icons.add),
                            mini: true,
                          ),
                        ],
                      ),
                    ],
                  ),
                ) ,
              ),
            ),
            SizedBox(height: 10),
            Container(
              width:350,
              color: Colors.white.withOpacity(0.2),
              child: MaterialButton(
                onPressed:calculateCalories,

                child: Text(
                  "CALCULATE",
                  style: TextStyle(fontSize: 25, color: Colors.black),
                ),
              ),
            ),
            SizedBox(height: 20,)


          ],
        ) ,
        ) ,
      ) ;

  }

}


