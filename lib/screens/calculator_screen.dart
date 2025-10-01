import 'package:flutter/material.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final TextEditingController num1Controller = TextEditingController();
  final TextEditingController num2Controller = TextEditingController();

  num firstnumber = 0;
  num secondnumber = 0;
  num result = 0;

  @override
  void dispose() {
    num1Controller.dispose();
    num2Controller.dispose();
    super.dispose();
  }

  void add() {
    setState(() {
      firstnumber = num.parse(num1Controller.text);
      secondnumber = num.parse(num2Controller.text);
      result = firstnumber + secondnumber;
    });
  }

  void sub() {
    setState(() {
      firstnumber = num.parse(num1Controller.text);
      secondnumber = num.parse(num2Controller.text);
      result = firstnumber - secondnumber;
    });
  }

  void mul() {
    setState(() {
      firstnumber = num.parse(num1Controller.text);
      secondnumber = num.parse(num2Controller.text);
      result = firstnumber * secondnumber;
    });
  }

  void div() {
    setState(() {
      firstnumber = num.parse(num1Controller.text);
      secondnumber = num.parse(num2Controller.text);
      result = firstnumber / secondnumber;
    });
  }
  void cle() {
    setState(() {
     num1Controller.clear();
      num2Controller.clear();
      result = 0;

    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Calculator Screen"),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TextField(
            controller: num1Controller,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              labelText: "Enter First Number",
            ),
          ),
          SizedBox(
            height: 20,
          ),
          TextField(
            controller: num2Controller,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              labelText: "Enter Second Number",
            ),
          ),
          SizedBox(
            height: 20,
          ),
          Text(
            "Result: $result",
            style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.blue),
          ),
          SizedBox(
            height: 150,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            mainAxisSize: MainAxisSize.min,
            
            children: [
              ElevatedButton(
                onPressed: () {
                  add();
                },
                child: Icon(Icons.add),
              ),
               SizedBox(
            height: 20,
          ),
          ElevatedButton(
            onPressed: () {
              sub();
            },
            child: Icon(Icons.remove),
          ),
          SizedBox(
            height: 20,
          ),
          ElevatedButton(onPressed: () {
            mul();
          }, child: Text( "Multiply")),
          SizedBox(
            height: 20,
          ),
          ElevatedButton(onPressed: () {
            div();
          }, child: Text("Divide")),
          SizedBox(
            height: 20,
          ),
          ElevatedButton(onPressed: () {
            cle();
          }, child: Text("Clear")),
          SizedBox(
            height: 20,
          ),
            ],
          ),
         
          
        ],
      ),
    );
  }
}
