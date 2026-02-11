import 'package:flutter/material.dart';
import 'config/theme.dart'; // Import the theme file we just created

void main() {
  runApp(const MoxieZealApp());
}

class MoxieZealApp extends StatelessWidget {
  const MoxieZealApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Moxie Zeal',
      debugShowCheckedModeBanner: false, // Cleaner look for demo
      
      // APPLY YOUR CUSTOM THEME HERE
      theme: AppTheme.darkTheme, 
      
      home: const MyHomePage(title: 'Moxie Zeal Demo'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // The AppBar color is now handled automatically by AppTheme (Navy Blue #011640)
      appBar: AppBar(
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Using your secondary text color for instructions
            Text(
              'You have pushed the button this many times:',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 10),
            // This will use Poppins font from your theme
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.displayMedium?.copyWith(
                color: AppColors.primary, // Electric Blue numbers
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        // The theme automatically styles this, but we can be explicit if needed
        backgroundColor: AppColors.primary, 
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}