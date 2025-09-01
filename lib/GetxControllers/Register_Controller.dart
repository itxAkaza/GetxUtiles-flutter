

import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class registerController extends GetxController{

  final emailController=TextEditingController().obs;
  final passwordController=TextEditingController().obs;

  RxBool isLoading=false.obs;

  //var myModel=<ApiModel>[].obs;




  Future<void> registerUser ()async{

     isLoading.value=true;

    try
    {
      final response= await http.post(Uri.parse("https://reqres.in/api/login"),
          body: {
            "email":emailController.value.text.toString(),
            "password": passwordController.value.text.toString(),
          },
          headers: {
            "x-api-key":"reqres-free-v1"
          }
      );

      if(response.statusCode==200){
        var data=jsonDecode(response.body);
        Get.snackbar(
            "",
            "",
            titleText: Text("Success"),
            messageText: Text("Id Token ${data["token"]}"),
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


      }
      else
        {
          Get.snackbar(
              "",
              "",
              titleText: Text("Error"),
              messageText: Text("Error occerd"),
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


        }
      isLoading.value=false;

    }
    catch(e)
    {
      Get.snackbar(
          "",
          "",
          titleText: Text("Error"),
          messageText: Text("Error occerd  ${e.toString()}"),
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
      isLoading.value=false;

    }
    

    
    




  }








}









// class WeatherController extends GetxController {
//   var weatherModel = Rxn<WeatherModel>();   //--Rxn is  nulable observer.
//   var isLoading = false.obs;
     //Rx<WeatherModel> weatherModel = Rx(WeatherModel(...)); // Non-nullable
//var weatherModel = WeatherModel(...).obs; // Less common, requires `.obs` extension
//
//   Future<void> fetchWeather(String city) async {
//     try {
//       isLoading.value = true;
//       final response = await http.get(Uri.parse(
//         'http://api.weatherapi.com/v1/current.json?key=495bc1d3ffb74a95aa250856250707&q=$city',
//       ));
//
//       if (response.statusCode == 200) {
//         final data = json.decode(response.body);
//         weatherModel.value = WeatherModel.fromJson(data);
//       } else {
//         print("Error code: ${response.statusCode}");
//         weatherModel.value = null;
//       }
//     } catch (e) {
//       print("Error: $e");
//       weatherModel.value = null;
//     } finally {
//       isLoading.value = false;
//     }
//   }
// }


// class WeatherScreen extends StatelessWidget {
//   final WeatherController controller = Get.put(WeatherController());
//   final TextEditingController searchController = TextEditingController();
//
//   @override
//   Widget build(BuildContext context) {
//     controller.fetchWeather("Faisalabad"); // default call
//
//     return Scaffold(
//       appBar: AppBar(title: Text("Weather App")),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             TextField(
//               controller: searchController,
//               decoration: InputDecoration(
//                 labelText: "Enter city",
//                 suffixIcon: IconButton(
//                   icon: Icon(Icons.search),
//                   onPressed: () {
//                     controller.fetchWeather(searchController.text.trim());
//                   },
//                 ),
//               ),
//             ),
//             const SizedBox(height: 20),
//             Obx(() {
//               if (controller.isLoading.value) {
//                 return CircularProgressIndicator();
//               }
//
//               final model = controller.weatherModel.value;
//
//               if (model == null) {
//                 return Text("No data found.");
//               }
//
//               return Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text("City: ${model.location.name}"),
//                   Text("Country: ${model.location.country}"),
//                   Text("Temp: ${model.current.tempC}°C"),
//                   Text("Updated: ${model.current.lastUpdated}"),
//                 ],
//               );
//             }),
//           ],
//         ),
//       ),
//     );
//   }
// }
