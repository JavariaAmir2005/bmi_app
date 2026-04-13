import 'package:flutter/material.dart';


void main() {
  runApp(BMICalculatorApp());
}

class BMICalculatorApp extends StatelessWidget {
  const BMICalculatorApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BMI',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 255, 201, 251)),
      ),
      debugShowCheckedModeBanner: false,
      home: BMICalculator(),
    );
  }
}

class BMICalculator extends StatefulWidget {
  const BMICalculator({super.key});


  @override
  _BMICalculatorState createState() => _BMICalculatorState();
}

class _BMICalculatorState extends State<BMICalculator> {
 final TextEditingController heightController =TextEditingController();
 final TextEditingController weightController=TextEditingController();
 
 String value ="";
 String category="";

 void calculateBMI()
 {
  if(heightController.text.isEmpty || weightController.text.isEmpty)
  {
  setState(() {
     value = "Please enter height and weight";
      category = "";
  
  });
  return;
  }
 
  double heightCm = double.parse(heightController.text);
  double weightKg = double.parse(weightController.text);

  double heightM=heightCm/100;
  double bmi =weightKg/(heightM*heightM);

  setState(() {
    value="Your BMI is ${bmi.toStringAsFixed(2)}";
    
      if (bmi < 18.5) {
        category = "Underweight";
      } else if (bmi < 25) {
        category = "Normal";
      } else if (bmi < 30) {
        category = "Overweight";
      } else {
        category = "Obese";
      }
  });
  }

  @override
  Widget build(BuildContext context) {
  
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("BMI App"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children:[ 
            
          SizedBox(
            width: 300,
            child: TextField(
              controller: heightController,
              keyboardType: TextInputType.number,
               decoration: InputDecoration(
                  labelText: "Height (cm)",
                  border: OutlineInputBorder(),
                ),
            ),
          ),
                SizedBox(height: 25),
          SizedBox(
            width: 300,
            child: TextField(
              controller:weightController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                   labelText: " Weight (kg)",
                  border: OutlineInputBorder(),
              ),
            ),
          ),
          SizedBox(height:25),
          ElevatedButton(onPressed: calculateBMI, child: Text("calculate BMI")
          ),
          SizedBox(height: 20),
          Text(value,style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),
             SizedBox(height: 10),
            Text(
              category,
              style: TextStyle(fontSize: 16, color: const Color.fromARGB(255, 243, 33, 131)),
            ),
        ]
        ),
        
      ),
  
    );
  }
}
