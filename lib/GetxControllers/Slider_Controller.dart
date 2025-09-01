

import 'package:get/get.dart';

class sliderController extends GetxController{

  RxDouble sValue=0.9.obs;

  void setValue(double val){
    sValue.value=val;
  }



}