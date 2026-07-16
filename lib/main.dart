import 'package:flutter/material.dart';
import 'package:sensors_plus/sensors_plus.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ShakePage(),
    );
  }
}

class ShakePage extends StatefulWidget {
  const ShakePage({super.key});

  @override
  State<ShakePage> createState() => _ShakePageState();
}

class _ShakePageState extends State<ShakePage> {
  double x = 0;
  double y = 0;
  double z = 0;

  Color warna = Colors.green;

  @override
  void initState() {
    super.initState();

    accelerometerEvents.listen((event) {
      setState(() {
        x = event.x;
        y = event.y;
        z = event.z;

        if (x.abs() > 4 || y.abs() > 4 || z.abs() > 15) {
          warna = Colors.red;
        } else {
          warna = Colors.green;
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: warna,
      appBar: AppBar(
        title: const Text("Shake Detector"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            const Icon(
              Icons.phone_android,
              size: 100,
            ),

            const SizedBox(height: 20),

            Text(
              "X : ${x.toStringAsFixed(2)}",
              style: const TextStyle(fontSize: 22),
            ),

            Text(
              "Y : ${y.toStringAsFixed(2)}",
              style: const TextStyle(fontSize: 22),
            ),

            Text(
              "Z : ${z.toStringAsFixed(2)}",
              style: const TextStyle(fontSize: 22),
            ),

            const SizedBox(height: 30),

            Text(
              warna == Colors.red
                  ? "Perangkat Digoyangkan"
                  : "Perangkat Diam",
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}