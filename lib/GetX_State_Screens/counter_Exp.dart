import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getxlearn/GetX_State_Screens/Slider_Notification_Screen.dart';
import 'package:getxlearn/GetxControllers/Count_Controller.dart';

class CounterExpScreen extends StatefulWidget {
  const CounterExpScreen({super.key});

  @override
  State<CounterExpScreen> createState() => _CounterExpScreenState();
}

class _CounterExpScreenState extends State<CounterExpScreen> {


  final countController controller= Get.put(countController()); 
  // it is dependency. by put. we make it available. by this
  //we can access our class data


  @override
  Widget build(BuildContext context) {
    print("rebuild");
    return Scaffold(
      appBar: AppBar(
        title: Text("Counter Example",style: TextStyle(color: Colors.white),),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          
          Center(
            child: Obx((){
              print("obx 1 rebuild");
              return Text(controller.count.toString(),style: TextStyle(fontSize: 25),);
            }),
          ),

          // obs actually listen to that obs value. if they change it rebuilds.

          // if we have 2 variable. and we increment. then the obx only rebuilds
          //that one which is being change. other not rebuild


          SizedBox(height: 8,),
          Center(
            child: TextButton(
                onPressed: (){
                  Get.to(SliderNotificationScreen());
                },
                child: Text("Slider Screen")
            ),
          ),


        ],
      ),
      floatingActionButton: FloatingActionButton(
          onPressed: (){
            controller.incrementCounter(); // we call the method. it increase. and it will be obserable
          },
        child: Icon(Icons.add),
      ),
    );
  }
}
