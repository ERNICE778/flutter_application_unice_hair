import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'services_screen.dart';
import 'appointments_screen.dart';
import 'profile_screen.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  final _pages = const [
    HomeScreen(),
    ServicesScreen(),
    AppointmentsScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _index, children: _pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'ACCUEIL'),
          NavigationDestination(icon: Icon(Icons.content_cut), label: 'SERVICES'),
          NavigationDestination(icon: Icon(Icons.calendar_month), label: 'RDV'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'PROFIL'),
        ],
      ),
    );
  }
}