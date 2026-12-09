import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lab3',
      theme: ThemeData(colorSchemeSeed: Colors.deepPurple, useMaterial3: true),
      home: const HomePage(),
    );
  }
}

enum MenuAction { share, settings, about, help }

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _counter = 0;

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(message), duration: const Duration(seconds: 2)),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lab3'),
        backgroundColor: const Color(0xFFC73535), // same red as the Android lab
        foregroundColor: Colors.white,
        actions: [
          // Search: icon on the app bar instead of Share
          IconButton(
            icon: const Icon(Icons.search),
            tooltip: 'Search',
            onPressed: () => _showMessage('Search clicked!'),
          ),
          // Overflow (three-dot) menu with Share, Settings, About Us, and Help
          PopupMenuButton<MenuAction>(
            onSelected: (MenuAction action) {
              switch (action) {
                case MenuAction.share:
                  _showMessage('Share clicked!');
                  break;
                case MenuAction.settings:
                  _showMessage('Settings clicked!');
                  break;
                case MenuAction.about:
                  _showMessage('About clicked!');
                  break;
                case MenuAction.help:
                  _showMessage('Help clicked!');
                  break;
              }
            },
            itemBuilder: (BuildContext context) => const [
              PopupMenuItem(value: MenuAction.share, child: Text('Share')),
              PopupMenuItem(
                value: MenuAction.settings,
                child: Text('Settings'),
              ),
              PopupMenuItem(value: MenuAction.about, child: Text('About Us')),
              PopupMenuItem(value: MenuAction.help, child: Text('Help')),
            ],
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Hello World! $_counter'),
            const SizedBox(height: 24),
            ElevatedButton(
              key: const Key('btnStart'),
              onPressed: () {
                setState(() {
                  _counter++;
                });
              },
              onLongPress: () {
                setState(() {
                  _counter = 0;
                });
              },
              child: const Text('Start'),
            ),
            const SizedBox(height: 16),
            OutlinedButton(
              onPressed: () => _showMessage('Outlined Button clicked!'),
              child: const Text('Outlined Button'),
            ),
            const SizedBox(height: 16),
            TextButton(
              onPressed: () => SystemNavigator.pop(),
              child: const Text('Exit'),
            ),
            const SizedBox(height: 32),
            GestureDetector(
              onTap: () => _showMessage('Box tapped'),
              onDoubleTap: () => _showMessage('Box double-tapped'),
              onLongPress: () => _showMessage('Box long-pressed'),
              onPanUpdate: (details) => _showMessage(
                'Dragging: ${details.delta.dx.toStringAsFixed(1)}',
              ),
              child: Container(
                width: 200,
                height: 100,
                alignment: Alignment.center,
                color: Colors.amber,
                child: const Text('Touch me'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
