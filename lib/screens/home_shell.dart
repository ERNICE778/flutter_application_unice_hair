import 'package:flutter/material.dart';
import 'home_screen.dart';
import '../core/app_nav.dart';
import 'services_screen.dart';
import 'appointments_screen.dart';
import 'profile_screen.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

 @override
 State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  // int _index = 0;

  static const  _pages = [
    HomeScreen(),
    ServicesScreen(),
    AppointmentsScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: AppNav.tabIndex,
      builder: (context, index, _) => Scaffold(
        body: IndexedStack(index: index, children: _pages),
        bottomNavigationBar: NavigationBar(
          selectedIndex: index,
          onDestinationSelected: (i) => AppNav.tabIndex.value = i,
          destinations: const [
            NavigationDestination(icon: Icon(Icons.home_outlined), label: 'ACCUEIL'),
            NavigationDestination(icon: Icon(Icons.content_cut), label: 'SERVICES'),
            NavigationDestination(icon: Icon(Icons.calendar_month), label: 'RDV'),
            NavigationDestination(icon: Icon(Icons.person_outline), label: 'PROFIL'),
          ],
        ),
      ),
    );
  }
}