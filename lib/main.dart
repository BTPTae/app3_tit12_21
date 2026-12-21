
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF050816),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0B1125),
          foregroundColor: Colors.cyanAccent,
          centerTitle: true,
          elevation: 0,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFF101B35),
          labelStyle: const TextStyle(color: Colors.cyanAccent),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(color: Colors.blueAccent),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(
              color: Colors.cyanAccent,
              width: 2,
            ),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF123D65),
            foregroundColor: Colors.cyanAccent,
            padding: const EdgeInsets.symmetric(
              horizontal: 30,
              vertical: 16,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
              side: const BorderSide(color: Colors.cyanAccent),
            ),
          ),
        ),
      ),
      home: const MenuPage(),
    );
  }
}

// หน้าเมนู
class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("SYSTEM : MENU")),
      body: Center(
        child: Container(
          margin: const EdgeInsets.all(20),
          padding: const EdgeInsets.all(25),
          decoration: BoxDecoration(
            color: const Color(0xFF0B1125),
            border: Border.all(color: Colors.cyanAccent),
            borderRadius: BorderRadius.circular(20),
            boxShadow: const [
              BoxShadow(
                color: Colors.blueAccent,
                blurRadius: 15,
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.security,
                size: 80,
                color: Colors.cyanAccent,
              ),
              const SizedBox(height: 15),
              const Text(
                "SYSTEM",
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.cyanAccent,
                  letterSpacing: 5,
                ),
              ),
              const Text(
                "SELECT YOUR MISSION",
                style: TextStyle(color: Colors.white70),
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => Calculate1Page(),
                    ),
                  );
                },
                child: const Text("คำนวณ BMI"),
              ),
              const SizedBox(height: 15),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => Calculate2Page(),
                    ),
                  );
                },
                child: const Text("คำนวณ องศาฟาเรนไฮต์"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// หน้าคำนวณ BMI
class Calculate1Page extends StatefulWidget {
  const Calculate1Page({super.key});

  @override
  State<Calculate1Page> createState() => _Calculate1PageState();
}

class _Calculate1PageState extends State<Calculate1Page> {
  double bmi = 0;
  double w = 0;
  double h = 0;

  final weightController = TextEditingController();
  final heightController = TextEditingController();

  void calcutateBMI() {
    w = double.tryParse(weightController.text) ?? 0;
    h = double.tryParse(heightController.text) ?? 0;

    setState(() {
      bmi = w / (h * h);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("SYSTEM : BMI")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF0B1125),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.cyanAccent),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.blueAccent,
                    blurRadius: 10,
                  ),
                ],
              ),
              child: Column(
                children: [
                  const Icon(
                    Icons.monitor_heart,
                    size: 50,
                    color: Colors.cyanAccent,
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "STATUS : BMI",
                    style: TextStyle(
                      color: Colors.cyanAccent,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 15),
                  Text(
                    "น้ำหนัก ${w} kg",
                    style: const TextStyle(fontSize: 18),
                  ),
                  Text(
                    "ส่วนสูง ${h} m",
                    style: const TextStyle(fontSize: 18),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "BMI : ${bmi.toStringAsFixed(2)}",
                    style: const TextStyle(
                      color: Colors.cyanAccent,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),
            TextField(
              controller: weightController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                label: Text("น้ำหนัก (kg)"),
                icon: Icon(Icons.face, color: Colors.cyanAccent),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: heightController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                label: Text("ส่วนสูง (m)"),
                icon: Icon(Icons.man, color: Colors.cyanAccent),
              ),
            ),
            const SizedBox(height: 25),
            ElevatedButton(
              onPressed: calcutateBMI,
              child: const Text("EXECUTE : คำนวณ BMI"),
            ),
          ],
        ),
      ),
    );
  }
}

// หน้าคำนวณฟาเรนไฮต์
class Calculate2Page extends StatefulWidget {
  const Calculate2Page({super.key});

  @override
  State<Calculate2Page> createState() => _Calculate2PageState();
}

class _Calculate2PageState extends State<Calculate2Page> {
  double F = 0;
  double C = 0;

  final CelsiusController = TextEditingController();

  void calcutateFahrenheit() {
    C = double.tryParse(CelsiusController.text) ?? 0;

    setState(() {
      F = C * 9 / 5 + 32;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("SYSTEM : TEMPERATURE"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: const Color(0xFF0B1125),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.cyanAccent),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.blueAccent,
                    blurRadius: 15,
                  ),
                ],
              ),
              child: Column(
                children: [
                  const Icon(
                    Icons.thermostat,
                    size: 60,
                    color: Colors.cyanAccent,
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "SYSTEM : TEMPERATURE",
                    style: TextStyle(
                      color: Colors.cyanAccent,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    "CELSIUS : $C °C",
                    style: const TextStyle(fontSize: 20),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "${F.toStringAsFixed(2)} °F",
                    style: const TextStyle(
                      color: Colors.cyanAccent,
                      fontSize: 35,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),
            TextField(
              controller: CelsiusController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                label: Text("องศาเซลเซียส"),
                icon: Icon(
                  Icons.cloud,
                  color: Colors.cyanAccent,
                ),
              ),
            ),
            const SizedBox(height: 25),
            ElevatedButton(
              onPressed: calcutateFahrenheit,
              child: const Text("EXECUTE : CONVERT"),
            ),
          ],
        ),
      ),
    );
  }
}
