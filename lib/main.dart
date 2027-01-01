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
      theme: ThemeData.dark().copyWith(scaffoldBackgroundColor: Colors.black),
      home: const Accueil(),
    );
  }
}

class Video {
  final String pseudo, legende, musique, initiale;
  final List<Color> couleurs;
  int clins, commentaires;
  bool aime = false;
  Video(this.pseudo, this.legende, this.musique, this.initiale,
      this.couleurs, this.clins, this.commentaires);
}

final videos = [
  Video('@hollychrist', 'Bienvenue sur Blink, depuis Bunia',
      'Son original - hollychrist', 'H',
      [Color(0xFF1B2A6B), Color(0xFF9B51E0)], 12800, 342),
  Video('@naya.lumbu', 'Danse du matin, on commence fort',
      'Afrobeat mix', 'N',
      [Color(0xFF6B1B4D), Color(0xFFEB5757)], 8400, 128),
  Video('@kevin.mbuyi', 'Les collines de chez nous',
      'Son original - kevin.mbuyi', 'K',
      [Color(0xFF0F4C5C), Color(0xFF2D9CDB)], 3200, 56),
];

String format(int n) =>
    n >= 1000 ? '${(n / 1000).toStringAsFixed(1)}K' : '$n';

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
            itemCount: videos.length,
            itemBuilder: (context, i) => _pageVideo(videos[i]),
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
              width: 52, height: 36,
              decoration: BoxDecoration(
                  gradient: degrade,
                  borderRadius: BorderRadius.circular(12)),
              child: const Icon(Icons.add, color: Colors.white, size: 28),
            ),
            _icone(Icons.notifications_none, 'Notifications', 2),
            _icone(Icons.person_outline, 'Profil', 3),
          ],
        ),
      ),
    );
  }

  Widget _pageVideo(Video v) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: v.couleurs,
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Stack(
        children: [
          const Center(
            child: Icon(Icons.play_circle_outline,
                size: 72, color: Colors.white38),
          ),
          Positioned(
            right: 12, bottom: 24,
            child: Column(
              children: [
                Container(
                  width: 52, height: 52,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: degrade,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: Center(
                    child: Text(v.initiale,
                        style: const TextStyle(
                            fontSize: 22, fontWeight: FontWeight.bold)),
                  ),
                ),
                const SizedBox(height: 22),
                GestureDetector(
                  onTap: () => setState(() {
                    v.aime = !v.aime;
                    v.clins += v.aime ? 1 : -1;
                  }),
                  child: _action(
                    v.aime
                        ? Icons.remove_red_eye
                        : Icons.remove_red_eye_outlined,
                    format(v.clins),
                    couleur: v.aime ? const Color(0xFFEB5757) : Colors.white,
                  ),
                ),
                const SizedBox(height: 18),
                _action(Icons.chat_bubble_outline, format(v.commentaires)),
                const SizedBox(height: 18),
                _action(Icons.card_giftcard, 'Cadeau'),
                const SizedBox(height: 18),
                _action(Icons.share_outlined, 'Partager'),
              ],
            ),
          ),
          Positioned(
            left: 14, bottom: 24, right: 90,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(v.pseudo,
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                Text(v.legende, style: const TextStyle(fontSize: 15)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.music_note, size: 16),
                    const SizedBox(width: 6),
                    Expanded(child: Text(v.musique)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _action(IconData icone, String label,
      {Color couleur = Colors.white}) {
    return Column(
      children: [
        Icon(icone, size: 36, color: couleur),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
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
