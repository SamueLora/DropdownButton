import 'package:flutter/material.dart';
import 'config/theme/app_theme.dart';
void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  
  bool isDarkMode = false;
  int selectedColorIndex=0;

  final List<String> colorNames = [
    "Morado",
    "Azul",
    "Turquesa",
    "Verde",
    "Amarillo",
    "Naranja",
    "Rosa",
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // quita la etiqueta DEBUG
      
      theme: AppTheme(
        isDarkmode: isDarkMode,
        selectColor: selectedColorIndex,
      ).theme(),
      
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Widget App'),
          actions: [
            IconButton(
              onPressed: () {
                setState(() {
                  isDarkMode = !isDarkMode;
                });
              },
              icon: Icon(isDarkMode ? Icons.dark_mode : Icons.light_mode),
            ),

            DropdownButton<int>(
              value: selectedColorIndex,
              underline: const SizedBox(), 
              icon: const Icon(Icons.arrow_downward_outlined, color: Colors.white),
              dropdownColor: Colors.white,
              items: List.generate(
                colorNames.length,
                (index) => DropdownMenuItem(
                  value: index,
                  child: Text(colorNames[index]),
                ),
              ),
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    selectedColorIndex = value;
                  });
                }
              },
            ),

          ],
        ),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Hello World!'),
              FilledButton(
                onPressed: () {},
                child: const Text('Press me'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
