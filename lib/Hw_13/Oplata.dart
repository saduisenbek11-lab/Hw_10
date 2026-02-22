import 'package:flutter/material.dart';
import 'package:flutter_application_5/Hw_13/ProductListPage.dart';

class Oplata extends StatelessWidget {

  const Oplata ({super.key});
  @override
  
  Widget build(BuildContext context) {
    return Scaffold(
     backgroundColor: Colors.white, 
     body: Center(
    child: Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      const Icon(
       Icons.check_circle,
       color: Colors.green,
       size: 100,
      ),
      SizedBox(height: 24),

      Text("Заказ успешно оформлен",
      style: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),),
      SizedBox(height: 8),

      Text("Количество товаров : 6",
      style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),
      ),
       SizedBox(height: 24),
       ElevatedButton(
        onPressed: (){
           Navigator.push(context,
           MaterialPageRoute(builder: (context)=>ProductListPage()),);
        }, child: Text("Вернуться в каталог")),
    ],
    ),
     ),
    );
  }}