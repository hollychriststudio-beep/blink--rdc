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
      home: const BlinkHome(),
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

class BlinkHome extends StatefulWidget {
  const BlinkHome({super.key});
  @override
  State<BlinkHome> createState() => _BlinkHomeState();
}

class _BlinkHomeState extends State<BlinkHome> {
  int onglet = 0;
  String categorie = 'Tout';

  @override
  Widget build(BuildContext context) {
    final pages = [
      _accueil(),
      _decouvrir(),
      _simple('Publier', Icons.videocam_outlined),
      _notifications(),
      _profil(),
    ];
    return Scaffold(
      body: pages[onglet],
      bottomNavigationBar: Container(
        color: Colors.black,
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _icone(Icons.home, 'Accueil', 0),
            _icone(Icons.explore_outlined, 'Decouvrir', 1),
            GestureDetector(
              onTap: () => setState(() => onglet = 2),
              child: Container(
                width: 52, height: 36,
                decoration: BoxDecoration(
                    gradient: degrade,
                    borderRadius: BorderRadius.circular(12)),
                child: const Icon(Icons.add, color: Colors.white, size: 28),
              ),
            ),
            _icone(Icons.notifications_none, 'Notifications', 3),
            _icone(Icons.person_outline, 'Profil', 4),
          ],
        ),
      ),
    );
  }

  Widget _decouvrir() {
    final cats = ['Tout', 'Musique', 'Danse', 'Comedie', 'Sport', 'Cuisine'];
    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(14),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                  color: Colors.white12,
                  borderRadius: BorderRadius.circular(14)),
              child: const TextField(
                decoration: InputDecoration(
                  icon: Icon(Icons.search, color: Colors.white54),
                  hintText: 'Rechercher sur Blink',
                  border: InputBorder.none,
                ),
              ),
            ),
          ),
          SizedBox(
            height: 38,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              children: cats.map((c) {
                final actif = categorie == c;
                return GestureDetector(
                  onTap: () => setState(() => categorie = c),
                  child: Container(
                    margin: const EdgeInsets.only(right: 8),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      gradient: actif ? degrade : null,
                      color: actif ? null : Colors.white12,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(c,
                        style: TextStyle(
                            fontWeight:
                                actif ? FontWeight.bold : FontWeight.normal)),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 2),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3, childAspectRatio: 0.72,
                  crossAxisSpacing: 2, mainAxisSpacing: 2),
              itemCount: 12,
              itemBuilder: (context, i) {
                final v = videos[i % 3];
                return Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                        colors: v.couleurs,
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter),
                  ),
                  child: Stack(
                    children: [
                      const Center(
                          child: Icon(Icons.play_arrow,
                              color: Colors.white54, size: 30)),
                      Positioned(
                        left: 6, bottom: 6,
                        child: Row(
                          children: [
                            const Icon(Icons.remove_red_eye, size: 14),
                            const SizedBox(width: 4),
                            Text(format(v.clins),
                                style: const TextStyle(fontSize: 12)),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _notifications() {
    final lignes = [
      ['N', '@naya.lumbu a fait un Clin sur ta video', 'il y a 5 min'],
      ['K', '@kevin.mbuyi a commence a te suivre', 'il y a 1 h'],
      ['N', '@naya.lumbu t\'a envoye un cadeau : Rose', 'il y a 2 h'],
      ['B', 'Blink : bienvenue, tes 100 Clins sont arrives', 'hier'],
    ];
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text('Notifications',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: lignes.length,
              itemBuilder: (context, i) => ListTile(
                leading: Container(
                  width: 48, height: 48,
                  decoration: const BoxDecoration(
                      shape: BoxShape.circle, gradient: degrade),
                  child: Center(
                    child: Text(lignes[i][0],
                        style: const TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold)),
                  ),
                ),
                title: Text(lignes[i][1],
                    style: const TextStyle(fontSize: 15)),
                subtitle: Text(lignes[i][2],
                    style: const TextStyle(color: Colors.white54)),
                trailing: i == 0
                    ? Container(
                        width: 10, height: 10,
                        decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Color(0xFFEB5757)))
                    : null,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _simple(String titre, IconData icone) {
    return SafeArea(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icone, size: 64, color: Colors.white24),
            const SizedBox(height: 16),
            Text(titre,
                style: const TextStyle(
                    fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text('Ecran en construction',
                style: TextStyle(color: Colors.white54)),
          ],
        ),
      ),
    );
  }

  Widget _profil() {
    return SafeArea(
      child: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Text('@hollychrist',
                    style: TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold)),
                SizedBox(width: 8),
                Icon(Icons.remove_red_eye,
                    color: Color(0xFFF2C94C), size: 22),
                SizedBox(width: 4),
                Text('Fondateur',
                    style: TextStyle(color: Color(0xFFF2C94C))),
              ],
            ),
          ),
          Center(
            child: Container(
              width: 96, height: 96,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: degrade,
                border: Border.all(color: Colors.white, width: 3),
              ),
              child: const Center(
                child: Text('H',
                    style: TextStyle(
                        fontSize: 40, fontWeight: FontWeight.bold)),
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Center(
            child: Text('Exauce Maleme',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(height: 4),
          const Center(
            child: Text('Fondateur de Blink, Bunia',
                style: TextStyle(color: Colors.white70)),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _chiffre('0', 'Abonnements'),
              _chiffre('0', 'Abonnes'),
              _chiffre('100', 'Clins'),
            ],
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                        gradient: degrade,
                        borderRadius: BorderRadius.circular(12)),
                    child: const Center(
                      child: Text('Modifier le profil',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                        color: Colors.white12,
                        borderRadius: BorderRadius.circular(12)),
                    child: const Center(child: Text('Partager')),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Center(
            child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                border: Border.all(color: Color(0xFF9B51E0)),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text('Badge Pionnier',
                  style: TextStyle(color: Color(0xFFBB6BD9))),
            ),
          ),
          const SizedBox(height: 24),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3, childAspectRatio: 0.75,
                crossAxisSpacing: 2, mainAxisSpacing: 2),
            itemCount: 6,
            itemBuilder: (context, i) => Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [
                  videos[i % 3].couleurs[0],
                  videos[i % 3].couleurs[1],
                ]),
              ),
              child: const Center(
                child: Icon(Icons.play_arrow, color: Colors.white54),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _chiffre(String valeur, String label) {
    return Column(
      children: [
        Text(valeur,
            style: const TextStyle(
                fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(color: Colors.white54)),
      ],
    );
  }

  Widget _accueil() {
    return Stack(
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
                    couleur:
                        v.aime ? const Color(0xFFEB5757) : Colors.white,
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
