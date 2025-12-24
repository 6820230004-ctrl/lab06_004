import 'package:flutter/material.dart';
import 'package:lab06_004/page/Bmi_page.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Myindex(),
  ));
}

class Myindex extends StatefulWidget {
  const Myindex({super.key});

  @override
  State<Myindex> createState() => _MyindexState();
}

class _MyindexState extends State<Myindex> {
  final _formKey = GlobalKey<FormState>();
  
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _surnameController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  final TextEditingController _weightController = TextEditingController(); 
  final TextEditingController _heightController = TextEditingController();

  String? _selectedGender; 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("BMI Calculator"),
        backgroundColor: const Color.fromARGB(255, 11, 214, 62),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("ชื่อ", style: TextStyle(fontSize: 18)),
                TextFormField(
                  controller: _nameController,
                  validator: (value) => value!.isEmpty ? 'กรุณากรอกชื่อ' : null,
                  decoration: const InputDecoration(border: OutlineInputBorder(), hintText: 'กรอกชื่อ', prefixIcon: Icon(Icons.person)),
                ),
                const SizedBox(height: 15),

                const Text("นามสกุล", style: TextStyle(fontSize: 18)),
                TextFormField(
                  controller: _surnameController,
                  validator: (value) => value!.isEmpty ? 'กรุณากรอกนามสกุล' : null,
                  decoration: const InputDecoration(border: OutlineInputBorder(), hintText: 'กรอกนามสกุล', prefixIcon: Icon(Icons.family_restroom)),
                ),
                const SizedBox(height: 15),

                const Text("อายุ (ปี)", style: TextStyle(fontSize: 18)),
                TextFormField(
                  controller: _ageController,
                  keyboardType: TextInputType.number,
                  validator: (value) => value!.isEmpty ? 'กรุณากรอกอายุ' : null,
                  decoration: const InputDecoration(border: OutlineInputBorder(), hintText: 'กรอกอายุ', prefixIcon: Icon(Icons.cake)),
                ),
                const SizedBox(height: 15),

                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text("น้ำหนัก (kg)", style: TextStyle(fontSize: 18)),
                          TextFormField(
                            controller: _weightController,
                            keyboardType: TextInputType.number,
                            validator: (value) => value!.isEmpty ? 'ระบุน้ำหนัก' : null,
                            decoration: const InputDecoration(border: OutlineInputBorder(), hintText: 'เช่น 60', prefixIcon: Icon(Icons.monitor_weight)),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text("ส่วนสูง (cm)", style: TextStyle(fontSize: 18)),
                          TextFormField(
                            controller: _heightController,
                            keyboardType: TextInputType.number,
                            validator: (value) => value!.isEmpty ? 'ระบุส่วนสูง' : null,
                            decoration: const InputDecoration(border: OutlineInputBorder(), hintText: 'เช่น 170', prefixIcon: Icon(Icons.height)),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 15),

                const Text("เพศ", style: TextStyle(fontSize: 18)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    ChoiceChip(
                      label: const Text('ชาย'),
                      avatar: const Icon(Icons.male),
                      selected: _selectedGender == 'ชาย',
                      selectedColor: Colors.blue.shade100,
                      onSelected: (bool selected) { setState(() { _selectedGender = selected ? 'ชาย' : null; }); },
                    ),
                    const SizedBox(width: 10),
                    ChoiceChip(
                      label: const Text('หญิง'),
                      avatar: const Icon(Icons.female),
                      selected: _selectedGender == 'หญิง',
                      selectedColor: Colors.pink.shade100,
                      onSelected: (bool selected) { setState(() { _selectedGender = selected ? 'หญิง' : null; }); },
                    ),
                  ],
                ),
                if (_selectedGender == null)
                   const Padding(padding: EdgeInsets.only(top: 5.0), child: Text("* กรุณาเลือกเพศ", style: TextStyle(color: Colors.red, fontSize: 12))),

                const SizedBox(height: 30),

                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: const Color.fromARGB(255, 2, 228, 59), foregroundColor: Colors.white),
                    onPressed: () {
                      if (_formKey.currentState!.validate() && _selectedGender != null) {
                        double weight = double.parse(_weightController.text);
                        double height = double.parse(_heightController.text) / 100;
                        double bmiResult = weight / (height * height);

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => BmiPage(
                              name: _nameController.text,
                              surname: _surnameController.text,
                              age: _ageController.text,
                              gender: _selectedGender!,
                              bmi: bmiResult,
                            ),
                          ),
                        );
                      } else if (_selectedGender == null) {
                        setState(() {});
                      }
                    },
                    child: const Text("คำนวณ BMI", style: TextStyle(fontSize: 18)),
                  ),
                ),
              ],
            ),
          ),
        ),
      )
    );
  }
}