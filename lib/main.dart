import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

// 1. เปลี่ยนจาก StatelessWidget เป็น StatefulWidget
class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  // 2. ประกาศตัวแปรเก็บชื่อไฟล์รูปภาพไว้ที่นี่
  var activeDice = 'assets/images/dice-1.png';

  // 3. ย้ายฟังก์ชัน rollDice มาไว้ข้างใน Class นี้
  void rollDice() {
    setState(() {
      var dice = Random().nextInt(6) + 1;
      activeDice = 'assets/images/dice-$dice.png';
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Container(
          width: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color.fromARGB(255, 47, 127, 238), Color.fromARGB(255, 253, 121, 198)],
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // แสดงรูปภาพตามตัวแปร activeDice
              Image.asset(
                activeDice,
                width: 200,
              ),
              const SizedBox(height: 20),
              TextButton(
                style: TextButton.styleFrom(
                  backgroundColor: Colors.white,
                  padding: const EdgeInsets.all(16),
                ),
                onPressed: rollDice, // เรียกใช้ฟังก์ชันเมื่อกดปุ่ม
                child: const Text('Roll the Dice'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}