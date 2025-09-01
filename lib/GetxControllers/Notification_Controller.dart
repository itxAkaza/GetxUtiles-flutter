

import 'package:get/get.dart';

class notificationController extends GetxController{

  RxBool notstate=false.obs;

  void updateValue(bool newValue){

    notstate.value=newValue;

  }

}