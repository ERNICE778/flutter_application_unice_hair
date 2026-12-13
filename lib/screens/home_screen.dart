import 'package:flutter/material.dart';
import '../core/app_nav.dart';
import '../core/theme.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Widget _categoryTile(String label, String asset) {
    return GestureDetector(
      onTap: () => AppNav.goToServices(label),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(asset, width: 90, height: 130, fit: BoxFit.cover),
          ),
          const SizedBox(height: 6),
          Text(label, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Center(child: Image.asset('assets/images/logo.png', height: 110)),
            const Center(
              child: Text('Sublimez vous chez Unice Hair',
                  style: TextStyle(fontStyle: FontStyle.italic, fontSize: 13)),
            ),
            const SizedBox(height: 16),
            TextField(
              readOnly: true,
              onTap: () => AppNav.goToServices(),
              decoration: const InputDecoration(
                hintText: 'Rechercher un soin ....',
                prefixIcon: Icon(Icons.search),
                isDense: true,
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  const Text('Votre prochaine coiffure commence ici',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () => AppNav.goToServices(),
                    child: const Text('RÉSERVEZ UN RENDEZ-VOUS →'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Center(
              child: Text('Nos Prestations',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _categoryTile('Tresses', 'assets/images/cat_tresses.png'),
                _categoryTile('Perruques', 'assets/images/cat_perruques.png'),
                _categoryTile('Soins', 'assets/images/cat_soins.png'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}