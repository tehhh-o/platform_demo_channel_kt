import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: HomePage(),
    );
  }
}
class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}
class _HomePageState extends State<HomePage> {
  static const platform =
  MethodChannel("com.example.platform/channel");
  String androidVersion = "Unknown";
  Future<void> getAndroidVersion() async {
    try {
      final String result =
      await platform.invokeMethod("getAndroidVersion");
      setState(() {
        androidVersion = result;
      });
    } on PlatformException catch (e) {
      setState(() {
        androidVersion = "Failed: ${e.message}";
      });
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Platform Channel Demo")),
      body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                androidVersion,
                style: const TextStyle(fontSize: 20),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: getAndroidVersion,
                child: const Text("Get Android Version"),
              ),
            ],
          ),
      ),
    );
  }
}