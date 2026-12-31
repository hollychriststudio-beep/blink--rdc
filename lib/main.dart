import 'package:flutter/material.dart';

void main() => runApp(const BlinkApp());

const degrade = LinearGradient(
  colors: [Color(0xFF2D9CDB), Color(0xFF9B51E0), Color(0xFFEB5757)],
);

class BlinkApp extends StatelessWidget {
  const BlinkApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Blink',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.black,
      ),
      home: const Accueil(),
    );
  }
}

class Accueil extends StatefulWidget {
  const Accueil({super.key});
  @override
  State<Accueil> createState() => _AccueilState();
}

class _AccueilState extends State<Accueil> {
  int onglet = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView.builder(
            scrollDirection: Axis.vertical,
            itemCount: 3,
            itemBuilder: (context, i) => Container(
              color: Colors.black,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.remove_red_eye_outlined,
                        size: 72, color: Colors.white24),
                    const SizedBox(height: 16),
                    Text('Blink arrive, video ${i + 1}',
                        style: const TextStyle(color: Colors.white54)),
                  ],
                ),
              ),
            ),
          ),
          SafeArea(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Text('Abonnements',
                    style: TextStyle(color: Colors.white70, fontSize: 16)),
                SizedBox(width: 24),
                Text('Pour toi',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        color: Colors.black,
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _icone(Icons.home, 'Accueil', 0),
            _icone(Icons.explore_outlined, 'Decouvrir', 1),
            Container(
              width: 52,
              height: 36,
              decoration: BoxDecoration(
                gradient: degrade,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.add, color: Colors.white, size: 28),
            ),
            _icone(Icons.notifications_none, 'Notifications', 2),
            _icone(Icons.person_outline, 'Profil', 3),
          ],
        ),
      ),
    );
  }

  Widget _icone(IconData icone, String label, int index) {
    final actif = onglet == index;
    return GestureDetector(
      onTap: () => setState(() => onglet = index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icone, color: actif ? Colors.white : Colors.white54),
          Text(label,
              style: TextStyle(
                  color: actif ? Colors.white : Colors.white54,
                  fontSize: 10)),
        ],
      ),
    );
  }
}
