import 'package:flutter/material.dart';

// 1. Entry point of every Dart/Flutter app
void main() {
  runApp(const MyApp());
}

// 2. StatelessWidget = root shell (like App.tsx without local state)
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // MaterialApp sets up theme, navigation, and root structure
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CounterScreen(),
    );
  }
}

// 3. StatefulWidget = like a React component with useState()
class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  // State variable (like: const [count, setCount] = useState(0))
  int _count = 0;

  void _increment() {
    // setState() tells Flutter to re-run build() with the new value
    setState(() {
      _count++;
    });
  }

  void _reset() {
    setState(() {
      _count = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My First Flutter App'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Center(
        // Column = <View style={{ flexDirection: 'column' }}>
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, // like justifyContent: 'center'
          children: [
            const Text(
              'You pressed the button:',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 8), // Simple spacing (instead of marginBottom)
            Text(
              '$_count times',
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            // Row = <View style={{ flexDirection: 'row' }}>
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: _increment, // like onPress={increment}
                  child: const Text('Add +1'),
                ),
                const SizedBox(width: 12),
                OutlinedButton(
                  onPressed: _reset,
                  child: const Text('Reset'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}