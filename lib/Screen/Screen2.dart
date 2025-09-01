import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getxlearn/Theme/Dark_Theme.dart';
import 'package:getxlearn/Theme/Light_Theme.dart';

class Screen2 extends StatefulWidget {
  // var data;
  //  Screen2({super.key,this.data=""});
   const Screen2({super.key});

  @override
  State<Screen2> createState() => _Screen2State();
}

class _Screen2State extends State<Screen2> {
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        // title: Text("GetX practice ${widget.data}",style: TextStyle(color: Colors.white),),
        title: Text("GetX practice ${Get.arguments[0]}",style: TextStyle(color: Colors.white),),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.primary,
        iconTheme: IconThemeData(
          color: Colors.white
        ),
      ),

      body: Column(
        children: [

          Card(
            child: ListTile(
              title: Text("UpperMessageDialog".tr),
              subtitle: Text("LowerMessegeDialog".tr),
              onTap: (){
                Get.defaultDialog(
                    title: "My Dialog",
                    titleStyle: TextStyle(color: Colors.white),
                    titlePadding: EdgeInsets.symmetric(vertical: 8),
                    contentPadding: EdgeInsets.symmetric(horizontal: 3,vertical: 20),

                    content: Column(
                      children: [
                        Text("For content. ",style: TextStyle(color: Colors.white)),
                        Text("It is for the custom content ",style: TextStyle(color: Colors.white)),
                      ],
                    ),
                    confirm: TextButton(
                        onPressed: (){
                          Get.back();
                        },
                        child: Text("confirm",style: TextStyle(color: Colors.green),)
                    ),
                    cancel: TextButton(
                        onPressed: (){
                          Get.back();
                        },
                        child: Text("Cancel",style: TextStyle(color: Colors.red),)
                    ),
                    backgroundColor: Colors.teal,
                    buttonColor: Colors.black.withOpacity(0.5)


                );
              },
            ),
          ),
          SizedBox(height: 10,),
          Card(
            child: ListTile(
              title: Text("UpperMessageBottomSheet".tr),
              subtitle: Text("LowerMessegeBottomSheet".tr),
              onTap: (){
                Get.bottomSheet(
                    backgroundColor: Colors.teal,
                    barrierColor: Colors.black.withOpacity(0.5),
                    // isScrollControlled: true,
                    Container(
                      //  height: 80, for height adjust
                      child: Column(
                        children: [

                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: ListTile(
                              title: Text("Light Mode",style: TextStyle(color: Colors.white),),
                              leading: Icon(Icons.light_mode,color: Colors.white),
                              onTap: (){
                                Get.back(); // Close the bottom sheet
                                Get.changeTheme(LightMode);

                              },
                            ),
                          ),



                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: ListTile(
                              title: Text("Dark Mode",style: TextStyle(color: Colors.white)),
                              leading: Icon(Icons.dark_mode,color: Colors.white,),
                              onTap: (){
                                Get.back(); // Close the bottom sheet
                                Get.changeTheme(DarkMode);

                              },
                            ),
                          ),


                        ],
                      ),


                    )

                );

              },
            ),
          ),

          Center(
            child: TextButton(
                onPressed: (){
                  Get.back();
                },
                child: Text("Getx Screen 1")
            ),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              OutlinedButton(
                  onPressed: (){
                    Get.updateLocale(Locale("en","US"));
                  },
                  child: Text("English")
              ),
              SizedBox(width: 10,),
              OutlinedButton(
                  onPressed: (){
                    Get.updateLocale(Locale("ur","PK"));
                  },
                  child: Text("Urdu")
              )
            ],
          ),

          SizedBox(height: 30,),

          Center(child: Text("greeting".trParams({"name":"Abdullah"}),style: TextStyle(fontSize: 20),))


        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: (){
          Get.snackbar(
              "Get x", //title_text=>Text for customization
              "Practice Snack Bar",
              duration: const Duration(seconds: 3),
              snackPosition: SnackPosition.TOP,
              backgroundColor: Colors.blue,
              backgroundGradient: LinearGradient(
                  colors: [
                    Colors.teal,
                    Colors.tealAccent
                  ]
              ),
              icon: Icon(Icons.access_time_outlined,
                color: Colors.white,
              ),
              colorText: Colors.white,
              shouldIconPulse: true,
              margin: EdgeInsets.symmetric(horizontal: 8,vertical: 80),
              borderRadius: 8,
              snackStyle: SnackStyle.FLOATING,
              barBlur: 3

          );
        },
        child: Icon(Icons.add_rounded),
      ),

    );
  }
}

