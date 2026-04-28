import 'package:flutter/material.dart';
import 'view/click_counter.dart';
import 'view/task_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const MyLayout(),
    );
  }
}

class MyLayout extends StatefulWidget {
  const MyLayout({super.key});

  @override
  State<MyLayout> createState() => _MyLayoutState();
}

class _MyLayoutState extends State<MyLayout> {
  int _currentScreen = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Bloc Intro"), backgroundColor: Colors.blue),
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text(
                "Menu Principal",
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            ListTile(
              title: Text("Primeiro"),
              leading: Icon(Icons.abc_rounded),
              onTap: () {
                setState(() {
                  _currentScreen = 0;
                  Navigator.pop(context);
                });
              },
            ),
            ListTile(
              title: Text("Primeiro"),
              leading: Icon(Icons.abc_rounded),
              onTap: () {
                setState(() {
                  _currentScreen = 1;
                  Navigator.pop(context);
                });
              },
            ),
            ListTile(
              title: Text("Primeiro"),
              leading: Icon(Icons.abc_rounded),
              onTap: () {
                setState(() {
                  _currentScreen = 2;
                  Navigator.pop(context);
                });
              },
            ),
          ],
        ),
      ),
      body: IndexedStack(
        index: _currentScreen,
        children: [
          ClickCounter(title: ''),
          const MyScreenTarefasDiarias(),
          Container(color: Colors.yellow),
        ],
      ),
    );
  }
}
