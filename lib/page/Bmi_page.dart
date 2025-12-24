import 'package:flutter/material.dart';

class BmiPage extends StatelessWidget {
  const BmiPage({
    super.key, 
    required this.name, 
    required this.surname, 
    required this.age, 
    required this.gender,
    required this.bmi,
  });

  final String name;
  final String surname;
  final String age;
  final String gender;
  final double bmi;

  @override
  Widget build(BuildContext context) {
    String resultText;
    Color resultColor;

    if (bmi < 18.5) {
      resultText = "น้ำหนักน้อย / ผอม";
      resultColor = Colors.orange;
    } else if (bmi < 23) {
      resultText = "ปกติ (สมส่วน)";
      resultColor = Colors.green;
    } else if (bmi < 25) {
      resultText = "ท้วม / เริ่มอ้วน";
      resultColor = Colors.yellow.shade700;
    } else if (bmi < 30) {
      resultText = "อ้วน / อ้วน ";
      resultColor = Colors.orangeAccent;
    } else {
      resultText = "อ้วนมาก / อ้วนมาก";
      resultColor = Colors.red;
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("ผลลัพธ์การคำนวณ"),
        backgroundColor: const Color.fromARGB(255, 32, 221, 8),
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Card(
              elevation: 5,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text("ข้อมูลผู้ใช้งาน", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    const Divider(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(gender == 'ชาย' ? Icons.male : Icons.female, size: 50, color: Colors.blue),
                        const SizedBox(width: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("$name $surname", style: const TextStyle(fontSize: 18)),
                            Text("เพศ: $gender | อายุ: $age ปี", style: const TextStyle(color: Colors.grey)),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    const Text("ค่า BMI ของคุณคือ", style: TextStyle(fontSize: 16)),
                    Text(
                      bmi.toStringAsFixed(2), 
                      style: TextStyle(fontSize: 60, fontWeight: FontWeight.bold, color: resultColor),
                    ),
                    Text(
                      resultText,
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: resultColor),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 30),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color.fromARGB(255, 72, 80, 72), 
                          foregroundColor: Colors.white
                        ),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        icon: const Icon(Icons.refresh),
                        label: const Text("ย้อนกลับ"),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}