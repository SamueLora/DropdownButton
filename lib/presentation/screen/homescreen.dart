import 'package:flutter/material.dart';

class Homescreen extends StatefulWidget {

  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  bool isdarkmode=false; 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Widget App'),
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                isdarkmode=!isdarkmode;
              });
            },
            icon: const Icon(Icons.dark_mode),
          ),

          IconButton(onPressed: (){}, 
          icon:Icon(Icons.arrow_downward_outlined) 
          )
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
    );
  }
}
