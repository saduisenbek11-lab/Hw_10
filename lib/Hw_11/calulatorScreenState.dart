import 'package:flutter/material.dart';
import 'calulatorScreen.dart';
class Calulatorscreenstate extends State<Calulatorscreen>{
  final TextEditingController firstController = TextEditingController();
  final TextEditingController secondController = TextEditingController();

  double result = 0;

  double get firstValue => double.tryParse(firstController.text) ?? 0;
   double get secondValue => double.tryParse(secondController.text) ?? 0;

   void resetCalulator (){
    setState(() {
      firstController.clear();
      secondController.clear();
    });
   }
   
     @override
     Widget build(BuildContext context) {
   return Scaffold(
    backgroundColor: Colors.black,
    appBar: AppBar(
      backgroundColor: const Color.fromARGB(255, 28, 81, 30),
      title: Text("Калькулятор"),
      centerTitle: true,
    ),
   body: Padding(padding: EdgeInsetsGeometry.all(30),
   child: Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      TextField(
        controller: firstController,
        style: TextStyle(
          color: Colors.white,
          fontSize: 16,
        ),
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          labelText: "Первое число",
          labelStyle: TextStyle(
            color: Colors.white,
          ),
          border: OutlineInputBorder(),
        ),
      ),
    SizedBox(height: 20),

    TextField(
        controller: secondController,
        keyboardType: TextInputType.number,
        style: TextStyle(
          color: Colors.white,
          fontSize: 16,
        ),
        decoration: InputDecoration(
          labelText: "Второе число",
           labelStyle: TextStyle(
            color: Colors.white,
           ),
          border: OutlineInputBorder(),
        ),
      ),
    SizedBox(height: 15),
    
     Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [

                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      result = firstValue + secondValue;
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    shape: CircleBorder(),
                    padding: EdgeInsets.all(30),
                  ),
                  child: Text("+", style: TextStyle(fontSize: 30)),
                ),

                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      result = firstValue - secondValue;
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    shape: CircleBorder(),
                    padding: EdgeInsets.all(30),
                  ),
                  child: Text("−", style: TextStyle(fontSize: 30)),
                ), 

                  ElevatedButton(
                  onPressed: () {
                    setState(() {
                      result = firstValue * secondValue;
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    shape: CircleBorder(),
                    padding: EdgeInsets.all(30),
                  ),
                  child: Text("*", style: TextStyle(fontSize: 30)),
                ),

                  ElevatedButton(
                  onPressed: () {
                    setState(() {
                      if(secondValue==0){
                        result = 0;
                      }else{
                       result = firstValue / secondValue;
                      }
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    shape: CircleBorder(),
                    padding: EdgeInsets.all(30),
                  ),
                  child: Text(":", style: TextStyle(fontSize: 30)),
                ),
                  ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    fixedSize: Size(100, 60),
                  ),
                  onPressed: resetCalulator,
                  child: Text(
                    "Reset",
                    style: TextStyle(fontSize: 16),

                  ),
                ),
              ],
            ),
  SizedBox(height: 20),
 Container(
              width: double.infinity,
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                "Результат: $result",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
