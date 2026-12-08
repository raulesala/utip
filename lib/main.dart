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
  int _personCount = 1;

  // Methods
  void increment() {
    setState(() {
      _personCount++;
    });
  }

  void decrement() {
    if (_personCount > 1) {
      setState(() {
        _personCount--;
      });
    }
  }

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
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: theme.colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: theme.colorScheme.primary),
              ),
              child: Column(
                children: [
                  Text('Total per Person', style: style?.copyWith(color: Colors.black54)),
                  Text('\$33.89', style: style?.copyWith(color: Colors.black54, 
                    fontSize: theme.textTheme.displaySmall!.fontSize,
                    ),
                  ),
                ],
              )),
          ),
          // Form
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              decoration: BoxDecoration(
                color: theme.colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: theme.colorScheme.primary),
              ),
              child: Column(
                children: [
                  TextField(
                    decoration: InputDecoration(
                      hintText: 'Amount',
                      hintStyle: style?.copyWith(color: Colors.black54),
                      prefixIcon: const Icon(Icons.attach_money, color: Colors.black54),
                      labelText: 'Bill Amount',
                    ),
                    keyboardType: TextInputType.number,
                    keyboardAppearance: Brightness.dark,
                    onChanged: (String value) {
                      print("$value"); // Handle bill amount change
                    },
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Split', style: style?.copyWith(color: Colors.black54)),
                      Row(
                        children: [
                          IconButton(
                            icon: Icon(Icons.remove, color:theme.colorScheme.primary),
                            onPressed: decrement,
                          ),
                          Text('$_personCount', style: style?.copyWith(color: Colors.black54)),
                          IconButton(
                            icon: Icon(Icons.add, color: theme.colorScheme.primary),
                            onPressed: increment,
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Text('Tip', style: style),
                  const SizedBox(height: 20),
                  Text('Number of People', style: style),
                  TextField(
                    decoration: InputDecoration(
                      hintText: 'Enter Number of People',
                      hintStyle: style?.copyWith(color: Colors.black54),
                    ),
                    keyboardType: TextInputType.number,
                  ),
                      Slider(
                        value: 15,
                        min: 0,
                        max: 30,
                        divisions: 30,
                        label: '15%',
                        onChanged: (double value) {
                          // Handle tip percentage change
                        },
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
  );
  }
}