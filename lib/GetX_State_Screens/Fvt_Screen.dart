import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getxlearn/GetxControllers/Fvt_Controller.dart';

class FvtScreen extends StatefulWidget {
  const FvtScreen({super.key});

  @override
  State<FvtScreen> createState() => _FvtScreenState();
}

class _FvtScreenState extends State<FvtScreen> {

  fvtController myfvtController=Get.put(fvtController());

  @override
  Widget build(BuildContext context) {
    print("rebuild");
    return Scaffold(

      appBar: AppBar(
        title: Text("Fvt Example",style: TextStyle(color: Colors.white),),
        centerTitle: true,
        backgroundColor: Colors.blue,
        iconTheme: IconThemeData(
            color: Colors.white
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [

            Expanded(
              child: ListView.builder(
                itemCount: myfvtController.fruitsList.length,
                  itemBuilder: (context,index){
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4,vertical: 4),
                      child: Card(
                        child: ListTile(
                          onTap: (){
                            
                            if(myfvtController.fvtFruitList.contains(myfvtController.fruitsList[index].toString())){
                              myfvtController.RemoveFvt(myfvtController.fruitsList[index].toString());
                            }
                            
                            else{
                              myfvtController.AddFvt(myfvtController.fruitsList[index].toString());
                            }

                          },
                          
                          title: Text(myfvtController.fruitsList[index].toString()),
                          trailing: Obx(()=>Icon(Icons.favorite,
                            color: myfvtController.fvtFruitList.contains(myfvtController.fruitsList[index].toString()) ? Colors.pinkAccent :Colors.white,
                          )),
                        
                        ),
                      ),
                    );
                  }
              ),
            )



          ],
        ),
      ),
    );
  }
}
