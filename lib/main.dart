import 'package:android_intent_plus/flag.dart';
import 'package:flutter/material.dart';
import 'package:android_intent_plus/android_intent.dart';

void main() {
  runApp(const MyApp());
}

// Main App
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const HomeScreen(),
    );
  }
}

// Drawer Widget to reuse
class AppDrawer extends StatelessWidget {
  final String selectedMenu;
  final Function(String) onMenuTap;

  const AppDrawer({
    super.key,
    required this.selectedMenu,
    required this.onMenuTap,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(
              color: Color.fromARGB(255, 245, 219, 52),
            ),
            child: Column(
              children: [
                Image.asset("assets/logo.jpeg", height: 80),
                const SizedBox(height: 8),
                const Text(
                  'Menu',
                  style: TextStyle(color: Colors.white, fontSize: 24),
                ),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text('Bluetooth Setting'),
            tileColor: selectedMenu == "Bluetooth Setting"
                ? const Color.fromARGB(255, 243, 224, 57)
                : null,
            onTap: () {
              onMenuTap("Bluetooth Setting");
              Navigator.pop(context);
              if (selectedMenu != "Bluetooth Setting") {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const BluetoothPage(),
                  ),
                );
              }
            },
          ),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Home'),
            tileColor: selectedMenu == "Home"
                ? const Color.fromARGB(255, 243, 224, 57)
                : null,
            onTap: () {
              onMenuTap("Home");
              Navigator.pop(context);
              if (selectedMenu != "Home") {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const HomeScreen()),
                  (route) => false,
                );
              }
            },
          ),
        ],
      ),
    );
  }
}

// Home Screen
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedMenu = "Home";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppBar('Home'),
      drawer: AppDrawer(
        selectedMenu: selectedMenu,
        onMenuTap: (menu) {
          setState(() {
            selectedMenu = menu;
          });
        },
      ),
      body: const Center(
        child: Text('Swipe from left or tap the menu icon to open the drawer'),
      ),
    );
  }

  AppBar buildAppBar(String title) {
    return AppBar(title: Text(title), backgroundColor: Colors.yellow);
  }
}

// Bluetooth Settings Page with updated UI
class BluetoothPage extends StatefulWidget {
  const BluetoothPage({super.key});

  @override
  State<BluetoothPage> createState() => _BluetoothPageState();
}

class _BluetoothPageState extends State<BluetoothPage> {
  String selectedMenu = "Bluetooth Setting";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppBar('Bluetooth Setting'),
      drawer: AppDrawer(
        selectedMenu: selectedMenu,
        onMenuTap: (menu) {
          setState(() {
            selectedMenu = menu;
          });
        },
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Yellow top section with rounded corners and logo
          Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              color: Color.fromARGB(255, 247, 221, 50),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            padding: const EdgeInsets.all(20),
             child: Image.asset("assets/logo.jpeg", width: 60),
          ),
          const SizedBox(height: 40),

          // Connect Button
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 8),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                minimumSize: const Size(double.infinity, 50),
              ),
             onPressed: () {
  final intent = AndroidIntent(
    action: 'android.settings.BLUETOOTH_SETTINGS',
    flags: [Flag.FLAG_ACTIVITY_NEW_TASK],
  );
  intent.launch();
},
              child: const Text('CONNECT'),
            ),
          ),

          // Disconnect Button
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 8),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: () {
                // Handle disconnect logic
              },
              child: const Text('DISCONNECT'),
            ),
          ),

          const SizedBox(height: 20),

          // Status message
          const Text('No Paired device found', style: TextStyle(fontSize: 16)),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue.shade900,
        onPressed: () {
          // Handle action, e.g., open message
        },
        child: const Icon(Icons.mail),
      ),
    );
  }

  AppBar buildAppBar(String title) {
    return AppBar(title: Text(title), backgroundColor: Colors.yellow);
  }
}
