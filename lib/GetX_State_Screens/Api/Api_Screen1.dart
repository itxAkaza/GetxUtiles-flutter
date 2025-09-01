import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getxlearn/GetxControllers/Register_Controller.dart';

class ApiRegisterScreen extends StatefulWidget {
  const ApiRegisterScreen({super.key});

  @override
  State<ApiRegisterScreen> createState() => _ApiRegisterScreenState();
}

class _ApiRegisterScreenState extends State<ApiRegisterScreen> {


  registerController RegisterController=Get.put(registerController());


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Getx Login Example",style: TextStyle(color: Colors.white),),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [

            TextFormField(
              controller:RegisterController.emailController.value ,
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.email_outlined),
                hintText: "Enter Email"
              ),
            ),

            SizedBox(height: 10,),
            TextFormField(
              controller:RegisterController.passwordController.value ,
              decoration: InputDecoration(
                  prefixIcon: Icon(Icons.lock),
                  hintText: "Enter password"
              ),
            ),



            SizedBox(height: 10,),
            Obx((){

              return  InkWell(
                onTap: RegisterController.registerUser,
                child: Container(
                  height: 60,
                  width: MediaQuery.of(context).size.width * 0.8 ,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.teal,
                  ),

                  child:RegisterController.isLoading.value==true ? Center(child: CircularProgressIndicator(color: Colors.white,)) : Center(child: Text("Login",style: TextStyle(color: Colors.white),)),
                ),
              );

            })



          ],
        ),
      ),
    );
  }
}
