import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:getxlearn/GetX_State_Screens/Fvt_Screen.dart';
import 'package:getxlearn/GetxControllers/Notification_Controller.dart';
import 'package:getxlearn/GetxControllers/Slider_Controller.dart';


class SliderNotificationScreen extends StatefulWidget {
  const SliderNotificationScreen({super.key});

  @override
  State<SliderNotificationScreen> createState() => _SliderNotificationScreenState();
}

class _SliderNotificationScreenState extends State<SliderNotificationScreen> {


  sliderController sController=Get.put(sliderController());
  notificationController nController = Get.put(notificationController());

  @override
  Widget build(BuildContext context) {
    print("rebuild");
    return Scaffold(
      backgroundColor: Colors.teal,
      appBar: AppBar(
        title: Text("Slider Example",style: TextStyle(color: Colors.white),),
        centerTitle: true,
        backgroundColor: Colors.blue,
        iconTheme: IconThemeData(
          color: Colors.white
        ),
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [

          const SizedBox(height: 50,),

         Padding(
           padding: const EdgeInsets.all(8.0),
           child: Card(
             elevation: 5,
             color: Colors.transparent,
             child: Padding(
               padding: const EdgeInsets.symmetric(horizontal: 40,vertical: 5),
               child: Row(
                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                 crossAxisAlignment: CrossAxisAlignment.center,
                 children: [
                   Text("Notifications",style: TextStyle(color: Colors.white),),
                   Obx((){
                     print(" switch rebuild");
                     return Switch(
                         value: nController.notstate.value,
                         onChanged: (value){
                           nController.updateValue(value);
                         }
                     );
                   })
                 ],
               ),
             ),
           ),
         ),

          const SizedBox(height: 50,),

          Obx((){
            print("container rebuild");
            return Center(
              child: Container(
                height: 100,
                width: 250,
                color: Colors.cyan.withOpacity(sController.sValue.value),
                child: Center(child: Text("Container 1")),

              ),
            );
          }),

          const SizedBox(height: 20,),

          Obx((){
            print("slider rebuild");
            return Slider(
                value: sController.sValue.value,
                onChanged: (value){
                  sController.setValue(value);
                });
          }),



          // obs actually listen to that obs value. if they change it rebuilds.

          // if we have 2 variable. and we increment. then the obx only rebuilds
          //that one which is being change. other not rebuild




        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: (){

          Get.to(FvtScreen());

        },
        child: Icon(Icons.add),
      ),
    );
  }
}
