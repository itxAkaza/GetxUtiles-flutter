

import 'package:get/get.dart';

class fvtController extends GetxController{

  RxList<String> fruitsList =["Apple","Peach","Banana","Orange","Mangoes"].obs;
  RxList fvtFruitList=[].obs;

  void AddFvt(String name){
    fvtFruitList.add(name);
  }

  void RemoveFvt(String name){
    fvtFruitList.remove(name);
    print(fvtFruitList);
  }


}