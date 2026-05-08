import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:todo_telegram/screens/home/chats.dart';
import 'package:todo_telegram/screens/home/todos.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final user = FirebaseAuth.instance.currentUser!;
  int currentIndex = 0;

  Future logout() async {
    await FirebaseAuth.instance.signOut();
  }

  final List<Widget> pages = [
    Todos(),
    Chats(),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Container(
          width: 40,
          height: 60,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: theme.colorScheme.onPrimary, width: 1),
          ),
           child: Center(
                          child: Text(
                            user.email![0].toUpperCase(),
                            style: const TextStyle(
                              fontSize: 35,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
        ),

        actions: [
          IconButton(onPressed: logout, icon: const Icon(Icons.logout)),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        indicatorColor: Colors.deepOrangeAccent,
        selectedIndex: currentIndex,
        onDestinationSelected: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        destinations:  [
          NavigationDestination(icon: Icon(Icons.home,color: Colors.indigoAccent), label: "Todos"),
          NavigationDestination(icon: Icon(Icons.chat,color: Colors.indigoAccent), label: "Chats"),
        ],
      ),

      body: pages[currentIndex],
    );
  }
}
