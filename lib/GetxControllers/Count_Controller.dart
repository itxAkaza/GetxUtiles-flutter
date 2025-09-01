
import 'package:get/get.dart';

class countController extends GetxController{

  RxInt count=0.obs;  // Rx is getx datatypes. obs make it obserable. if it change it can be detected

  void incrementCounter(){

    count.value++;

  }




}