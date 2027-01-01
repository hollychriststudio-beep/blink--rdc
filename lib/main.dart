import 'dart:io';
import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:video_player/video_player.dart';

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
  final String? chemin;
  int clins, commentaires;
  bool aime = false;
  Video(this.pseudo, this.legende, this.musique, this.initiale,
      this.couleurs, this.clins, this.commentaires, {this.chemin});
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
      CameraBlink(
        onClose: () => setState(() => onglet = 0),
        onPublier: (legende, chemin) {
          setState(() {
            videos.insert(
                0,
                Video('@hollychrist', legende,
                    'Son original - hollychrist', 'H',
                    [Color(0xFF9B51E0), Color(0xFFEB5757)], 0, 0,
                    chemin: chemin));
            onglet = 0;
          });
        },
      ),
      _notifications(),
      _profil(),
    ];
    return Scaffold(
      body: pages[onglet],
      bottomNavigationBar: onglet == 2
          ? null
          : Container(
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
                      child: const Icon(Icons.add,
                          color: Colors.white, size: 28),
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
                    child: Text(c),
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
                final v = videos[i % videos.length];
                return Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(colors: v.couleurs),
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
                title: Text(lignes[i][1]),
                subtitle: Text(lignes[i][2],
                    style: const TextStyle(color: Colors.white54)),
              ),
            ),
          ),
        ],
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
                  style:
                      TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
          const SizedBox(height: 4),
          const Center(
              child: Text('Fondateur de Blink, Bunia',
                  style: TextStyle(color: Colors.white70))),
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
                gradient: LinearGradient(
                    colors: videos[i % videos.length].couleurs),
              ),
              child: const Center(
                  child: Icon(Icons.play_arrow, color: Colors.white54)),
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
    return Stack(
      fit: StackFit.expand,
      children: [
        if (v.chemin != null)
          LectureVideo(chemin: v.chemin!)
        else
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: v.couleurs,
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: const Center(
                child: Icon(Icons.play_circle_outline,
                    size: 72, color: Colors.white38)),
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

class LectureVideo extends StatefulWidget {
  final String chemin;
  const LectureVideo({super.key, required this.chemin});
  @override
  State<LectureVideo> createState() => _LectureVideoState();
}

class _LectureVideoState extends State<LectureVideo> {
  late VideoPlayerController controleur;
  bool pret = false;

  @override
  void initState() {
    super.initState();
    controleur = VideoPlayerController.file(File(widget.chemin));
    controleur.initialize().then((_) {
      controleur.setLooping(true);
      controleur.play();
      if (mounted) setState(() => pret = true);
    });
  }

  @override
  void dispose() {
    controleur.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!pret) {
      return Container(
        color: Colors.black,
        child: const Center(child: CircularProgressIndicator()),
      );
    }
    return GestureDetector(
      onTap: () {
        setState(() {
          controleur.value.isPlaying
              ? controleur.pause()
              : controleur.play();
        });
      },
      child: Stack(
        fit: StackFit.expand,
        children: [
          FittedBox(
            fit: BoxFit.cover,
            child: SizedBox(
              width: controleur.value.size.width,
              height: controleur.value.size.height,
              child: VideoPlayer(controleur),
            ),
          ),
          if (!controleur.value.isPlaying)
            const Center(
                child: Icon(Icons.play_arrow,
                    size: 84, color: Colors.white70)),
        ],
      ),
    );
  }
}

class CameraBlink extends StatefulWidget {
  final VoidCallback onClose;
  final void Function(String, String?) onPublier;
  const CameraBlink(
      {super.key, required this.onClose, required this.onPublier});
  @override
  State<CameraBlink> createState() => _CameraBlinkState();
}

class _CameraBlinkState extends State<CameraBlink> {
  CameraController? controleur;
  List<CameraDescription> cameras = [];
  int indexCamera = 0;
  bool enregistre = false;
  String filtre = 'Glamour';
  String? dernierChemin;

  final filtres = {
    'Naturel': Colors.transparent,
    'Glamour': Color(0xFFFF9EC6),
    'Rouge': Color(0xFFEB5757),
    'Cils': Color(0xFF9B51E0),
    'Paillettes': Color(0xFFF2C94C),
    'Reine': Color(0xFF2D9CDB),
    'Chaud': Color(0xFFF2994A),
    'Froid': Color(0xFF56CCF2),
    'Noir et blanc': Colors.grey,
  };

  @override
  void initState() {
    super.initState();
    _demarrer();
  }

  Future<void> _demarrer() async {
    cameras = await availableCameras();
    if (cameras.isEmpty) return;
    indexCamera = cameras.indexWhere(
        (c) => c.lensDirection == CameraLensDirection.front);
    if (indexCamera < 0) indexCamera = 0;
    await _ouvrir(indexCamera);
  }

  Future<void> _ouvrir(int i) async {
    await controleur?.dispose();
    controleur = CameraController(cameras[i], ResolutionPreset.high,
        enableAudio: true);
    await controleur!.initialize();
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    controleur?.dispose();
    super.dispose();
  }

  Future<void> _retourner() async {
    if (cameras.length < 2) return;
    indexCamera = (indexCamera + 1) % cameras.length;
    await _ouvrir(indexCamera);
  }

  Future<void> _enregistrer() async {
    if (controleur == null || !controleur!.value.isInitialized) return;
    if (enregistre) {
      final fichier = await controleur!.stopVideoRecording();
      setState(() {
        enregistre = false;
        dernierChemin = fichier.path;
      });
    } else {
      await controleur!.startVideoRecording();
      setState(() => enregistre = true);
    }
  }

  void _suivant() {
    final texte = TextEditingController();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF161616),
      builder: (context) => Padding(
        padding: EdgeInsets.only(
            left: 16, right: 16, top: 16,
            bottom: MediaQuery.of(context).viewInsets.bottom + 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Publier sur Blink',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            Text(
                dernierChemin == null
                    ? 'Attention : aucune video filmee'
                    : 'Video prete, filtre : $filtre',
                style: const TextStyle(color: Colors.white54)),
            const SizedBox(height: 14),
            TextField(
              controller: texte,
              decoration: InputDecoration(
                hintText: 'Ecris une legende... #Bunia #Congo',
                filled: true,
                fillColor: Colors.white12,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none),
              ),
            ),
            const SizedBox(height: 14),
            GestureDetector(
              onTap: () {
                Navigator.pop(context);
                widget.onPublier(
                    texte.text.isEmpty
                        ? 'Ma premiere video Blink'
                        : texte.text,
                    dernierChemin);
              },
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(
                    gradient: degrade,
                    borderRadius: BorderRadius.circular(14)),
                child: const Center(
                  child: Text('Publier',
                      style: TextStyle(
                          fontSize: 17, fontWeight: FontWeight.bold)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _outil(IconData icone, String label, VoidCallback action) {
    return GestureDetector(
      onTap: action,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 18),
        child: Column(
          children: [
            Icon(icone, size: 28),
            const SizedBox(height: 3),
            Text(label, style: const TextStyle(fontSize: 11)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pret = controleur != null && controleur!.value.isInitialized;
    return Stack(
      fit: StackFit.expand,
      children: [
        if (pret)
          FittedBox(
            fit: BoxFit.cover,
            child: SizedBox(
              width: controleur!.value.previewSize!.height,
              height: controleur!.value.previewSize!.width,
              child: CameraPreview(controleur!),
            ),
          )
        else
          Container(
            decoration: const BoxDecoration(gradient: degrade),
            child: const Center(
                child: Text('Ouverture de la camera...',
                    style: TextStyle(fontSize: 17))),
          ),
        Container(color: filtres[filtre]!.withOpacity(0.16)),
        SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(14),
                child: Row(
                  children: [
                    GestureDetector(
                        onTap: widget.onClose,
                        child: const Icon(Icons.close, size: 30)),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 7),
                      decoration: BoxDecoration(
                          color: Colors.black45,
                          borderRadius: BorderRadius.circular(20)),
                      child: const Row(
                        children: [
                          Icon(Icons.music_note, size: 16),
                          SizedBox(width: 6),
                          Text('Ajouter un son'),
                        ],
                      ),
                    ),
                    const Spacer(),
                    const SizedBox(width: 30),
                  ],
                ),
              ),
              if (enregistre)
                const Text('ENREGISTREMENT',
                    style: TextStyle(
                        color: Color(0xFFEB5757),
                        fontWeight: FontWeight.bold)),
              const Spacer(),
              SizedBox(
                height: 86,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  children: filtres.entries.map((e) {
                    final actif = filtre == e.key;
                    return GestureDetector(
                      onTap: () => setState(() => filtre = e.key),
                      child: Padding(
                        padding: const EdgeInsets.only(right: 14),
                        child: Column(
                          children: [
                            Container(
                              width: 54, height: 54,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: degrade,
                                border: Border.all(
                                    color: actif
                                        ? Colors.white
                                        : Colors.transparent,
                                    width: 3),
                              ),
                              child: Icon(
                                  e.key == 'Reine'
                                      ? Icons.workspace_premium
                                      : Icons.face_retouching_natural,
                                  color: Colors.white),
                            ),
                            const SizedBox(height: 5),
                            Text(e.key,
                                style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: actif
                                        ? FontWeight.bold
                                        : FontWeight.normal)),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _outil(Icons.photo_library_outlined, 'Importer', () {}),
                    GestureDetector(
                      onTap: _enregistrer,
                      child: Container(
                        width: 78, height: 78,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: degrade,
                          border:
                              Border.all(color: Colors.white, width: 4),
                        ),
                        child: Center(
                          child: Container(
                            width: enregistre ? 28 : 58,
                            height: enregistre ? 28 : 58,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(
                                  enregistre ? 6 : 40),
                            ),
                          ),
                        ),
                      ),
                    ),
                    _outil(Icons.auto_awesome, 'Effets', () {}),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 13),
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(14)),
                        child: const Center(
                          child: Text('Ta Story',
                              style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold)),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: GestureDetector(
                        onTap: _suivant,
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 13),
                          decoration: BoxDecoration(
                              gradient: degrade,
                              borderRadius: BorderRadius.circular(14)),
                          child: const Center(
                            child: Text('Suivant',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold)),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Positioned(
          right: 14, top: 110,
          child: Column(
            children: [
              _outil(Icons.cameraswitch_outlined, 'Retourner', _retourner),
              _outil(Icons.face_retouching_natural, 'Beaute',
                  () => setState(() => filtre = 'Glamour')),
              _outil(Icons.filter_vintage_outlined, 'Filtres',
                  () => setState(() => filtre = 'Chaud')),
              _outil(Icons.text_fields, 'Texte Aa', () {}),
              _outil(Icons.emoji_emotions_outlined, 'Stickers', () {}),
              _outil(Icons.timer_outlined, 'Minuteur', () {}),
            ],
          ),
        ),
      ],
    );
  }
}
