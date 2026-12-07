import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    print("MyApp Widget: ${context.widget}");
    return MaterialApp(
      title: 'UTip App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const Utip(),
    );
  }
}

class Utip extends StatefulWidget {
  const new({super.key});

  @override
  State<Utip> createState() => _UtipState();
}

class _UtipState extends State<Utip> {
  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    // Add Style
    final style = theme.textTheme.titleMedium?.copyWith(
      color: theme.colorScheme.onPrimary,
      fontWeight: FontWeight.bold,
    );
    print("UTip Widget: ${context.widget}");
    return Scaffold(
      appBar: AppBar(title: const Text('UTip'),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: theme.colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              children: [
                Text('Total per Person', style: style),
                Text('\$23.89', style: style?.copyWith(color: theme.colorScheme.onPrimary, 
                  fontSize: theme.textTheme.displaySmall!.fontSize,
                  ),
                ),
              ],
            )),
        ],
      ),
  );
  }
}