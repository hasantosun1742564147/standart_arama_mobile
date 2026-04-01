import 'dart:async';

import 'dart:convert';

import 'dart:io';

import 'dart:math' as math;

import 'package:file_picker/file_picker.dart';

import 'package:flutter/foundation.dart';

import 'package:flutter/material.dart';

import 'package:flutter/services.dart';

import 'package:http/http.dart' as http;

import 'package:shared_preferences/shared_preferences.dart';

import 'package:syncfusion_flutter_pdf/pdf.dart';

import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

import 'package:url_launcher/url_launcher.dart';

void main() => runApp(const StandartAramaApp());

// Renk Paleti

const kPrimary = Color(0xFF6366F1);

const kPrimaryDk = Color(0xFF4F46E5);

const kGreen = Color(0xFF16A34A);

const kAmber = Color(0xFFD97706);

const kRed = Color(0xFFDC2626);

const kSurface = Color(0xFFF8F9FF);

const kAi = Color(0xFF7C3AED);

// App

class StandartAramaApp extends StatelessWidget {
  const StandartAramaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MEVOS START',

      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        colorSchemeSeed: kPrimary,

        useMaterial3: true,

        scaffoldBackgroundColor: kSurface,

        appBarTheme: const AppBarTheme(
          backgroundColor: kPrimary,

          foregroundColor: Colors.white,

          elevation: 0,

          titleTextStyle: TextStyle(
            color: Colors.white,

            fontSize: 16,

            fontWeight: FontWeight.w600,
          ),
        ),

        navigationBarTheme: const NavigationBarThemeData(
          backgroundColor: Colors.white,

          indicatorColor: Color(0xFFEEF2FF),

          labelTextStyle: WidgetStatePropertyAll(
            TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
          ),
        ),

        cardTheme: CardThemeData(
          color: Colors.white,

          elevation: 1,

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),

      home: const GirisSayfasi(),
    );
  }
}

// Giris Sayfasi

class GirisSayfasi extends StatefulWidget {
  const GirisSayfasi({super.key});

  @override
  State<GirisSayfasi> createState() => _GirisSayfasiState();
}

class _GirisSayfasiState extends State<GirisSayfasi>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  late final Animation<double> _fadeAnim;

  late final Animation<Offset> _slideAnim;

  @override
  void initState() {
    super.initState();

    _ctrl = AnimationController(
      vsync: this,

      duration: const Duration(milliseconds: 900),
    );

    _fadeAnim = CurvedAnimation(parent: _ctrl, curve: Curves.easeOut);

    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.18),

      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic));

    _ctrl.forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Stack(
        children: [
          // Gradient arka plan
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,

                end: Alignment.bottomRight,

                colors: [
                  Color(0xFF1E1B4B), // koyu lacivert

                  Color(0xFF312E81), // derin mor

                  Color(0xFF4338CA), // indigo

                  Color(0xFF6366F1), // canlÄ± indigo
                ],

                stops: [0.0, 0.35, 0.7, 1.0],
              ),
            ),
          ),

          // Dekoratif daireler (arka planda)
          Positioned(
            top: -size.height * 0.12,

            right: -size.width * 0.15,

            child: _DekoratifDaire(
              boyut: size.width * 0.7,

              renk: Colors.white.withOpacity(0.04),
            ),
          ),

          Positioned(
            bottom: size.height * 0.12,

            left: -size.width * 0.2,

            child: _DekoratifDaire(
              boyut: size.width * 0.65,

              renk: Colors.white.withOpacity(0.05),
            ),
          ),

          Positioned(
            top: size.height * 0.38,

            right: -size.width * 0.08,

            child: _DekoratifDaire(
              boyut: size.width * 0.35,

              renk: const Color(0xFF818CF8).withOpacity(0.18),
            ),
          ),

          // Ä°Ã§erik
          SafeArea(
            child: FadeTransition(
              opacity: _fadeAnim,

              child: SlideTransition(
                position: _slideAnim,

                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 28,

                    vertical: 24,
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,

                    children: [
                      const SizedBox(height: 32),

                      // Logo + baÅŸlÄ±k bloÄŸu
                      _LogoBlok(),

                      const SizedBox(height: 36),

                      // AyÄ±rÄ±cÄ± Ã§izgi
                      Row(
                        children: [
                          Expanded(
                            child: Divider(
                              color: Colors.white.withOpacity(0.2),

                              thickness: 1,
                            ),
                          ),

                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12),

                            child: Text(
                              'ÖZELLİKLER',

                              style: TextStyle(
                                color: Colors.white.withOpacity(0.45),

                                fontSize: 11,

                                fontWeight: FontWeight.w700,

                                letterSpacing: 2,
                              ),
                            ),
                          ),

                          Expanded(
                            child: Divider(
                              color: Colors.white.withOpacity(0.2),

                              thickness: 1,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      // Ã–zellik kartlarÄ± (2 sÃ¼tun, sabit yÃ¼kseklik)
                      Column(
                        children: [
                          Row(
                            children: const [
                              Expanded(
                                child: _OzellikKarti(
                                  ikon: Icons.search_rounded,

                                  baslik: 'BM25 Arama',

                                  aciklama: 'Madde bazlı akıllı içerik tarama',

                                  ikonRenk: Color(0xFF38BDF8),
                                ),
                              ),

                              SizedBox(width: 10),

                              Expanded(
                                child: _OzellikKarti(
                                  ikon: Icons.psychology_rounded,

                                  baslik: 'Yapay Zeka',

                                  aciklama:
                                      'Groq LLaMA 3.3 ile standart analizi',

                                  ikonRenk: Color(0xFFA78BFA),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 10),

                          Row(
                            children: const [
                              Expanded(
                                child: _OzellikKarti(
                                  ikon: Icons.translate_rounded,

                                  baslik: 'Kontrol Yardımcısı',

                                  aciklama:
                                      'Kontrol hesaplarını kolaylaştıran modüller',

                                  ikonRenk: Color(0xFF34D399),
                                ),
                              ),

                              SizedBox(width: 10),

                              Expanded(
                                child: _OzellikKarti(
                                  ikon: Icons.picture_as_pdf_rounded,

                                  baslik: 'PDF Yönetimi',

                                  aciklama: 'Çoklu standart belgesi desteği',

                                  ikonRenk: Color(0xFFFB7185),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 10),
                        ],
                      ),

                      const SizedBox(height: 32),

                      // GiriÅŸ butonu
                      SizedBox(
                        width: double.infinity,

                        child: FilledButton.icon(
                          onPressed: () =>
                              Navigator.of(context).pushReplacement(
                                MaterialPageRoute(
                                  builder: (_) => const AnaSayfa(),
                                ),
                              ),

                          icon: const Icon(
                            Icons.rocket_launch_rounded,

                            size: 20,
                          ),

                          label: const Text(
                            'Uygulamaya Giriş Yap',

                            style: TextStyle(
                              fontSize: 16,

                              fontWeight: FontWeight.w700,

                              letterSpacing: 0.3,
                            ),
                          ),

                          style: FilledButton.styleFrom(
                            backgroundColor: Colors.white,

                            foregroundColor: kPrimaryDk,

                            padding: const EdgeInsets.symmetric(vertical: 18),

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),

                            elevation: 0,
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Alt bilgi notu
                      Text(
                        'Standart araması · Hesaplama Desteği · Yapay zeka asistanı',

                        style: TextStyle(
                          color: Colors.white.withOpacity(0.4),

                          fontSize: 11,

                          letterSpacing: 0.3,
                        ),

                        textAlign: TextAlign.center,
                      ),

                      const SizedBox(height: 12),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LogoBlok extends StatelessWidget {
  const _LogoBlok();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Logo kartÄ± â€” cam efekti, daha yuvarlak kÃ¶ÅŸeler
        Container(
          decoration: BoxDecoration(
            color: Colors.white,

            borderRadius: BorderRadius.circular(28),

            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.18),

                blurRadius: 24,

                offset: const Offset(0, 8),
              ),
            ],
          ),

          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),

          child: Image.asset(
            'assets/mevos_logo.jpg',

            height: 68,

            fit: BoxFit.contain,
          ),
        ),

        const SizedBox(height: 24),

        FittedBox(
          fit: BoxFit.scaleDown,
          child: Stack(
            children: [
              Text(
                'MEVOS START',
                style: TextStyle(
                  color: Colors.black.withOpacity(0.35),
                  fontSize: 30,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 4,
                ),
              ),
              const Text(
                'MEVOS START',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 4,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 8),

        // Rozet
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),

          decoration: BoxDecoration(
            color: const Color(0xFF818CF8).withOpacity(0.25),

            borderRadius: BorderRadius.circular(20),

            border: Border.all(
              color: const Color(0xFF818CF8).withOpacity(0.4),

              width: 1,
            ),
          ),

          child: const Text(
            '⚡  Standart Araması & İçerik Kontrolü',

            style: TextStyle(
              color: Colors.white,

              fontSize: 12,

              fontWeight: FontWeight.w600,

              letterSpacing: 0.3,
            ),
          ),
        ),
      ],
    );
  }
}

class _OzellikKarti extends StatelessWidget {
  const _OzellikKarti({
    required this.ikon,

    required this.baslik,

    required this.aciklama,

    required this.ikonRenk,
  });

  final IconData ikon;

  final String baslik;

  final String aciklama;

  final Color ikonRenk;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 52,

      child: Container(
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.08),

          borderRadius: BorderRadius.circular(12),

          border: Border.all(color: Colors.white.withOpacity(0.12), width: 1),
        ),

        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),

        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,

          children: [
            Icon(ikon, color: ikonRenk, size: 18),

            const SizedBox(width: 8),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                mainAxisAlignment: MainAxisAlignment.center,

                children: [
                  Text(
                    baslik,

                    style: const TextStyle(
                      color: Colors.white,

                      fontSize: 12,

                      fontWeight: FontWeight.w700,
                    ),
                  ),

                  Text(
                    aciklama,

                    style: TextStyle(
                      color: Colors.white.withOpacity(0.55),

                      fontSize: 10,

                      height: 1.3,
                    ),

                    maxLines: 1,

                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DekoratifDaire extends StatelessWidget {
  const _DekoratifDaire({required this.boyut, required this.renk});

  final double boyut;

  final Color renk;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: boyut,

      height: boyut,

      decoration: BoxDecoration(shape: BoxShape.circle, color: renk),
    );
  }
}

// Modeller

class Standart {
  final String numara;

  final String ad;

  final String kategori;

  final String aciklama;

  const Standart({
    required this.numara,

    required this.ad,

    required this.kategori,

    required this.aciklama,
  });

  factory Standart.fromJson(Map<String, dynamic> j) => Standart(
    numara: (j['numara'] ?? '').toString(),

    ad: (j['ad'] ?? '').toString(),

    kategori: (j['kategori'] ?? '').toString(),

    aciklama: (j['aciklama'] ?? '').toString(),
  );

  bool aramaUyumu(String q) {
    if (q.isEmpty) return true;

    final k = q.toLowerCase();

    return numara.toLowerCase().contains(k) ||
        ad.toLowerCase().contains(k) ||
        kategori.toLowerCase().contains(k) ||
        aciklama.toLowerCase().contains(k);
  }

  String get metni => '$numara \u2014 $ad';
}

class PdfParca {
  final String dosyaYolu;

  final String dosyaAdi;

  final int sayfaNo;

  final String metin;

  const PdfParca({
    required this.dosyaYolu,

    required this.dosyaAdi,

    required this.sayfaNo,

    required this.metin,
  });
}

class PdfBelge {
  final String yol;

  final String ad;

  List<PdfParca> parcalar = [];

  String durum = 'yükleniyor'; // 'yükleniyor' | 'hazır' | 'hata'

  int toplamSayfa = 0;

  PdfBelge({required this.yol, required this.ad});

  String get durumMetni {
    if (durum == 'hazır') return '\u2713 ${parcalar.length} bolum hazır';

    if (durum == 'hata') return 'Hata: PDF okunamıyor';

    return 'Hazırlanıyor...';
  }

  Color get durumRengi {
    if (durum == 'hazır') return kGreen;

    if (durum == 'hata') return kRed;

    return Colors.black45;
  }
}

class AramaResultu {
  final PdfParca parca;

  final double skor;

  final int uyumYuzdesi;

  const AramaResultu({
    required this.parca,

    required this.skor,

    required this.uyumYuzdesi,
  });
}

// Yardimci Fonksiyonlar

Future<String> groqChat({
  required String apiKey,

  required List<Map<String, String>> mesajlar,

  String model = 'llama-3.3-70b-versatile',

  int maxTokens = 1024,
}) async {
  final body = json.encode({
    'model': model,

    'messages': mesajlar
        .map((m) => {'role': m['role'], 'content': m['content']})
        .toList(),

    'max_tokens': maxTokens,
  });

  late http.Response res;
  try {
    res = await http
        .post(
          Uri.parse('https://api.groq.com/openai/v1/chat/completions'),
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $apiKey',
          },
          body: body,
        )
        .timeout(const Duration(seconds: 30));
  } on SocketException {
    throw Exception(
      'İnternet bağlantısı yok. Yapay zeka özelliği çevrimiçi bağlantı gerektirir.',
    );
  } on TimeoutException {
    throw Exception(
      'Sunucuya bağlanılamadı. Bağlantınızı kontrol edip tekrar deneyin.',
    );
  }

  if (res.statusCode == 200) {
    final d = json.decode(res.body) as Map<String, dynamic>;

    return ((d['choices'] as List).first['message']['content'] as String)
        .trim();
  } else if (res.statusCode == 401) {
    throw Exception('Geçersiz API anahtarı. Lütfen güncelleyiniz.');
  } else {
    throw Exception('Groq hatası: ${res.statusCode}');
  }
}

Future<String> metinCevir(String metin) async {
  final kisaMetin = metin.length > 500 ? metin.substring(0, 500) : metin;

  final enc = Uri.encodeComponent(kisaMetin);

  late http.Response res;
  try {
    res = await http
        .get(
          Uri.parse(
            'https://api.mymemory.translated.net/get?q=$enc&langpair=en|tr',
          ),
        )
        .timeout(const Duration(seconds: 15));
  } on SocketException {
    return metin; // İnternet yoksa orijinal metni döndür
  } on TimeoutException {
    return metin;
  }

  if (res.statusCode == 200) {
    final d = json.decode(res.body) as Map<String, dynamic>;

    return (d['responseData'] as Map<String, dynamic>)['translatedText']
            as String? ??
        metin;
  }

  return metin; // Çeviri başarısız olursa orijinal metni göster
}

List<String> _tokenize(String metin) {
  return metin
      .toLowerCase()
      .split(RegExp(r'[^\w]+'))
      .where((w) => w.length > 2)
      .toList();
}

double _hesaplaSkor(
  String metin,

  List<String> tokenlar, {

  String tamIfade = '',
}) {
  if (tokenlar.isEmpty) return 0;

  double skor = 0;

  // Tam ifade (phrase) eÅŸleÅŸmesi â€” bÃ¼yÃ¼k bonus

  if (tamIfade.isNotEmpty &&
      metin.toLowerCase().contains(tamIfade.toLowerCase())) {
    skor += 200;
  }

  final kelimeler = metin
      .toLowerCase()
      .split(RegExp(r'[^\w]+'))
      .where((w) => w.length > 1)
      .toList();

  if (kelimeler.isEmpty) return skor;

  for (final t in tokenlar) {
    final tf = kelimeler.where((w) => w == t || w.contains(t)).length;

    if (tf > 0) skor += tf / (kelimeler.length + 1) * 100;
  }

  return skor;
}

String? _maddeNoHesapla(String metin) {
  final m = RegExp(r'(?:^|\n)\s*(\d+(?:\.\d+)+)').firstMatch(metin);

  return m?.group(1);
}

List<String> _cumlelereAyir(String metin) {
  return metin
      .split(RegExp(r'(?<=[.!?])\s+'))
      .where((c) => c.trim().length > 15)
      .take(10)
      .toList();
}

List<PdfParca> _sayfayiParcala(
  String sayfaMetni,

  int sayfaNo,

  String yol,

  String ad,
) {
  final temiz = sayfaMetni.trim();

  if (temiz.isEmpty) return [];

  final paragraflar = temiz
      .split(RegExp(r'\n{2,}'))
      .map((s) => s.replaceAll(RegExp(r'\s+'), ' ').trim())
      .where((s) => s.length > 30)
      .toList();

  if (paragraflar.isEmpty) {
    return temiz.length > 30
        ? [
            PdfParca(
              dosyaYolu: yol,

              dosyaAdi: ad,

              sayfaNo: sayfaNo,

              metin: temiz,
            ),
          ]
        : [];
  }

  final parcalar = <PdfParca>[];

  final buf = StringBuffer();

  for (final para in paragraflar) {
    if (buf.isNotEmpty) buf.write(' ');

    buf.write(para);

    if (buf.length >= 300 || para == paragraflar.last) {
      final m = buf.toString().trim();

      if (m.length > 30) {
        parcalar.add(
          PdfParca(dosyaYolu: yol, dosyaAdi: ad, sayfaNo: sayfaNo, metin: m),
        );
      }

      buf.clear();
    }
  }

  return parcalar;
}

String _dosyaAdi(String yol) => yol.replaceAll('\\', '/').split('/').last;

// Arka plan isolate'Ä±nda Ã§alÄ±ÅŸan PDF iÅŸleme fonksiyonu

Map<String, dynamic> _pdfIsleIzole(Map<String, dynamic> args) {
  final bytes = args['bytes'] as Uint8List;

  final yol = args['yol'] as String;

  final ad = args['ad'] as String;

  final pdfDoc = PdfDocument(inputBytes: bytes);

  final toplamSayfa = pdfDoc.pages.count;

  final extractor = PdfTextExtractor(pdfDoc);

  final sonuclar = <Map<String, dynamic>>[];

  for (int i = 0; i < toplamSayfa; i++) {
    final satirlar = extractor.extractTextLines(
      startPageIndex: i,

      endPageIndex: i,
    );

    final sayfaMetni = satirlar
        .map((satir) => satir.wordCollection.map((w) => w.text).join(' '))
        .join('\n');

    final parcalar = _sayfayiParcala(sayfaMetni, i + 1, yol, ad);

    for (final p in parcalar) {
      sonuclar.add({'sayfaNo': p.sayfaNo, 'metin': p.metin});
    }
  }

  pdfDoc.dispose();

  return {'toplamSayfa': toplamSayfa, 'parcalar': sonuclar};
}

// API Key diyalogu (paylasilan)

Future<String?> _groqApiAl(BuildContext context) async {
  final prefs = await SharedPreferences.getInstance();

  final mevcut = prefs.getString('groq_api_key') ?? '';

  if (mevcut.isNotEmpty) return mevcut;

  if (!context.mounted) return null;

  return _groqApiDiyaloguGoster(context, prefs, '');
}

Future<String?> _groqApiDiyaloguGoster(
  BuildContext context,

  SharedPreferences prefs,

  String mevcutDeger,
) async {
  if (!context.mounted) return null;

  final ctrl = TextEditingController(text: mevcutDeger);

  final result = await showDialog<String>(
    context: context,

    builder: (ctx) => AlertDialog(
      title: const Text('Groq API Anahtari'),

      content: Column(
        mainAxisSize: MainAxisSize.min,

        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          const Text(
            'Yapay zeka icin Groq API anahtari gereklidir.',

            style: TextStyle(fontSize: 13, color: Colors.black54),
          ),

          const SizedBox(height: 8),

          OutlinedButton.icon(
            icon: const Icon(Icons.open_in_browser_rounded, size: 16),

            label: const Text(
              'console.groq.com/keys',

              style: TextStyle(fontSize: 13),
            ),

            style: OutlinedButton.styleFrom(
              foregroundColor: kPrimary,

              side: const BorderSide(color: kPrimary),

              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),

              minimumSize: Size.zero,

              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),

            onPressed: () async {
              final uri = Uri.parse('https://console.groq.com/keys');

              if (await canLaunchUrl(uri)) {
                await launchUrl(uri, mode: LaunchMode.externalApplication);
              }
            },
          ),

          const SizedBox(height: 12),

          TextField(
            controller: ctrl,

            obscureText: true,

            decoration: const InputDecoration(
              labelText: 'Groq API Anahtari',

              border: OutlineInputBorder(),

              prefixIcon: Icon(Icons.key_rounded),
            ),
          ),
        ],
      ),

      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx),

          child: const Text('Iptal'),
        ),

        FilledButton(
          onPressed: () => Navigator.pop(ctx, ctrl.text.trim()),

          child: const Text('Kaydet'),
        ),
      ],
    ),
  );

  if (result != null && result.isNotEmpty) {
    await prefs.setString('groq_api_key', result);

    return result;
  }

  return null;
}

// Ana Sayfa

class AnaSayfa extends StatefulWidget {
  const AnaSayfa({super.key});

  @override
  State<AnaSayfa> createState() => _AnaSayfaState();
}

class _AnaSayfaState extends State<AnaSayfa> {
  final List<PdfBelge> _belgeler = [];

  final _belgelerStream = StreamController<void>.broadcast();

  List<Standart> _tumStandartlar = [];

  bool _standartYukleniyor = true;

  Set<String> _favoriler = {};

  int _seciliTab = 0;

  final _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();

    _standartlariYukle();

    // UI gÃ¶rÃ¼ndÃ¼kten sonra PDF iÅŸlemeyi baÅŸlat â€” aÃ§Ä±lÄ±ÅŸ donmasÄ± olmaz

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _kayitliPdfleriYukle();
    });
  }

  @override
  void dispose() {
    _belgelerStream.close();

    super.dispose();
  }

  Future<void> _standartlariYukle() async {
    final prefs = await SharedPreferences.getInstance();

    _favoriler = prefs.getStringList('favoriler')?.toSet() ?? {};

    final jsonStr = await rootBundle.loadString('assets/standartlar_db.json');

    final liste = json.decode(jsonStr) as List<dynamic>;

    setState(() {
      _tumStandartlar = liste.map((e) => Standart.fromJson(e)).toList();

      _standartYukleniyor = false;
    });
  }

  Future<void> _kayitliPdfleriYukle() async {
    final prefs = await SharedPreferences.getInstance();

    final yollar = prefs.getStringList('pdf_yollari') ?? [];

    for (final yol in yollar) {
      if (File(yol).existsSync()) _pdfEkle(yol);
    }
  }

  Future<void> _pdfYollariniKaydet() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setStringList(
      'pdf_yollari',

      _belgeler.map((b) => b.yol).toList(),
    );
  }

  Future<void> _pdfSec() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,

      allowedExtensions: ['pdf'],

      allowMultiple: true,
    );

    if (result == null) return;

    for (final f in result.files) {
      if (f.path != null) _pdfEkle(f.path!);
    }
  }

  void _pdfEkle(String yol) {
    if (_belgeler.any((b) => b.yol == yol)) return;

    final belge = PdfBelge(yol: yol, ad: _dosyaAdi(yol));

    setState(() => _belgeler.add(belge));

    _belgelerStream.add(null);

    _pdfYollariniKaydet();

    _pdfIsle(belge);
  }

  Future<void> _pdfIsle(PdfBelge belge) async {
    try {
      // Ã–nce Ã¶nbelleÄŸi kontrol et

      final prefs = await SharedPreferences.getInstance();

      final cacheKey = 'pdf_cache_${belge.yol.hashCode}';

      final cached = prefs.getString(cacheKey);

      if (cached != null) {
        try {
          final data = json.decode(cached) as Map<String, dynamic>;

          final fileSize = await File(belge.yol).length();

          if (data['fileSize'] == fileSize) {
            final parcaListesi = (data['parcalar'] as List)
                .cast<Map<String, dynamic>>();

            final tumParcalar = parcaListesi
                .map(
                  (m) => PdfParca(
                    dosyaYolu: belge.yol,

                    dosyaAdi: belge.ad,

                    sayfaNo: m['sayfaNo'] as int,

                    metin: m['metin'] as String,
                  ),
                )
                .toList();

            if (mounted) {
              setState(() {
                belge.parcalar = tumParcalar;

                belge.toplamSayfa = data['toplamSayfa'] as int;

                belge.durum = 'hazır';
              });

              _belgelerStream.add(null);
            }

            return; // Ã–nbellekten yÃ¼klendi
          }
        } catch (_) {
          // Bozuk Ã¶nbellek â€” yeniden iÅŸle
        }
      }

      // Ã–nbellekte yok â€” PDF'i iÅŸle

      final bytes = await File(belge.yol).readAsBytes();

      final sonuc = await compute(_pdfIsleIzole, {
        'bytes': bytes,

        'yol': belge.yol,

        'ad': belge.ad,
      });

      final toplamSayfa = sonuc['toplamSayfa'] as int;

      final parcaListesi = (sonuc['parcalar'] as List)
          .cast<Map<String, dynamic>>();

      final tumParcalar = parcaListesi
          .map(
            (m) => PdfParca(
              dosyaYolu: belge.yol,

              dosyaAdi: belge.ad,

              sayfaNo: m['sayfaNo'] as int,

              metin: m['metin'] as String,
            ),
          )
          .toList();

      // Sonucu Ã¶nbelleÄŸe kaydet

      try {
        final fileSize = await File(belge.yol).length();

        final cacheData = {
          'fileSize': fileSize,

          'toplamSayfa': toplamSayfa,

          'parcalar': tumParcalar
              .map((p) => {'sayfaNo': p.sayfaNo, 'metin': p.metin})
              .toList(),
        };

        await prefs.setString(cacheKey, json.encode(cacheData));
      } catch (_) {
        // Ã–nbellek kaydÄ± baÅŸarÄ±sÄ±z â€” kritik deÄŸil
      }

      if (mounted) {
        setState(() {
          belge.parcalar = tumParcalar;

          belge.toplamSayfa = toplamSayfa;

          belge.durum = 'hazır';
        });

        _belgelerStream.add(null);
      }
    } catch (_) {
      if (mounted) {
        setState(() => belge.durum = 'hata');

        _belgelerStream.add(null);
      }
    }
  }

  void _pdfSil(PdfBelge belge) {
    setState(() => _belgeler.remove(belge));

    _belgelerStream.add(null);

    _pdfYollariniKaydet();

    // Ã–nbelleÄŸi de temizle

    SharedPreferences.getInstance().then(
      (prefs) => prefs.remove('pdf_cache_${belge.yol.hashCode}'),
    );
  }

  Future<void> _favoriyiToggle(String numara) async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      if (_favoriler.contains(numara)) {
        _favoriler.remove(numara);
      } else {
        _favoriler.add(numara);
      }
    });

    await prefs.setStringList('favoriler', _favoriler.toList());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,

      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,

          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(5),

              child: Image.asset(
                'assets/logo.png',

                height: 28,

                width: 28,

                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(width: 10),

            Container(
              width: 2,

              height: 18,

              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.5),

                borderRadius: BorderRadius.circular(2),
              ),
            ),

            const SizedBox(width: 10),

            const Text(
              'MEVOS START',

              style: TextStyle(
                fontSize: 17,

                fontWeight: FontWeight.w900,

                color: Colors.white,

                letterSpacing: 3.5,
              ),
            ),
          ],
        ),

        actions: [
          IconButton(
            icon: const Icon(Icons.logout_rounded),

            tooltip: 'Çıkış Yap',

            onPressed: () => _cikisYap(context),
          ),
        ],
      ),

      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),

        children: [
          _AnaSayfaMenuKarti(
            icon: Icons.search_rounded,

            renk: kPrimary,

            baslik: 'Standart Detay Araması',

            aciklama:
                'İş koluna ve maddeye göre standartları bulun, PDF içeriklerinde arama yapın.',

            onTap: () => Navigator.push(
              context,

              MaterialPageRoute(
                builder: (_) => _SayfaKabugu(
                  baslik: 'Standart Detay Araması',

                  actions: [
                    IconButton(
                      icon: const Icon(Icons.picture_as_pdf_rounded),

                      tooltip: 'PDF Ekle',

                      onPressed: _pdfSec,
                    ),
                  ],

                  drawer: _PdfCekmecesi(
                    belgeler: _belgeler,

                    onEkle: _pdfSec,

                    onSil: _pdfSil,

                    refreshStream: _belgelerStream.stream,
                  ),

                  child: _MaddeAraSekmesi(
                    belgeler: _belgeler,

                    refreshStream: _belgelerStream.stream,
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 12),

          _AnaSayfaMenuKarti(
            icon: Icons.library_books_rounded,

            renk: const Color(0xFF0891B2),

            baslik: 'Standart Rehberi',

            aciklama:
                'Kategorilere göre standartlara göz atın, favorilerinizi kaydedin.',

            onTap: () => Navigator.push(
              context,

              MaterialPageRoute(
                builder: (_) => _SayfaKabugu(
                  baslik: 'Standart Rehberi',

                  actions: [
                    IconButton(
                      icon: const Icon(Icons.star_rounded),

                      tooltip: 'Favoriler',

                      onPressed: _favoriSayfasiAc,
                    ),
                  ],

                  child: _StandartRehberiSekmesi(
                    tumStandartlar: _tumStandartlar,

                    yukleniyor: _standartYukleniyor,

                    favoriler: _favoriler,

                    onFavori: _favoriyiToggle,
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 12),

          _AnaSayfaMenuKarti(
            icon: Icons.propane_tank_rounded,

            renk: const Color(0xFF7C3AED),

            baslik: 'Basınçlı Kap Kontrolü',

            aciklama:
                'TS EN 13445 — İşletme basıncına göre minimum et kalınlığı hesabı.',

            onTap: () => Navigator.push(
              context,

              MaterialPageRoute(
                builder: (_) => const _SayfaKabugu(
                  baslik: 'Basınçlı Kap Kontrolü',

                  child: _BasincliKapHesapKarti(),
                ),
              ),
            ),
          ),

          const SizedBox(height: 12),

          _AnaSayfaMenuKarti(
            icon: Icons.link_rounded,

            renk: kGreen,

            baslik: 'Zincir Dayanım Kontrolü',

            aciklama:
                'TS EN 818-2 — Grade seçimine göre WLL ve aşınma/ıskarta kriteri.',

            onTap: () => Navigator.push(
              context,

              MaterialPageRoute(
                builder: (_) => const _SayfaKabugu(
                  baslik: 'Zincir Dayanım Kontrolü',

                  child: _ZincirHesapKarti(),
                ),
              ),
            ),
          ),

          const SizedBox(height: 12),

          _AnaSayfaMenuKarti(
            icon: Icons.cable_rounded,

            renk: const Color(0xFF0284C7),

            baslik: 'Halat Dayanım Kontrolü',

            aciklama:
                'TS EN 12385-4 — Konstrüksiyon ve öz tipine göre WLL ve ıskarta kriterleri.',

            onTap: () => Navigator.push(
              context,

              MaterialPageRoute(
                builder: (_) => const _SayfaKabugu(
                  baslik: 'Halat Dayanım Hesabı',

                  child: _HalatHesapKarti(),
                ),
              ),
            ),
          ),

          const SizedBox(height: 12),

          _AnaSayfaMenuKarti(
            icon: Icons.electrical_services_rounded,

            renk: const Color(0xFFD97706),

            baslik: 'Elektrik Panosu Kontrol',

            aciklama:
                'TS EN 60439 / IEC 61439 — Kaçak akım, sigorta, kesici ve kablo kesit kontrolü.',

            onTap: () => Navigator.push(
              context,

              MaterialPageRoute(
                builder: (_) => const _SayfaKabugu(
                  baslik: 'Elektrik Panosu Kontrol',

                  child: _ElektrikPanoKontrolKarti(),
                ),
              ),
            ),
          ),

          const SizedBox(height: 12),

          _AnaSayfaMenuKarti(
            icon: Icons.precision_manufacturing_rounded,

            renk: const Color(0xFF0F766E),

            baslik: 'Kren / Vinç Kontrolü',

            aciklama:
                'ISO 4308 / FEM 1.001 — Tambur sarım kapasitesi, filo açısı ve kirişe sehim hesabı.',

            onTap: () => Navigator.push(
              context,

              MaterialPageRoute(
                builder: (_) => const _SayfaKabugu(
                  baslik: 'Kren / Vinç Hesabı',

                  child: _KrenVincHesapKarti(),
                ),
              ),
            ),
          ),

          const SizedBox(height: 12),

          _AnaSayfaMenuKarti(
            icon: Icons.warehouse_rounded,

            renk: const Color(0xFF0369A1),

            baslik: 'Endüstriyel Raf Kontrolü',

            aciklama:
                'TS EN 15620 — Kolon düşeylik sapması, yerel eğrilik ve kiriş seviye farkı tolerans kontrolü.',

            onTap: () => Navigator.push(
              context,

              MaterialPageRoute(
                builder: (_) => const _SayfaKabugu(
                  baslik: 'Endüstriyel Raf Kontrolü',

                  child: _RafKontrolKarti(),
                ),
              ),
            ),
          ),

          const SizedBox(height: 12),

          _AnaSayfaMenuKarti(
            icon: Icons.forklift,

            renk: const Color(0xFFEA580C),

            baslik: 'Forklift Denge Kontrolü',

            aciklama:
                'ISO 22915-2 / FEM 4.004 — Yük merkezi sapmasına göre kapasite düşümü, devrilme momenti ve arka aks kalkma kontrolu (1–100 t).',

            onTap: () => Navigator.push(
              context,

              MaterialPageRoute(
                builder: (_) => const _SayfaKabugu(
                  baslik: 'Forklift Denge Kontrolü',

                  child: _ForkliftDengeKarti(),
                ),
              ),
            ),
          ),

          const SizedBox(height: 12),

          _AnaSayfaMenuKarti(
            icon: Icons.hardware_rounded,

            renk: const Color(0xFF0891B2),

            baslik: 'Çatal Kol Kontrolü',

            aciklama:
                'ISO 2330:2002 — Yük merkezine göre kapasite düşümü, topuk eğilme gerilmesi ve aşınma limit kontrolü.',

            onTap: () => Navigator.push(
              context,

              MaterialPageRoute(
                builder: (_) => const _SayfaKabugu(
                  baslik: 'Çatal Kol Hesabı',

                  child: _CatalKolHesapKarti(),
                ),
              ),
            ),
          ),

          const SizedBox(height: 12),

          _AnaSayfaMenuKarti(
            icon: Icons.air_rounded,

            renk: const Color(0xFF0284C7),

            baslik: 'Havalandırma Kontrolü',

            aciklama:
                'EN 13779 / ACGIH — Ölçülen hava hızlarından debi hesabı ve aspirtör yeterliliği değerlendirmesi.',

            onTap: () => Navigator.push(
              context,

              MaterialPageRoute(
                builder: (_) => const _SayfaKabugu(
                  baslik: 'Havalandırma Kontrolü',

                  child: _HavalandirmaHesapKarti(),
                ),
              ),
            ),
          ),

          const SizedBox(height: 12),

          _AnaSayfaMenuKarti(
            icon: Icons.local_fire_department_rounded,

            renk: const Color(0xFFDC2626),

            baslik: 'Davlumbaz Söndürme Kontrolü',

            aciklama:
                'NFPA 17A / NFPA 96 — Ocak tiplerine göre minimum nozul sayısı ve söndürme maddesi miktarı yeterliliği.',

            onTap: () => Navigator.push(
              context,

              MaterialPageRoute(
                builder: (_) => const _SayfaKabugu(
                  baslik: 'Davlumbaz Söndürme Kontrolü',

                  child: _DavlumbazSondurmeKarti(),
                ),
              ),
            ),
          ),

          const SizedBox(height: 12),

          _AnaSayfaMenuKarti(
            icon: Icons.air_rounded,

            renk: const Color(0xFF0EA5E9),

            baslik: 'Gazlı Söndürme Kontrolü',

            aciklama:
                'NFPA 2001 / ISO 14520 — FM-200, Novec 1230, IG-541, IG-55, CO₂ için hacme göre gerekli ajan miktarı ve yeterlilik kontrolü.',

            onTap: () => Navigator.push(
              context,

              MaterialPageRoute(
                builder: (_) => const _SayfaKabugu(
                  baslik: 'Gazlı Söndürmetr Kontrolü',

                  child: _GazliSondurmeKarti(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _cikisYap(BuildContext context) {
    showDialog(
      context: context,

      builder: (ctx) => AlertDialog(
        title: const Text('Çıkış Yap'),

        content: const Text('Uygulamadan çıkış yapmak istiyor musunuz?'),

        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),

            child: const Text('İptal'),
          ),

          FilledButton(
            onPressed: () {
              Navigator.pop(ctx);

              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) => const GirisSayfasi()),

                (route) => false,
              );
            },

            style: FilledButton.styleFrom(backgroundColor: kRed),

            child: const Text('Çıkış'),
          ),
        ],
      ),
    );
  }

  void _favoriSayfasiAc() {
    final favoriStandartlar = _tumStandartlar
        .where((s) => _favoriler.contains(s.numara))
        .toList();

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => FavoriSayfasi(
          standartlar: favoriStandartlar,

          favoriler: _favoriler,

          onFavori: _favoriyiToggle,
        ),
      ),
    );
  }
}

// PDF Cekmecesi (Drawer)

class _PdfCekmecesi extends StatefulWidget {
  const _PdfCekmecesi({
    required this.belgeler,

    required this.onEkle,

    required this.onSil,

    this.refreshStream,
  });

  final List<PdfBelge> belgeler;

  final VoidCallback onEkle;

  final void Function(PdfBelge) onSil;

  final Stream<void>? refreshStream;

  @override
  State<_PdfCekmecesi> createState() => _PdfCekmecesiState();
}

class _PdfCekmecesiState extends State<_PdfCekmecesi> {
  StreamSubscription<void>? _sub;

  @override
  void initState() {
    super.initState();

    _sub = widget.refreshStream?.listen((_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _sub?.cancel();

    super.dispose();
  }

  List<PdfBelge> get belgeler => widget.belgeler;

  VoidCallback get onEkle => widget.onEkle;

  void Function(PdfBelge) get onSil => widget.onSil;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Container(
              width: double.infinity,

              padding: const EdgeInsets.fromLTRB(16, 20, 16, 16),

              color: kPrimary,

              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Icon(
                    Icons.picture_as_pdf_rounded,

                    color: Colors.white,

                    size: 22,
                  ),

                  SizedBox(height: 6),

                  Text(
                    "Standart PDF'ler",

                    style: TextStyle(
                      color: Colors.white,

                      fontSize: 16,

                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: belgeler.isEmpty
                  ? const Center(
                      child: Padding(
                        padding: EdgeInsets.all(24),

                        child: Text(
                          'Henüz PDF eklenmedi.\n Aşağıdaki butonu kullanın.',

                          style: TextStyle(color: Colors.black45, fontSize: 13),

                          textAlign: TextAlign.center,
                        ),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.all(8),

                      itemCount: belgeler.length,

                      itemBuilder: (ctx, i) {
                        final b = belgeler[i];

                        return Card(
                          margin: const EdgeInsets.symmetric(vertical: 4),

                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(12, 10, 6, 10),

                            child: Row(
                              children: [
                                const Icon(
                                  Icons.picture_as_pdf_rounded,

                                  color: kRed,

                                  size: 18,
                                ),

                                const SizedBox(width: 8),

                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,

                                    children: [
                                      Text(
                                        b.ad,

                                        style: const TextStyle(
                                          fontSize: 12,

                                          fontWeight: FontWeight.w600,
                                        ),

                                        maxLines: 1,

                                        overflow: TextOverflow.ellipsis,
                                      ),

                                      Text(
                                        b.durumMetni,

                                        style: TextStyle(
                                          fontSize: 10,

                                          color: b.durumRengi,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                if (b.durum == 'yükleniyor')
                                  const SizedBox(
                                    width: 16,

                                    height: 16,

                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,

                                      color: kPrimary,
                                    ),
                                  )
                                else
                                  IconButton(
                                    icon: const Icon(
                                      Icons.close_rounded,

                                      size: 16,

                                      color: kRed,
                                    ),

                                    onPressed: () => onSil(b),

                                    tooltip: 'Kaldır',
                                  ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),

            Padding(
              padding: const EdgeInsets.all(12),

              child: SizedBox(
                width: double.infinity,

                child: FilledButton.icon(
                  onPressed: onEkle,

                  icon: const Icon(Icons.add_rounded),

                  label: const Text('PDF Ekle'),

                  style: FilledButton.styleFrom(backgroundColor: kPrimary),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Madde Ara Sekmesi

class _MaddeAraSekmesi extends StatefulWidget {
  const _MaddeAraSekmesi({required this.belgeler, this.refreshStream});

  final List<PdfBelge> belgeler;

  final Stream<void>? refreshStream;

  @override
  State<_MaddeAraSekmesi> createState() => _MaddeAraSekmesiState();
}

class _MaddeAraSekmesiState extends State<_MaddeAraSekmesi> {
  final _sorguCtrl = TextEditingController();

  List<AramaResultu> _sonuclar = [];

  bool _aranmis = false;

  String _sonSorgu = '';

  StreamSubscription<void>? _refreshSub;

  Set<String> _secilenYollar = {};

  bool _tumSecili = true; // baÅŸlangÄ±Ã§ta tÃ¼mÃ¼ seÃ§ili

  bool _pdfSecimAcik = false;

  bool _ceviriyor = false;

  String _cevirilenSorgu = ''; // boş = çeviri yapılmadı

  bool _ceviriCevrimDisi = false; // true = yerel sözlükle çevrildi

  @override
  void initState() {
    super.initState();

    _refreshSub = widget.refreshStream?.listen((_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _refreshSub?.cancel();

    _sorguCtrl.dispose();

    super.dispose();
  }

  bool _isSecili(PdfBelge b) => _tumSecili || _secilenYollar.contains(b.yol);

  List<PdfBelge> get _aramaKapsamiBelgeler =>
      widget.belgeler.where((b) => b.durum == 'hazır' && _isSecili(b)).toList();

  bool _turkceIceriyorMu(String s) => RegExp(r'[şŞıİğĞüÜöÖçÇ]').hasMatch(s);

  // ── Yerel Türkçe → İngilizce teknik sözlük (çevrimdışı)
  static const Map<String, String> _trEnSozluk = {
    // Genel mühendislik
    'basınç': 'pressure', 'basinc': 'pressure',
    'sıcaklık': 'temperature', 'sicaklik': 'temperature',
    'nem': 'humidity', 'yük': 'load', 'yuk': 'load',
    'kapasite': 'capacity', 'verimlilik': 'efficiency', 'verim': 'efficiency',
    'güvenlik': 'safety', 'guvenlik': 'safety',
    'dayanıklılık': 'durability', 'dayanma': 'resistance',
    'mukavemet': 'strength', 'gerilme': 'stress', 'şekil': 'shape',
    'boyut': 'dimension', 'ölçü': 'dimension', 'olcu': 'dimension',
    'tolerans': 'tolerance', 'standart': 'standard',
    'malzeme': 'material', 'çelik': 'steel', 'celik': 'steel',
    'alüminyum': 'aluminium', 'aluminyum': 'aluminium',
    'kauçuk': 'rubber', 'kaucuk': 'rubber',
    'plastik': 'plastic', 'beton': 'concrete',
    'ahşap': 'wood', 'ahsap': 'wood',
    'dişli': 'gear', 'disli': 'gear',
    'mil': 'shaft', 'yatak': 'bearing',
    'flanş': 'flange', 'flans': 'flange',
    'boru': 'pipe', 'tüp': 'tube', 'tup': 'tube',
    'vana': 'valve', 'pompa': 'pump',
    'motor': 'motor', 'kompresör': 'compressor', 'kompresor': 'compressor',
    'elektrik': 'electrical', 'gerilim': 'voltage',
    'akım': 'current', 'akim': 'current',
    'güç': 'power', 'guc': 'power',
    'enerji': 'energy', 'frekans': 'frequency',
    'direnç': 'resistance', 'direnc': 'resistance',
    'yalıtım': 'insulation', 'yalitim': 'insulation',
    'topraklama': 'earthing', 'koruma': 'protection',
    'devre': 'circuit', 'kablo': 'cable',
    'test': 'test', 'muayene': 'inspection',
    'kontrol': 'control', 'ölçüm': 'measurement', 'olcum': 'measurement',
    'kalibrasyon': 'calibration', 'sertifika': 'certificate',
    'belgelendirme': 'certification', 'onay': 'approval',
    'yanma': 'combustion', 'yanıcı': 'flammable', 'yanici': 'flammable',
    'patlama': 'explosion', 'parlama': 'flash',
    'yangın': 'fire', 'yangin': 'fire',
    'titreşim': 'vibration', 'titresim': 'vibration',
    'gürültü': 'noise', 'gurultu': 'noise',
    'ses': 'sound', 'ısı': 'heat', 'isi': 'heat',
    'soğutma': 'cooling', 'sogutma': 'cooling',
    'ısıtma': 'heating', 'isitma': 'heating',
    'iletkenlik': 'conductivity', 'yayma': 'emission',
    'kirlilik': 'pollution', 'emisyon': 'emission',
    'filtre': 'filter', 'filtrasyon': 'filtration',
    'sızdırmazlık': 'sealing', 'sizdirmazlik': 'sealing',
    'conta': 'gasket', 'o-ring': 'o-ring',
    'kaynak': 'welding', 'lehim': 'soldering',
    'kesme': 'cutting', 'delme': 'drilling',
    'montaj': 'assembly', 'demontaj': 'disassembly',
    'bakım': 'maintenance', 'bakim': 'maintenance',
    'onarım': 'repair', 'onarim': 'repair',
    'yenileme': 'overhaul', 'muayene aralığı': 'inspection interval',
    'korozyon': 'corrosion', 'paslanma': 'corrosion',
    'aşınma': 'wear', 'asinma': 'wear',
    'yorulma': 'fatigue', 'çatlak': 'crack', 'catlak': 'crack',
    'deformasyon': 'deformation', 'bükülme': 'bending', 'bukulme': 'bending',
    'burkulma': 'buckling', 'çekme': 'tension', 'cekme': 'tension',
    'baskı': 'compression', 'baski': 'compression',
    'kesme kuvveti': 'shear force', 'moment': 'moment',
    'kesit': 'cross-section', 'alan': 'area',
    'hacim': 'volume',
    'kütlesi': 'mass',
    'ağırlık': 'weight',
    'agirlik': 'weight',
    'yoğunluk': 'density', 'yogunluk': 'density',
    // Kaldırma / vinç / halat
    'kren': 'crane', 'vinç': 'crane hoist', 'vinc': 'crane hoist',
    'halat': 'rope wire', 'tambur': 'drum',
    'makara': 'pulley sheave', 'kanca': 'hook',
    'kaldırma': 'lifting', 'kaldirma': 'lifting',
    'sapan': 'sling', 'zincir': 'chain',
    'köprülü vinç': 'overhead crane', 'köprü vinç': 'overhead crane',
    'mobil vinç': 'mobile crane', 'portatif vinç': 'portable hoist',
    'yük kaldırma': 'load lifting', 'filo açısı': 'fleet angle',
    'tambur çapı': 'drum diameter', 'sarım': 'winding layer',
    'WLL': 'working load limit', 'SWL': 'safe working load',
    'd/d oranı': 'd/d ratio', 'halat çapı': 'rope diameter',
    'konstrüksiyon': 'construction', 'konstruksiyon': 'construction',
    // Basınçlı kaplar / kazanlar
    'basınçlı kap': 'pressure vessel', 'basinçli kap': 'pressure vessel',
    'kazan': 'boiler', 'reaktör': 'reactor',
    'et kalınlığı': 'wall thickness', 'et kalinligi': 'wall thickness',
    'silindirik': 'cylindrical', 'küresel': 'spherical', 'kuresel': 'spherical',
    'çanak': 'dished head', 'canak': 'dished head',
    'iç basınç': 'internal pressure', 'ic basinc': 'internal pressure',
    'dış basınç': 'external pressure', 'dis basinc': 'external pressure',
    'test basıncı': 'test pressure', 'çalışma basıncı': 'operating pressure',
    'tasarım basıncı': 'design pressure', 'emniyet ventili': 'safety valve',
    'kaynak faktörü': 'weld joint efficiency',
    'korozyon payı': 'corrosion allowance',
    // Havalandırma / iklimlendirme
    'havalandırma': 'ventilation', 'havalandirma': 'ventilation',
    'iklimlendirme': 'air conditioning',
    'kanal': 'duct', 'egzoz': 'exhaust',
    'üfleme': 'supply air', 'ufleme': 'supply air',
    'taze hava': 'fresh air outdoor air', 'egzoz havası': 'exhaust air',
    'hava debisi': 'air flow rate', 'hava değişimi': 'air change',
    'kanal hızı': 'duct velocity', 'hava filtresi': 'air filter',
    'fan': 'fan', 'klima': 'air conditioning',
    'soğutucu': 'refrigerant', 'sogutucusu': 'refrigerant',
    'chiller': 'chiller', 'FCU': 'fan coil unit',
    'AHU': 'air handling unit', 'VAV': 'variable air volume',
    'ısı geri kazanımı': 'heat recovery', 'isi geri kazanimi': 'heat recovery',
    'termal konfor': 'thermal comfort',
    // Yapı / inşaat
    'yapı': 'structure building', 'yapi': 'structure building',
    'inşaat': 'construction', 'insaat': 'construction',
    'kiriş': 'beam', 'kiris': 'beam',
    'kolon': 'column', 'döşeme': 'floor slab', 'doseme': 'floor slab',
    'çatı': 'roof', 'cati': 'roof',
    'duvar': 'wall', 'temel': 'foundation',
    'zemin': 'ground soil', 'deprem': 'earthquake seismic',
    'sismik': 'seismic', 'rüzgar': 'wind', 'ruzgar': 'wind',
    'kar yükü': 'snow load', 'cephe': 'facade',
    'beton sınıfı': 'concrete class',
    'donatı': 'reinforcement',
    'donati': 'reinforcement',
    // Güvenlik / riskler
    'risk': 'risk', 'tehlike': 'hazard',
    'kişisel koruyucu': 'personal protective equipment',
    'KKD': 'PPE', 'PPE': 'personal protective equipment',
    'helmet': 'helmet', 'baret': 'hard hat helmet',
    'emniyet kemeri': 'safety harness', 'eldiven': 'gloves',
    'gözlük': 'safety glasses goggles', 'iş güvenliği': 'occupational safety',
    // Kalite / proses
    'kalite': 'quality', 'kalite kontrol': 'quality control',
    'ISO 9001': 'ISO 9001', 'proses': 'process',
    'prosedür': 'procedure', 'prosedur': 'procedure',
    'talimat': 'instruction', 'spesifikasyon': 'specification',
    'şartname': 'specification', 'sartname': 'specification',
    'teknik şartname': 'technical specification',
    'imalat': 'manufacturing', 'üretim': 'production', 'uretim': 'production',
    'denetim': 'audit inspection', 'uyumluluk': 'compliance',
  };

  /// İnternet varsa MyMemory API, yoksa yerel sözlük kullanır.
  /// [cevrimDisiKullandi] — yerel sözlükle çevrildiyse true döner.
  Future<({String cevrilen, bool cevrimDisi})> _ingeyeCevir(
    String metin,
  ) async {
    // ── Önce interneti dene ──
    try {
      final enc = Uri.encodeComponent(metin);
      final res = await http
          .get(
            Uri.parse(
              'https://api.mymemory.translated.net/get?q=$enc&langpair=tr|en',
            ),
          )
          .timeout(const Duration(seconds: 10));
      if (res.statusCode == 200) {
        final d = json.decode(res.body) as Map<String, dynamic>;
        final translated =
            (d['responseData'] as Map<String, dynamic>)['translatedText']
                as String? ??
            metin;
        return (cevrilen: translated, cevrimDisi: false);
      }
    } on SocketException {
      // İnternet yok — yerel sözlüğe düş
    } on TimeoutException {
      // Zaman aşımı — yerel sözlüğe düş
    } catch (_) {
      // Diğer hatalar — yerel sözlüğe düş
    }

    // ── Yerel sözlük (çevrimdışı fallback) ──
    final kelimeler = metin.toLowerCase().trim().split(RegExp(r'\s+'));
    final sonuc = <String>[];
    bool degisti = false;

    for (final kelime in kelimeler) {
      if (_trEnSozluk.containsKey(kelime)) {
        sonuc.add(_trEnSozluk[kelime]!);
        degisti = true;
      } else {
        final temiz = kelime.replaceAll(RegExp(r'[^a-z0-9ışğüöçıİŞĞÜÖÇ]'), '');
        if (_trEnSozluk.containsKey(temiz)) {
          sonuc.add(_trEnSozluk[temiz]!);
          degisti = true;
        } else {
          sonuc.add(kelime);
        }
      }
    }

    if (!degisti) return (cevrilen: metin, cevrimDisi: true);
    return (cevrilen: sonuc.join(' '), cevrimDisi: true);
  }

  Future<void> _ara() async {
    final sorgu = _sorguCtrl.text.trim();

    if (sorgu.isEmpty) return;

    final hazirlar = _aramaKapsamiBelgeler;

    if (hazirlar.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Seçili hazır PDF bulunamadı. PDF ekleyin veya seçimi genişletin.',
          ),

          behavior: SnackBarBehavior.floating,
        ),
      );

      return;
    }

    // Her aramada Ã§eviri dene (TÃ¼rkÃ§e PDF'ler iÃ§in de faydalÄ±)

    String aramaSorgusu = sorgu;

    String cevirilenGoster = '';

    final sonuc = await _ingeyeCevir(sorgu);

    if (!mounted) return;

    if (sonuc.cevrilen.trim().toLowerCase() != sorgu.trim().toLowerCase()) {
      aramaSorgusu = sonuc.cevrilen;

      cevirilenGoster = sonuc.cevrilen;
    }

    // Orijinal TÃ¼rkÃ§e tokenlar + Ã§eviri tokenlarÄ±

    // Tek kelime sorgu ise Ã§eviriyi ayrÄ± kelimeler olarak deÄŸil,

    // birleÅŸik form olarak ekle ("flow meter" → "flowmeter")

    final List<String> tokenlar;

    if (!sorgu.contains(' ')) {
      // Tek kelime: Ã§eviriyi birleÅŸik yaz (flowmeter), ayrÄ± ayrÄ± arama

      final birlesik = aramaSorgusu.toLowerCase().replaceAll(
        RegExp(r'\s+'),

        '',
      );

      tokenlar = <String>{
        ..._tokenize(sorgu),

        if (birlesik.length > 2) birlesik,
      }.toList();
    } else {
      tokenlar = <String>{
        ..._tokenize(sorgu),

        ..._tokenize(aramaSorgusu),
      }.toList();
    }

    final skorlu = <AramaResultu>[];

    for (final belge in hazirlar) {
      for (final parca in belge.parcalar) {
        final s = _hesaplaSkor(parca.metin, tokenlar, tamIfade: aramaSorgusu);

        if (s > 0) {
          skorlu.add(AramaResultu(parca: parca, skor: s, uyumYuzdesi: 0));
        }
      }
    }

    final maxSkor = skorlu.isNotEmpty
        ? skorlu.map((r) => r.skor).reduce((a, b) => a > b ? a : b)
        : 1.0;

    // Uyum oranÄ±na gÃ¶re azalan sÄ±rala

    final sonucListesi =
        skorlu
            .map(
              (r) => AramaResultu(
                parca: r.parca,

                skor: r.skor,

                uyumYuzdesi: ((r.skor / maxSkor) * 100).round().clamp(0, 100),
              ),
            )
            .toList()
          ..sort((a, b) => b.uyumYuzdesi.compareTo(a.uyumYuzdesi));

    setState(() {
      _sonuclar = sonucListesi;

      _aranmis = true;

      _sonSorgu = sorgu;

      _cevirilenSorgu = cevirilenGoster;

      _ceviriCevrimDisi = cevirilenGoster.isNotEmpty && sonuc.cevrimDisi;
    });
  }

  int get _hazirSayisi =>
      widget.belgeler.where((b) => b.durum == 'hazır').length;

  int get _yukleniyorSayisi =>
      widget.belgeler.where((b) => b.durum == 'yükleniyor').length;

  int get _secilenHazirSayisi => _aramaKapsamiBelgeler.length;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // â”€â”€ Arama baÅŸlÄ±k alanÄ± â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,

              end: Alignment.bottomRight,

              colors: [Color(0xFF312E81), Color(0xFF4F46E5)],
            ),
          ),

          padding: const EdgeInsets.fromLTRB(16, 14, 16, 18),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              // PDF durum satÄ±rÄ±
              if (widget.belgeler.isEmpty)
                Row(
                  children: [
                    const Icon(
                      Icons.info_outline_rounded,

                      size: 13,

                      color: Colors.white54,
                    ),

                    const SizedBox(width: 6),

                    const Text(
                      'Henüz PDF eklenmedi — sol menüden ekleyin',

                      style: TextStyle(fontSize: 12, color: Colors.white54),
                    ),
                  ],
                )
              else
                Row(
                  children: [
                    Icon(
                      _yukleniyorSayisi > 0
                          ? Icons.hourglass_top_rounded
                          : Icons.check_circle_rounded,

                      size: 13,

                      color: _yukleniyorSayisi > 0
                          ? const Color(0xFFFBBF24)
                          : const Color(0xFF4ADE80),
                    ),

                    const SizedBox(width: 6),

                    Text(
                      '$_hazirSayisi PDF hazır'
                      '${_yukleniyorSayisi > 0 ? "  •  $_yukleniyorSayisi hazırlanıyor..." : ""}',

                      style: TextStyle(
                        fontSize: 12,

                        color: _yukleniyorSayisi > 0
                            ? const Color(0xFFFBBF24)
                            : const Color(0xFF4ADE80),

                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),

              // â”€â”€ PDF SeÃ§im Dropdown â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
              if (widget.belgeler.isNotEmpty) ...[
                const SizedBox(height: 8),

                GestureDetector(
                  onTap: () => setState(() => _pdfSecimAcik = !_pdfSecimAcik),

                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,

                      vertical: 8,
                    ),

                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.12),

                      borderRadius: BorderRadius.circular(10),

                      border: Border.all(color: Colors.white.withOpacity(0.2)),
                    ),

                    child: Row(
                      children: [
                        const Icon(
                          Icons.filter_list_rounded,

                          size: 14,

                          color: Colors.white70,
                        ),

                        const SizedBox(width: 6),

                        Text(
                          '$_secilenHazirSayisi / $_hazirSayisi PDF aranacak',

                          style: const TextStyle(
                            fontSize: 12,

                            color: Colors.white70,

                            fontWeight: FontWeight.w500,
                          ),
                        ),

                        const Spacer(),

                        Icon(
                          _pdfSecimAcik
                              ? Icons.keyboard_arrow_up_rounded
                              : Icons.keyboard_arrow_down_rounded,

                          size: 16,

                          color: Colors.white54,
                        ),
                      ],
                    ),
                  ),
                ),

                if (_pdfSecimAcik) ...[
                  const SizedBox(height: 6),

                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.08),

                      borderRadius: BorderRadius.circular(10),

                      border: Border.all(color: Colors.white.withOpacity(0.15)),
                    ),

                    child: Column(
                      children: [
                        // TÃ¼mÃ¼nÃ¼ seÃ§
                        InkWell(
                          onTap: () => setState(() {
                            _tumSecili = true;

                            _secilenYollar.clear();
                          }),

                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,

                              vertical: 8,
                            ),

                            child: Row(
                              children: [
                                const Icon(
                                  Icons.check_box_rounded,

                                  size: 16,

                                  color: Color(0xFF4ADE80),
                                ),

                                const SizedBox(width: 8),

                                const Text(
                                  'Tümünü seç',

                                  style: TextStyle(
                                    fontSize: 12,

                                    color: Colors.white70,

                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        Divider(
                          color: Colors.white.withOpacity(0.15),

                          height: 1,
                        ),

                        // TÃ¼mÃ¼nÃ¼ kaldÄ±r
                        InkWell(
                          onTap: () => setState(() {
                            _tumSecili = false;

                            _secilenYollar.clear();
                          }),

                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,

                              vertical: 8,
                            ),

                            child: Row(
                              children: [
                                const Icon(
                                  Icons.check_box_outline_blank_rounded,

                                  size: 16,

                                  color: Colors.white38,
                                ),

                                const SizedBox(width: 8),

                                const Text(
                                  'Tümünü kaldır',

                                  style: TextStyle(
                                    fontSize: 12,

                                    color: Colors.white70,

                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        Divider(
                          color: Colors.white.withOpacity(0.15),

                          height: 1,
                        ),

                        // Her PDF iÃ§in satÄ±r
                        ...widget.belgeler
                            .where((b) => b.durum == 'hazır')
                            .map(
                              (b) => InkWell(
                                key: ValueKey(b.yol),

                                onTap: () => setState(() {
                                  if (_tumSecili) {
                                    // TÃ¼mÃ¼ seÃ§iliyken biri kaldÄ±rÄ±lÄ±rsa:

                                    // DiÄŸerlerini seÃ§ listesine al, bunu Ã§Ä±kar

                                    _tumSecili = false;

                                    _secilenYollar = widget.belgeler
                                        .where(
                                          (x) =>
                                              x.durum == 'hazır' &&
                                              x.yol != b.yol,
                                        )
                                        .map((x) => x.yol)
                                        .toSet();
                                  } else if (_secilenYollar.contains(b.yol)) {
                                    _secilenYollar.remove(b.yol);
                                  } else {
                                    _secilenYollar.add(b.yol);

                                    // Hepsi seÃ§ildiyse tÃ¼mÃ¼ seÃ§ili moduna geÃ§

                                    final tumHazir = widget.belgeler
                                        .where((x) => x.durum == 'hazır')
                                        .map((x) => x.yol)
                                        .toSet();

                                    if (_secilenYollar.containsAll(tumHazir)) {
                                      _tumSecili = true;

                                      _secilenYollar.clear();
                                    }
                                  }
                                }),

                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,

                                    vertical: 7,
                                  ),

                                  child: Row(
                                    children: [
                                      Icon(
                                        _isSecili(b)
                                            ? Icons.check_box_rounded
                                            : Icons
                                                  .check_box_outline_blank_rounded,

                                        size: 16,

                                        color: _isSecili(b)
                                            ? const Color(0xFF4ADE80)
                                            : Colors.white38,
                                      ),

                                      const SizedBox(width: 8),

                                      Expanded(
                                        child: Text(
                                          b.ad,

                                          style: const TextStyle(
                                            fontSize: 12,

                                            color: Colors.white70,
                                          ),

                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),

                                      Text(
                                        '${b.parcalar.length} syf',

                                        style: const TextStyle(
                                          fontSize: 11,

                                          color: Colors.white38,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                      ],
                    ),
                  ),
                ],
              ],

              const SizedBox(height: 10),

              // Arama alanÄ±
              Row(
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,

                        borderRadius: BorderRadius.circular(14),

                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.12),

                            blurRadius: 12,

                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),

                      child: TextField(
                        controller: _sorguCtrl,

                        textInputAction: TextInputAction.search,

                        onSubmitted: (_) => _ara(),

                        style: const TextStyle(
                          fontSize: 14,

                          color: Color(0xFF1E1B4B),
                        ),

                        decoration: InputDecoration(
                          hintText: 'Örnek: emniyet valfi hangi maddede?',

                          hintStyle: TextStyle(
                            color: Colors.black.withOpacity(0.35),

                            fontSize: 13,
                          ),

                          prefixIcon: const Icon(
                            Icons.search_rounded,

                            color: kPrimary,

                            size: 20,
                          ),

                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 14,

                            vertical: 13,
                          ),

                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),

                            borderSide: BorderSide.none,
                          ),

                          filled: true,

                          fillColor: Colors.white,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 10),

                  GestureDetector(
                    onTap: widget.belgeler.isEmpty ? null : _ara,

                    child: Container(
                      height: 50,

                      width: 50,

                      decoration: BoxDecoration(
                        color: widget.belgeler.isEmpty
                            ? Colors.white24
                            : Colors.white,

                        borderRadius: BorderRadius.circular(14),

                        boxShadow: widget.belgeler.isEmpty
                            ? []
                            : [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.12),

                                  blurRadius: 10,

                                  offset: const Offset(0, 4),
                                ),
                              ],
                      ),

                      child: Icon(
                        Icons.arrow_forward_rounded,

                        color: widget.belgeler.isEmpty
                            ? Colors.white38
                            : kPrimaryDk,

                        size: 22,
                      ),
                    ),
                  ),
                ],
              ),

              // Ã–neri chips
              if (!_aranmis) ...[
                const SizedBox(height: 10),

                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,

                  child: Row(
                    children: [
                      const Text(
                        'Hızlı:',

                        style: TextStyle(
                          color: Colors.white38,

                          fontSize: 11,

                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      const SizedBox(width: 8),

                      for (final oneri in [
                        'emniyet valfi',

                        'basınç testi',

                        'kaynak',

                        'malzeme',

                        'muayene',
                      ])
                        Padding(
                          padding: const EdgeInsets.only(right: 6),

                          child: GestureDetector(
                            onTap: () {
                              _sorguCtrl.text = oneri;

                              _ara();
                            },

                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,

                                vertical: 4,
                              ),

                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.12),

                                borderRadius: BorderRadius.circular(20),

                                border: Border.all(
                                  color: Colors.white.withOpacity(0.2),

                                  width: 1,
                                ),
                              ),

                              child: Text(
                                oneri,

                                style: const TextStyle(
                                  color: Colors.white70,

                                  fontSize: 11,
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),

        // â”€â”€ SonuÃ§ alanÄ± â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
        Expanded(
          child: !_aranmis
              ? _AramaBosDurum(pdfVar: widget.belgeler.isNotEmpty)
              : _sonuclar.isEmpty
              ? const _AramaSonucYok()
              : ListView(
                  padding: const EdgeInsets.fromLTRB(12, 14, 12, 80),

                  children: [
                    // SonuÃ§ baÅŸlÄ±k bandÄ±
                    Container(
                      margin: const EdgeInsets.only(bottom: 12),

                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,

                        vertical: 10,
                      ),

                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFFEEF2FF), Color(0xFFE0E7FF)],
                        ),

                        borderRadius: BorderRadius.circular(12),

                        border: Border.all(color: const Color(0xFFC7D2FE)),
                      ),

                      child: Row(
                        children: [
                          const Icon(
                            Icons.manage_search_rounded,

                            size: 16,

                            color: kPrimary,
                          ),

                          const SizedBox(width: 8),

                          Expanded(
                            child: RichText(
                              text: TextSpan(
                                style: const TextStyle(fontSize: 13),

                                children: [
                                  const TextSpan(
                                    text: 'Sorgu: ',

                                    style: TextStyle(
                                      color: Colors.black45,

                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),

                                  TextSpan(
                                    text: '"$_sonSorgu"',

                                    style: const TextStyle(
                                      color: Color(0xFF312E81),

                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),

                                  if (_cevirilenSorgu.isNotEmpty) ...[
                                    const TextSpan(
                                      text: '  →  ',

                                      style: TextStyle(
                                        color: Colors.black38,

                                        fontSize: 11,
                                      ),
                                    ),

                                    TextSpan(
                                      text: '"$_cevirilenSorgu"',

                                      style: const TextStyle(
                                        color: Color(0xFF059669),

                                        fontWeight: FontWeight.w600,

                                        fontSize: 11,
                                      ),
                                    ),

                                    if (_ceviriCevrimDisi)
                                      const TextSpan(
                                        text: '  (çevrimdışı çeviri)',

                                        style: TextStyle(
                                          color: Color(0xFFD97706),

                                          fontSize: 10,

                                          fontStyle: FontStyle.italic,
                                        ),
                                      ),
                                  ],
                                ],
                              ),
                            ),
                          ),

                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,

                              vertical: 3,
                            ),

                            decoration: BoxDecoration(
                              color: kPrimary,

                              borderRadius: BorderRadius.circular(10),
                            ),

                            child: Text(
                              '${_sonuclar.length} sonuç',

                              style: const TextStyle(
                                color: Colors.white,

                                fontSize: 10,

                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    ..._sonuclar.asMap().entries.map(
                      (e) => _SonucKarti(
                        sonuc: e.value,

                        sira: e.key + 1,

                        aramaTokenlari: !_sonSorgu.contains(' ')
                            ? <String>{
                                ..._tokenize(_sonSorgu),

                                if (_cevirilenSorgu.isNotEmpty)
                                  _cevirilenSorgu.toLowerCase().replaceAll(
                                    RegExp(r'\s+'),

                                    '',
                                  ),
                              }.toList()
                            : <String>{
                                ..._tokenize(_sonSorgu),

                                ..._tokenize(_cevirilenSorgu),
                              }.toList(),
                      ),
                    ),
                  ],
                ),
        ),
      ],
    );
  }
}

// Arama boÅŸ durum

class _AramaBosDurum extends StatelessWidget {
  const _AramaBosDurum({required this.pdfVar});

  final bool pdfVar;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40),

        child: Column(
          mainAxisSize: MainAxisSize.min,

          children: [
            // Ä°kon konteyner
            Container(
              width: 96,

              height: 96,

              decoration: BoxDecoration(
                color: const Color(0xFFEEF2FF),

                shape: BoxShape.circle,

                border: Border.all(color: const Color(0xFFC7D2FE), width: 2),
              ),

              child: Icon(
                pdfVar
                    ? Icons.manage_search_rounded
                    : Icons.picture_as_pdf_outlined,

                size: 44,

                color: kPrimary.withOpacity(0.5),
              ),
            ),

            const SizedBox(height: 20),

            Text(
              pdfVar ? 'Standart Maddesini Ara' : 'PDF Dosyası Ekleyin',

              style: const TextStyle(
                fontSize: 17,

                fontWeight: FontWeight.w700,

                color: Color(0xFF312E81),
              ),
            ),

            const SizedBox(height: 8),

            Text(
              pdfVar
                  ? 'Yukarıdaki arama kutusuna bir konu ya da madde numarası yazın. BM25 algoritması en ilgili bölümleri bulur.'
                  : 'Sol üstteki menüyü (☰) açarak standart PDF dosyalarını ekleyin. Ardından arama yapabilirsiniz.',

              style: TextStyle(
                fontSize: 13,

                color: Colors.black.withOpacity(0.42),

                height: 1.6,
              ),

              textAlign: TextAlign.center,
            ),

            if (pdfVar) ...[
              const SizedBox(height: 24),

              // Mini ipucu kartlarÄ±
              Row(
                mainAxisAlignment: MainAxisAlignment.center,

                children: [
                  _IpucuChip(ikon: Icons.bolt_rounded, metin: 'Hızlı'),

                  const SizedBox(width: 8),

                  _IpucuChip(ikon: Icons.translate_rounded, metin: 'Çevirili'),

                  const SizedBox(width: 8),

                  _IpucuChip(
                    ikon: Icons.psychology_rounded,

                    metin: 'Yapay Zeka',
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _IpucuChip extends StatelessWidget {
  const _IpucuChip({required this.ikon, required this.metin});

  final IconData ikon;

  final String metin;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),

      decoration: BoxDecoration(
        color: const Color(0xFFEEF2FF),

        borderRadius: BorderRadius.circular(20),

        border: Border.all(color: const Color(0xFFC7D2FE)),
      ),

      child: Row(
        mainAxisSize: MainAxisSize.min,

        children: [
          Icon(ikon, size: 13, color: kPrimary),

          const SizedBox(width: 4),

          Text(
            metin,

            style: const TextStyle(
              fontSize: 11,

              color: kPrimary,

              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _AramaSonucYok extends StatelessWidget {
  const _AramaSonucYok();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,

        children: [
          Container(
            width: 80,

            height: 80,

            decoration: BoxDecoration(
              color: const Color(0xFFFFF1F2),

              shape: BoxShape.circle,

              border: Border.all(color: const Color(0xFFFFCDD2), width: 2),
            ),

            child: const Icon(Icons.search_off_rounded, size: 38, color: kRed),
          ),

          const SizedBox(height: 16),

          const Text(
            'Sonuç bulunamadı',

            style: TextStyle(
              fontSize: 16,

              fontWeight: FontWeight.w700,

              color: Colors.black54,
            ),
          ),

          const SizedBox(height: 6),

          const Text(
            'Farklı kelimeler veya daha kısa\nbir ifade deneyin.',

            style: TextStyle(fontSize: 13, color: Colors.black38, height: 1.5),

            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

// Sonuc Karti

class _SonucKarti extends StatefulWidget {
  const _SonucKarti({
    required this.sonuc,

    required this.sira,

    this.aramaTokenlari = const [],
  });

  final AramaResultu sonuc;

  final int sira;

  final List<String> aramaTokenlari;

  @override
  State<_SonucKarti> createState() => _SonucKartiState();
}

class _SonucKartiState extends State<_SonucKarti> {
  String? _ceviri;

  bool _ceviriliyor = false;

  bool _ceviriGoster = false;

  List<Map<String, String>>? _cumleCifte;

  bool _cumleCumle = false;

  bool _cumleCeviriliyor = false;

  Future<void> _ceviriYap() async {
    setState(() => _ceviriliyor = true);

    try {
      final c = await metinCevir(widget.sonuc.parca.metin);

      if (!mounted) return;

      setState(() {
        _ceviri = c;

        _ceviriliyor = false;

        _ceviriGoster = true;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() => _ceviriliyor = false);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Ceviri hatasi: $e'),

          behavior: SnackBarBehavior.floating,

          backgroundColor: kRed,
        ),
      );
    }
  }

  Future<void> _cumleCumleYap() async {
    setState(() => _cumleCeviriliyor = true);

    try {
      final cumler = _cumlelereAyir(widget.sonuc.parca.metin);

      final ciftler = <Map<String, String>>[];

      for (final c in cumler) {
        final tr = await metinCevir(c);

        ciftler.add({'en': c, 'tr': tr});
      }

      if (!mounted) return;

      setState(() {
        _cumleCifte = ciftler;

        _cumleCumle = true;

        _cumleCeviriliyor = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() => _cumleCeviriliyor = false);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Cumle ceviri hatasi: $e'),

          behavior: SnackBarBehavior.floating,

          backgroundColor: kRed,
        ),
      );
    }
  }

  void _sayfayiAc() {
    final p = widget.sonuc.parca;

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => PdfGoruntuleSayfasi(
          dosyaYolu: p.dosyaYolu,

          dosyaAdi: p.dosyaAdi,

          baslatSayfa: p.sayfaNo,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.sonuc.parca;

    final maddeNo = _maddeNoHesapla(p.metin);

    return Card(
      margin: const EdgeInsets.only(bottom: 12),

      child: Padding(
        padding: const EdgeInsets.all(14),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            // Ust: sira, PDF adi, uyum%
            Row(
              children: [
                Text(
                  '#${widget.sira}',

                  style: const TextStyle(
                    fontWeight: FontWeight.w700,

                    fontSize: 13,

                    color: kPrimary,
                  ),
                ),

                const SizedBox(width: 4),

                const Icon(Icons.picture_as_pdf_rounded, size: 12, color: kRed),

                const SizedBox(width: 4),

                Expanded(
                  child: Text(
                    p.dosyaAdi,

                    style: const TextStyle(fontSize: 11, color: Colors.black54),

                    overflow: TextOverflow.ellipsis,
                  ),
                ),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,

                    vertical: 3,
                  ),

                  decoration: BoxDecoration(
                    color: kAmber.withAlpha(20),

                    borderRadius: BorderRadius.circular(8),
                  ),

                  child: Text(
                    'Uyum: %${widget.sonuc.uyumYuzdesi}',

                    style: const TextStyle(
                      fontSize: 11,

                      color: kAmber,

                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),

            // Madde no + Sayfa butonu
            Wrap(
              spacing: 8,

              runSpacing: 4,

              children: [
                if (maddeNo != null)
                  _KucukButon(
                    icon: Icons.tag_rounded,

                    etiket: 'Madde No: $maddeNo',

                    renk: kPrimary,

                    onTap: _sayfayiAc,
                  ),

                _KucukButon(
                  icon: Icons.description_outlined,

                  etiket: 'Sayfa: ${p.sayfaNo}',

                  renk: kGreen,

                  onTap: _sayfayiAc,
                ),
              ],
            ),

            const SizedBox(height: 10),

            // Metin (arama kelimeleri vurgulanmÄ±ÅŸ)
            _VurgulananMetin(
              metin: p.metin,

              tokenlar: widget.aramaTokenlari,

              maxLines: 5,
            ),

            // Tam Turkce ceviri
            if (_ceviriGoster && _ceviri != null) ...[
              const SizedBox(height: 10),

              Container(
                padding: const EdgeInsets.all(10),

                decoration: BoxDecoration(
                  color: const Color(0xFFFFF7ED),

                  borderRadius: BorderRadius.circular(8),

                  border: Border.all(color: kAmber.withAlpha(60)),
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    const Text(
                      'Turkce:',

                      style: TextStyle(
                        fontSize: 11,

                        fontWeight: FontWeight.w600,

                        color: kAmber,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      _ceviri!,

                      style: const TextStyle(fontSize: 13, height: 1.5),
                    ),
                  ],
                ),
              ),
            ],

            // Cumle cumle
            if (_cumleCumle && _cumleCifte != null) ...[
              const SizedBox(height: 10),

              Container(
                padding: const EdgeInsets.all(10),

                decoration: BoxDecoration(
                  color: const Color(0xFFF0FDF4),

                  borderRadius: BorderRadius.circular(8),

                  border: Border.all(color: kGreen.withAlpha(60)),
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    const Text(
                      'Cümle Cümle (ilk 10):',

                      style: TextStyle(
                        fontSize: 11,

                        fontWeight: FontWeight.w600,

                        color: kGreen,
                      ),
                    ),

                    const SizedBox(height: 6),

                    ..._cumleCifte!.map(
                      (cf) => Padding(
                        padding: const EdgeInsets.only(bottom: 8),

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            Text(
                              cf['en']!,

                              style: const TextStyle(
                                fontSize: 11,

                                color: Colors.black54,

                                fontStyle: FontStyle.italic,

                                height: 1.4,
                              ),
                            ),

                            const SizedBox(height: 2),

                            Text(
                              cf['tr']!,

                              style: const TextStyle(
                                fontSize: 13,

                                color: Colors.black87,

                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],

            const SizedBox(height: 10),

            const Divider(height: 1),

            const SizedBox(height: 8),

            // Butonlar
            Wrap(
              spacing: 8,

              runSpacing: 6,

              children: [
                _ceviriliyor
                    ? const SizedBox(
                        width: 16,

                        height: 16,

                        child: CircularProgressIndicator(
                          strokeWidth: 2,

                          color: kAmber,
                        ),
                      )
                    : _KucukButon(
                        icon: Icons.translate_rounded,

                        etiket: _ceviriGoster ? 'Çevrildi' : 'Türkçeye Çevir',

                        renk: kAmber,

                        onTap: _ceviriGoster ? null : _ceviriYap,
                      ),

                _cumleCeviriliyor
                    ? const SizedBox(
                        width: 16,

                        height: 16,

                        child: CircularProgressIndicator(
                          strokeWidth: 2,

                          color: kGreen,
                        ),
                      )
                    : _KucukButon(
                        icon: Icons.format_list_bulleted_rounded,

                        etiket: _cumleCumle ? 'Gösterildi' : 'Cümle Cümle',

                        renk: kGreen,

                        onTap: _cumleCumle ? null : _cumleCumleYap,
                      ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// Arama sonuclarÄ±nda eÅŸleÅŸen kelimeleri sarÄ± arka planla vurgulayan widget

class _VurgulananMetin extends StatelessWidget {
  const _VurgulananMetin({
    required this.metin,

    required this.tokenlar,

    this.maxLines = 5,
  });

  final String metin;

  final List<String> tokenlar;

  final int maxLines;

  List<TextSpan> _spans() {
    if (tokenlar.isEmpty) return [TextSpan(text: metin)];

    // token'larÄ± uzunluÄŸa gÃ¶re sÄ±rala (uzun Ã¶nce) â€” alt-string Ã§akÄ±ÅŸmalarÄ±nÄ± Ã¶nler

    final sirali = tokenlar.where((t) => t.length >= 2).toList()
      ..sort((a, b) => b.length.compareTo(a.length));

    if (sirali.isEmpty) return [TextSpan(text: metin)];

    final pattern = sirali.map(RegExp.escape).join('|');

    final regex = RegExp(pattern, caseSensitive: false);

    final spans = <TextSpan>[];

    int kursor = 0;

    for (final eslesme in regex.allMatches(metin)) {
      if (eslesme.start > kursor) {
        spans.add(TextSpan(text: metin.substring(kursor, eslesme.start)));
      }

      spans.add(
        TextSpan(
          text: metin.substring(eslesme.start, eslesme.end),

          style: const TextStyle(
            backgroundColor: Color(0xFFFFEB3B),

            color: Colors.black,

            fontWeight: FontWeight.bold,
          ),
        ),
      );

      kursor = eslesme.end;
    }

    if (kursor < metin.length) {
      spans.add(TextSpan(text: metin.substring(kursor)));
    }

    return spans;
  }

  @override
  Widget build(BuildContext context) {
    return RichText(
      maxLines: maxLines,

      overflow: TextOverflow.ellipsis,

      text: TextSpan(
        style: const TextStyle(
          fontSize: 13,

          color: Colors.black87,

          height: 1.5,
        ),

        children: _spans(),
      ),
    );
  }
}

// Kucuk buton (sonuc karti icin)

class _KucukButon extends StatelessWidget {
  const _KucukButon({
    required this.icon,

    required this.etiket,

    required this.renk,

    required this.onTap,
  });

  final IconData icon;

  final String etiket;

  final Color renk;

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onTap,

      icon: Icon(icon, size: 12, color: onTap == null ? Colors.black26 : renk),

      label: Text(
        etiket,

        style: TextStyle(
          fontSize: 11,

          color: onTap == null ? Colors.black26 : renk,
        ),
      ),

      style: OutlinedButton.styleFrom(
        side: BorderSide(
          color: onTap == null ? Colors.black12 : renk.withAlpha(100),

          width: 0.8,
        ),

        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),

        minimumSize: Size.zero,

        tapTargetSize: MaterialTapTargetSize.shrinkWrap,

        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
      ),
    );
  }
}

// Standart Rehberi Sekmesi

class _StandartRehberiSekmesi extends StatefulWidget {
  const _StandartRehberiSekmesi({
    required this.tumStandartlar,

    required this.yukleniyor,

    required this.favoriler,

    required this.onFavori,
  });

  final List<Standart> tumStandartlar;

  final bool yukleniyor;

  final Set<String> favoriler;

  final Future<void> Function(String) onFavori;

  @override
  State<_StandartRehberiSekmesi> createState() =>
      _StandartRehberiSekmesiState();
}

class _StandartRehberiSekmesiState extends State<_StandartRehberiSekmesi> {
  final _aramaCtrl = TextEditingController();

  List<Standart> _filtrelenmis = [];

  String? _secilenAnaKategori; // null = TÃ¼mÃ¼

  String? _secilenAltKategori; // null = ana kategorinin tamamÄ±

  // Ana kategori â†’ mevcut JSON kategori deÄŸerleri eÅŸleÅŸmesi

  static const Map<String, List<String>> _hirarsi = {
    'Basınçlı Kaplar': [
      'Basınçlı Kap',

      'TS - Basınçlı Kap',

      'Kazanlar',

      'Ateşle Temas Etmeyen Basınçlı Kaplar',

      'Gaz',

      'Depolama',

      'TS - Vana',
    ],

    'Kaldırma ve İletme Ekipmanları': [
      'Kaldırma İletme Makinaları',

      'Kaldırma',

      'Endüstriyel Araçlar',

      'Forklift',

      'Konveyör',

      'Asansör',

      'İnşa ve Yapı Ekipmanları',
    ],

    'Tesisatlar': [
      'Tesisat',

      'Yangın',

      'Elektrik',

      'Elektriksel Ölçüm ve Kontroller',
    ],

    'Tezgahlar': ['Tezgâhlar'],

    'Endüstriyel Raf ve Kapılar': ['Endüstriyel Raf', 'Endüstriyel Kapı'],

    'İş Makineleri': [
      'İş Makineleri',

      'İnşaat ve Kazı Makinaları',

      'Mobil Yol İnşa Makinaları',
    ],
  };

  @override
  void initState() {
    super.initState();

    _aramaCtrl.addListener(_filtrele);

    _filtrelenmis = widget.tumStandartlar;
  }

  @override
  void didUpdateWidget(covariant _StandartRehberiSekmesi old) {
    super.didUpdateWidget(old);

    if (old.tumStandartlar.length != widget.tumStandartlar.length) {
      _filtrelenmis = widget.tumStandartlar;

      _filtrele();
    }
  }

  @override
  void dispose() {
    _aramaCtrl.dispose();

    super.dispose();
  }

  void _filtrele() {
    final q = _aramaCtrl.text.trim();

    setState(() {
      _filtrelenmis = widget.tumStandartlar.where((s) {
        if (!s.aramaUyumu(q)) return false;

        if (_secilenAnaKategori == null) return true;

        final altlar = _hirarsi[_secilenAnaKategori] ?? [];

        if (_secilenAltKategori == null) return altlar.contains(s.kategori);

        return s.kategori == _secilenAltKategori;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final anaKategoriler = <String>['Tümü', ..._hirarsi.keys];

    final altKategoriler = _secilenAnaKategori != null
        ? <String>['Tümü', ...(_hirarsi[_secilenAnaKategori] ?? <String>[])]
        : null;

    return Column(
      children: [
        _AramaBar(controller: _aramaCtrl),

        // Ana kategori satÄ±rÄ±
        _KategoriSeridi(
          kategoriler: anaKategoriler,

          secili: _secilenAnaKategori ?? 'Tümü',

          onSecildi: (k) {
            _secilenAnaKategori = k == 'Tümü' ? null : k;

            _secilenAltKategori = null;

            _filtrele();
          },
        ),

        // Alt kategori satÄ±rÄ± (yalnÄ±zca ana kategori seÃ§iliyse)
        if (altKategoriler != null)
          _KategoriSeridi(
            kategoriler: altKategoriler,

            secili: _secilenAltKategori ?? 'Tümü',

            onSecildi: (k) {
              _secilenAltKategori = k == 'Tümü' ? null : k;

              _filtrele();
            },
          ),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),

          child: Align(
            alignment: Alignment.centerLeft,

            child: Text(
              '${_filtrelenmis.length} standart',

              style: const TextStyle(fontSize: 12, color: Colors.black54),
            ),
          ),
        ),

        Expanded(
          child: widget.yukleniyor
              ? const Center(child: CircularProgressIndicator(color: kPrimary))
              : _filtrelenmis.isEmpty
              ? const Center(
                  child: Text(
                    'Eşleşen standart bulunamadı',

                    style: TextStyle(color: Colors.black45),
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.fromLTRB(12, 0, 12, 80),

                  itemCount: _filtrelenmis.length,

                  itemBuilder: (ctx, i) => _StandartKarti(
                    standart: _filtrelenmis[i],

                    favori: widget.favoriler.contains(_filtrelenmis[i].numara),

                    onFavori: () => widget.onFavori(_filtrelenmis[i].numara),
                  ),
                ),
        ),
      ],
    );
  }
}

// Arama Bari

class _AramaBar extends StatelessWidget {
  const _AramaBar({required this.controller});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 6),

      child: TextField(
        controller: controller,

        textInputAction: TextInputAction.search,

        decoration: InputDecoration(
          hintText: 'Numara, ad veya anahtar kelime...',

          prefixIcon: const Icon(Icons.search, color: kPrimary),

          suffixIcon: ValueListenableBuilder<TextEditingValue>(
            valueListenable: controller,

            builder: (_, v, child) => v.text.isNotEmpty
                ? IconButton(
                    icon: const Icon(Icons.clear, size: 18),

                    onPressed: controller.clear,
                  )
                : const SizedBox.shrink(),
          ),

          filled: true,

          fillColor: Colors.white,

          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,

            vertical: 12,
          ),

          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),

            borderSide: BorderSide.none,
          ),

          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),

            borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
          ),

          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),

            borderSide: const BorderSide(color: kPrimary, width: 1.5),
          ),
        ),
      ),
    );
  }
}

// Kategori Seridi

class _KategoriSeridi extends StatelessWidget {
  const _KategoriSeridi({
    required this.kategoriler,

    required this.secili,

    required this.onSecildi,
  });

  final List<String> kategoriler;

  final String secili;

  final ValueChanged<String> onSecildi;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 38,

      child: ListView.separated(
        scrollDirection: Axis.horizontal,

        padding: const EdgeInsets.symmetric(horizontal: 12),

        itemCount: kategoriler.length,

        separatorBuilder: (_, i) => const SizedBox(width: 6),

        itemBuilder: (ctx, i) {
          final k = kategoriler[i];

          final aktif = k == secili;

          return GestureDetector(
            onTap: () => onSecildi(k),

            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),

              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),

              decoration: BoxDecoration(
                color: aktif ? kPrimary : Colors.white,

                borderRadius: BorderRadius.circular(20),

                border: Border.all(
                  color: aktif ? kPrimary : const Color(0xFFD0D0D0),
                ),
              ),

              child: Text(
                k,

                style: TextStyle(
                  color: aktif ? Colors.white : Colors.black87,

                  fontSize: 12,

                  fontWeight: aktif ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// Standart Karti

class _StandartKarti extends StatefulWidget {
  const _StandartKarti({
    required this.standart,

    required this.favori,

    required this.onFavori,
  });

  final Standart standart;

  final bool favori;

  final VoidCallback onFavori;

  @override
  State<_StandartKarti> createState() => _StandartKartiState();
}

class _StandartKartiState extends State<_StandartKarti> {
  bool _genis = false;

  @override
  Widget build(BuildContext context) {
    final s = widget.standart;

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4),

      child: InkWell(
        borderRadius: BorderRadius.circular(12),

        onTap: () => setState(() => _genis = !_genis),

        onLongPress: () => _kopyala(context, s.metni),

        child: Padding(
          padding: const EdgeInsets.all(12),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      s.numara,

                      style: const TextStyle(
                        color: kPrimary,

                        fontWeight: FontWeight.w700,

                        fontSize: 13,
                      ),
                    ),
                  ),

                  if (s.kategori.isNotEmpty)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,

                        vertical: 2,
                      ),

                      decoration: BoxDecoration(
                        color: kPrimary.withAlpha(20),

                        borderRadius: BorderRadius.circular(8),
                      ),

                      child: Text(
                        s.kategori,

                        style: const TextStyle(
                          fontSize: 10,

                          color: kPrimaryDk,

                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),

                  const SizedBox(width: 4),

                  GestureDetector(
                    onTap: widget.onFavori,

                    child: Icon(
                      widget.favori
                          ? Icons.star_rounded
                          : Icons.star_outline_rounded,

                      color: widget.favori ? kAmber : Colors.grey,

                      size: 20,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 4),

              Text(
                s.ad,

                style: const TextStyle(
                  fontSize: 14,

                  fontWeight: FontWeight.w500,
                ),

                maxLines: _genis ? null : 2,

                overflow: _genis ? TextOverflow.visible : TextOverflow.ellipsis,
              ),

              if (_genis) ...[
                if (s.aciklama.isNotEmpty) ...[
                  const SizedBox(height: 8),

                  Text(
                    s.aciklama,

                    style: const TextStyle(
                      fontSize: 12,

                      color: Colors.black54,

                      height: 1.5,
                    ),
                  ),
                ],

                const SizedBox(height: 10),

                Wrap(
                  spacing: 8,

                  runSpacing: 6,

                  children: [
                    _EylemButon(
                      icon: Icons.copy_rounded,

                      etiket: 'Kopyala',

                      renk: kPrimary,

                      onTap: () => _kopyala(context, s.metni),
                    ),

                    _EylemButon(
                      icon: Icons.search_rounded,

                      etiket: "Web'de Ara",

                      renk: kGreen,

                      onTap: () => _webdeAra(s.numara, s.ad),
                    ),

                    _EylemButon(
                      icon: Icons.auto_awesome_rounded,

                      etiket: 'YZ Sor',

                      renk: kAi,

                      onTap: () => _aiSor(context, s),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  void _kopyala(BuildContext context, String metin) {
    Clipboard.setData(ClipboardData(text: metin));

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '"${metin.length > 40 ? '${metin.substring(0, 40)}...' : metin}" kopyalandi',
        ),

        duration: const Duration(seconds: 2),

        behavior: SnackBarBehavior.floating,

        backgroundColor: kPrimary,
      ),
    );
  }

  Future<void> _webdeAra(String numara, String ad) async {
    final sorgu = Uri.encodeComponent('$numara $ad standart');

    final uri = Uri.parse('https://www.google.com/search?q=$sorgu');

    try {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {
      await launchUrl(uri, mode: LaunchMode.platformDefault);
    }
  }

  Future<void> _aiSor(BuildContext context, Standart standart) async {
    String? apiKey = await _groqApiAl(context);

    if (apiKey == null || !context.mounted) return;

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => AiSorguSayfasi(standart: standart, apiKey: apiKey),
      ),
    );
  }
}

// Eylem Butonu

class _EylemButon extends StatelessWidget {
  const _EylemButon({
    required this.icon,

    required this.etiket,

    required this.renk,

    required this.onTap,
  });

  final IconData icon;

  final String etiket;

  final Color renk;

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onTap,

      icon: Icon(icon, size: 14, color: renk),

      label: Text(
        etiket,

        style: TextStyle(
          fontSize: 12,

          color: renk,

          fontWeight: FontWeight.w500,
        ),
      ),

      style: OutlinedButton.styleFrom(
        side: BorderSide(color: renk.withAlpha(80)),

        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),

        minimumSize: Size.zero,

        tapTargetSize: MaterialTapTargetSize.shrinkWrap,

        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }
}

// Favori Sayfasi

class FavoriSayfasi extends StatefulWidget {
  const FavoriSayfasi({
    super.key,

    required this.standartlar,

    required this.favoriler,

    required this.onFavori,
  });

  final List<Standart> standartlar;

  final Set<String> favoriler;

  final Future<void> Function(String) onFavori;

  @override
  State<FavoriSayfasi> createState() => _FavoriSayfasiState();
}

class _FavoriSayfasiState extends State<FavoriSayfasi> {
  late Set<String> _favoriler;

  late List<Standart> _standartlar;

  @override
  void initState() {
    super.initState();

    _favoriler = Set.from(widget.favoriler);

    _standartlar = List.from(widget.standartlar);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favoriler')),

      body: _standartlar.isEmpty
          ? const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,

                children: [
                  Icon(
                    Icons.star_outline_rounded,

                    size: 64,

                    color: Colors.black26,
                  ),

                  SizedBox(height: 12),

                  Text(
                    'Henüz favori eklemediniz',

                    style: TextStyle(color: Colors.black45, fontSize: 15),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 80),

              itemCount: _standartlar.length,

              itemBuilder: (ctx, i) => _StandartKarti(
                standart: _standartlar[i],

                favori: _favoriler.contains(_standartlar[i].numara),

                onFavori: () async {
                  await widget.onFavori(_standartlar[i].numara);

                  setState(() {
                    if (_favoriler.contains(_standartlar[i].numara)) {
                      _favoriler.remove(_standartlar[i].numara);

                      _standartlar.removeAt(i);
                    } else {
                      _favoriler.add(_standartlar[i].numara);
                    }
                  });
                },
              ),
            ),
    );
  }
}

// PDF Goruntule Sayfasi

class PdfGoruntuleSayfasi extends StatefulWidget {
  const PdfGoruntuleSayfasi({
    super.key,

    required this.dosyaYolu,

    required this.dosyaAdi,

    this.baslatSayfa = 1,
  });

  final String dosyaYolu;

  final String dosyaAdi;

  final int baslatSayfa;

  @override
  State<PdfGoruntuleSayfasi> createState() => _PdfGoruntuleSayfasiState();
}

class _PdfGoruntuleSayfasiState extends State<PdfGoruntuleSayfasi> {
  final PdfViewerController _pdfCtrl = PdfViewerController();

  final TextEditingController _aramaCtrl = TextEditingController();

  PdfTextSearchResult? _aramaResult;

  bool _aramaAcik = false;

  int _mevcutSayfa = 1;

  bool _ceviriYukleniyor = false;

  @override
  void dispose() {
    _aramaResult?.removeListener(_aramaGuncelle);

    _aramaResult?.clear();

    _pdfCtrl.dispose();

    _aramaCtrl.dispose();

    super.dispose();
  }

  void _ara(String kelime) {
    _aramaResult?.removeListener(_aramaGuncelle);

    _aramaResult?.clear();

    _aramaResult = null;

    if (kelime.trim().isEmpty) {
      setState(() {});

      return;
    }

    final r = _pdfCtrl.searchText(kelime.trim());

    r.addListener(_aramaGuncelle);

    setState(() => _aramaResult = r);
  }

  void _aramaGuncelle() => setState(() {});

  Future<void> _sayfayiCevir() async {
    setState(() => _ceviriYukleniyor = true);

    try {
      final bytes = await File(widget.dosyaYolu).readAsBytes();

      final pdfDoc = PdfDocument(inputBytes: bytes);

      final metin = PdfTextExtractor(pdfDoc).extractText(
        startPageIndex: _mevcutSayfa - 1,

        endPageIndex: _mevcutSayfa - 1,
      );

      pdfDoc.dispose();

      if (!mounted) return;

      setState(() => _ceviriYukleniyor = false);

      if (metin.trim().isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Bu sayfada çevrilecek metin bulunamadı'),

            behavior: SnackBarBehavior.floating,
          ),
        );

        return;
      }

      final kisaMetin = metin.length > 500
          ? '${metin.substring(0, 500)}...'
          : metin;

      final cevirilen = await metinCevir(kisaMetin);

      if (!mounted) return;

      showModalBottomSheet(
        context: context,

        isScrollControlled: true,

        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
        ),

        builder: (_) =>
            _CeviriPaneli(orijinal: kisaMetin, cevirilen: cevirilen),
      );
    } catch (e) {
      if (!mounted) return;

      setState(() => _ceviriYukleniyor = false);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Çeviri başarısız: $e'),

          behavior: SnackBarBehavior.floating,

          backgroundColor: kRed,
        ),
      );
    }
  }

  Future<void> _pdfSoruAc() async {
    String? apiKey = await _groqApiAl(context);

    if (apiKey == null || !mounted) return;

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => PdfSorguSayfasi(
          dosyaYolu: widget.dosyaYolu,

          dosyaAdi: widget.dosyaAdi,

          apiKey: apiKey,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final aramaCount = _aramaResult?.totalInstanceCount ?? 0;

    final aramaIdx = _aramaResult?.currentInstanceIndex ?? 0;

    return Scaffold(
      appBar: AppBar(
        title: _aramaAcik
            ? TextField(
                controller: _aramaCtrl,

                autofocus: true,

                style: const TextStyle(color: Colors.white),

                cursorColor: Colors.white,

                textInputAction: TextInputAction.search,

                decoration: const InputDecoration(
                  hintText: 'PDF icinde ara...',

                  hintStyle: TextStyle(color: Colors.white60),

                  border: InputBorder.none,
                ),

                onSubmitted: _ara,
              )
            : Text(
                widget.dosyaAdi,

                overflow: TextOverflow.ellipsis,

                style: const TextStyle(fontSize: 14),
              ),

        actions: [
          if (_aramaAcik && aramaCount > 0) ...[
            IconButton(
              icon: const Icon(Icons.keyboard_arrow_up),

              onPressed: () => setState(() => _aramaResult?.previousInstance()),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),

              child: Text(
                '$aramaIdx/$aramaCount',

                style: const TextStyle(color: Colors.white, fontSize: 12),
              ),
            ),

            IconButton(
              icon: const Icon(Icons.keyboard_arrow_down),

              onPressed: () => setState(() => _aramaResult?.nextInstance()),
            ),
          ],

          IconButton(
            icon: Icon(
              _aramaAcik ? Icons.search_off_rounded : Icons.search_rounded,
            ),

            onPressed: () {
              setState(() {
                _aramaAcik = !_aramaAcik;

                if (!_aramaAcik) {
                  _aramaCtrl.clear();

                  _aramaResult?.removeListener(_aramaGuncelle);

                  _aramaResult?.clear();

                  _aramaResult = null;
                }
              });
            },
          ),

          IconButton(
            icon: const Icon(Icons.auto_awesome_rounded),

            tooltip: 'Madde Sor (YZ)',

            onPressed: _pdfSoruAc,
          ),

          _ceviriYukleniyor
              ? const Padding(
                  padding: EdgeInsets.all(12),

                  child: SizedBox(
                    width: 20,

                    height: 20,

                    child: CircularProgressIndicator(
                      strokeWidth: 2,

                      color: Colors.white,
                    ),
                  ),
                )
              : IconButton(
                  icon: const Icon(Icons.translate_rounded),

                  tooltip: 'Sayfayı Çevir (EN-TR)',

                  onPressed: _sayfayiCevir,
                ),
        ],
      ),

      body: SfPdfViewer.file(
        File(widget.dosyaYolu),

        controller: _pdfCtrl,

        onDocumentLoaded: (_) {
          if (widget.baslatSayfa > 1) {
            _pdfCtrl.jumpToPage(widget.baslatSayfa);
          }
        },

        onPageChanged: (d) => setState(() => _mevcutSayfa = d.newPageNumber),
      ),
    );
  }
}

// PDF AI Sorgu Sayfasi

class PdfSorguSayfasi extends StatefulWidget {
  const PdfSorguSayfasi({
    super.key,

    required this.dosyaYolu,

    required this.dosyaAdi,

    required this.apiKey,
  });

  final String dosyaYolu;

  final String dosyaAdi;

  final String apiKey;

  @override
  State<PdfSorguSayfasi> createState() => _PdfSorguSayfasiState();
}

class _PdfSorguSayfasiState extends State<PdfSorguSayfasi> {
  final TextEditingController _ctrl = TextEditingController();

  final ScrollController _scrollCtrl = ScrollController();

  final List<Map<String, String>> _mesajlar = [];

  bool _yukleniyor = false;

  String? _pdfMetin;

  bool _metinYukleniyor = true;

  int _toplamSayfa = 0;

  @override
  void initState() {
    super.initState();

    _pdfMetinYukle();
  }

  @override
  void dispose() {
    _ctrl.dispose();

    _scrollCtrl.dispose();

    super.dispose();
  }

  Future<void> _pdfMetinYukle() async {
    try {
      final bytes = await File(widget.dosyaYolu).readAsBytes();

      final pdfDoc = PdfDocument(inputBytes: bytes);

      _toplamSayfa = pdfDoc.pages.count;

      final extractor = PdfTextExtractor(pdfDoc);

      final buf = StringBuffer();

      final maxSayfa = _toplamSayfa.clamp(0, 80);

      for (int i = 0; i < maxSayfa; i++) {
        final t = extractor.extractText(startPageIndex: i, endPageIndex: i);

        if (t.trim().isNotEmpty) buf.write('[Sayfa ${i + 1}] $t\n');

        if (buf.length > 40000) break;
      }

      pdfDoc.dispose();

      _pdfMetin = buf.toString();
    } catch (_) {
      _pdfMetin = null;
    }

    if (!mounted) return;

    setState(() {
      _metinYukleniyor = false;

      _mesajlar.add({
        'role': 'model',

        'text': _pdfMetin != null
            ? '${widget.dosyaAdi} içeriğini okudum ($_toplamSayfa sayfa). '
                  'Hangi madde veya konuyu aramami istersiniz?'
            : 'PDF metni okunamıyor. Görsel tabanlı PDF olabilir.',
      });
    });
  }

  Future<void> _gonder(String metin) async {
    metin = metin.trim();

    if (metin.isEmpty || _yukleniyor || _pdfMetin == null) return;

    _ctrl.clear();

    setState(() {
      _mesajlar.add({'role': 'user', 'text': metin});

      _yukleniyor = true;
    });

    _asagiKaydir();

    try {
      final gecmis = _mesajlar
          .skip(1)
          .map(
            (m) => {
              'role': m['role'] == 'model' ? 'assistant' : 'user',

              'content': m['text']!,
            },
          )
          .toList();

      final icerik = _pdfMetin!.length > 36000
          ? '${_pdfMetin!.substring(0, 36000)}\n...(kısaltıldı)'
          : _pdfMetin!;

      final sistem =
          'Sen bir standart ve teknik belge uzmanısın. '
          'Aşağıda verilen PDF içeriği temelinde soruları Türkçe yanıtla. '
          'Madde numarası ve sayfa belirt, metinde yoksa "Bu belgede bulunamadı" de.\n\n'
          '=== PDF ICERIK: ${widget.dosyaAdi} ===\n$icerik';

      final yanit = await groqChat(
        apiKey: widget.apiKey,

        mesajlar: [
          {'role': 'system', 'content': sistem},

          ...gecmis,
        ],

        maxTokens: 1500,
      );

      if (!mounted) return;

      setState(() {
        _mesajlar.add({'role': 'model', 'text': yanit});

        _yukleniyor = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _mesajlar.add({
          'role': 'model',

          'text': 'Hata: ${e.toString().replaceAll('Exception: ', '')}',
        });

        _yukleniyor = false;
      });
    }

    _asagiKaydir();
  }

  void _asagiKaydir() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollCtrl.hasClients) {
        _scrollCtrl.animateTo(
          _scrollCtrl.position.maxScrollExtent,

          duration: const Duration(milliseconds: 300),

          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            const Text('Madde Sor', style: TextStyle(fontSize: 15)),

            Text(
              widget.dosyaAdi,

              overflow: TextOverflow.ellipsis,

              style: const TextStyle(fontSize: 11, color: Colors.white70),
            ),
          ],
        ),

        backgroundColor: kAi,
      ),

      body: _metinYukleniyor
          ? const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,

                children: [
                  CircularProgressIndicator(color: kAi),

                  SizedBox(height: 16),

                  Text(
                    'PDF okunuyor...',

                    style: TextStyle(color: Colors.black54),
                  ),
                ],
              ),
            )
          : Column(
              children: [
                Container(
                  width: double.infinity,

                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,

                    vertical: 8,
                  ),

                  color: kAi.withAlpha(15),

                  child: Text(
                    _pdfMetin != null
                        ? 'PDF yüklendi - $_toplamSayfa sayfa - sorunuzu yazın'
                        : 'PDF okunamıyor',

                    style: TextStyle(
                      fontSize: 12,

                      color: _pdfMetin != null ? kAi : kRed,

                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

                Expanded(
                  child: ListView.builder(
                    controller: _scrollCtrl,

                    padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),

                    itemCount: _mesajlar.length + (_yukleniyor ? 1 : 0),

                    itemBuilder: (ctx, i) {
                      if (i == _mesajlar.length) {
                        return const _YaziyorBubble();
                      }

                      final m = _mesajlar[i];

                      return _MesajBubble(
                        metin: m['text']!,

                        kullanici: m['role'] == 'user',
                      );
                    },
                  ),
                ),

                _MesajGiris(
                  controller: _ctrl,

                  yukleniyor: _yukleniyor || _pdfMetin == null,

                  onGonder: _gonder,
                ),
              ],
            ),
    );
  }
}

// Ceviri Paneli

class _CeviriPaneli extends StatelessWidget {
  const _CeviriPaneli({required this.orijinal, required this.cevirilen});

  final String orijinal;

  final String cevirilen;

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.6,

      maxChildSize: 0.9,

      minChildSize: 0.3,

      expand: false,

      builder: (_, scrollCtrl) {
        return Column(
          children: [
            Center(
              child: Container(
                margin: const EdgeInsets.only(top: 10, bottom: 6),

                width: 40,

                height: 4,

                decoration: BoxDecoration(
                  color: Colors.grey[300],

                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),

              child: Row(
                children: [
                  const Text(
                    'Ceviri  EN \u2192 TR',

                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
                  ),

                  const Spacer(),

                  IconButton(
                    icon: const Icon(Icons.copy_rounded, size: 20),

                    onPressed: () {
                      Clipboard.setData(ClipboardData(text: cevirilen));

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Çeviri kopyalandı'),

                          behavior: SnackBarBehavior.floating,

                          duration: Duration(seconds: 2),
                        ),
                      );
                    },
                  ),

                  IconButton(
                    icon: const Icon(Icons.close),

                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),

            const Divider(height: 1),

            Expanded(
              child: ListView(
                controller: scrollCtrl,

                padding: const EdgeInsets.all(16),

                children: [
                  const Text(
                    'Turkce:',

                    style: TextStyle(
                      fontWeight: FontWeight.w600,

                      color: kPrimary,

                      fontSize: 13,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    cevirilen,

                    style: const TextStyle(fontSize: 14, height: 1.6),
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    'Orijinal (EN):',

                    style: TextStyle(
                      fontWeight: FontWeight.w600,

                      color: Colors.black54,

                      fontSize: 13,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    orijinal,

                    style: const TextStyle(
                      fontSize: 12,

                      color: Colors.black54,

                      height: 1.6,
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

// AI Standart Sorgu Sayfasi

class AiSorguSayfasi extends StatefulWidget {
  const AiSorguSayfasi({
    super.key,

    required this.standart,

    required this.apiKey,
  });

  final Standart standart;

  final String apiKey;

  @override
  State<AiSorguSayfasi> createState() => _AiSorguSayfasiState();
}

class _AiSorguSayfasiState extends State<AiSorguSayfasi> {
  final TextEditingController _ctrl = TextEditingController();

  final ScrollController _scrollCtrl = ScrollController();

  final List<Map<String, String>> _mesajlar = [];

  bool _yukleniyor = false;

  @override
  void initState() {
    super.initState();

    final s = widget.standart;

    _mesajlar.add({
      'role': 'model',

      'text':
          '${s.numara} \u2014 ${s.ad} standardı hakkında sorunuzu alabilir, açıklayabilirim.',
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();

    _scrollCtrl.dispose();

    super.dispose();
  }

  Future<void> _gonder(String metin) async {
    metin = metin.trim();

    if (metin.isEmpty || _yukleniyor) return;

    _ctrl.clear();

    setState(() {
      _mesajlar.add({'role': 'user', 'text': metin});

      _yukleniyor = true;
    });

    _asagiKaydir();

    try {
      final s = widget.standart;

      final sistem =
          'Sen bir standartlar ve teknik mevzuat uzmanısın. '
          'Yalnızca aşağıdaki standart hakkında kısa, net ve Türkçe yanıtlar ver. '
          'Emin olmadığın şeyleri uydurma.\n\n'
          'Standart: ${s.numara} \u2014 ${s.ad}\n'
          'Kategori: ${s.kategori}\nAciklama: ${s.aciklama}';

      final gecmis = _mesajlar
          .skip(1)
          .map(
            (m) => {
              'role': m['role'] == 'model' ? 'assistant' : 'user',

              'content': m['text']!,
            },
          )
          .toList();

      final yanit = await groqChat(
        apiKey: widget.apiKey,

        mesajlar: [
          {'role': 'system', 'content': sistem},

          ...gecmis,
        ],
      );

      if (!mounted) return;

      setState(() {
        _mesajlar.add({'role': 'model', 'text': yanit});

        _yukleniyor = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _mesajlar.add({
          'role': 'model',

          'text': 'Hata: ${e.toString().replaceAll('Exception: ', '')}',
        });

        _yukleniyor = false;
      });
    }

    _asagiKaydir();
  }

  void _asagiKaydir() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollCtrl.hasClients) {
        _scrollCtrl.animateTo(
          _scrollCtrl.position.maxScrollExtent,

          duration: const Duration(milliseconds: 300),

          curve: Curves.easeOut,
        );
      }
    });
  }

  Future<void> _apiGuncelle() async {
    final prefs = await SharedPreferences.getInstance();

    if (!mounted) return;

    final yeni = await _groqApiDiyaloguGoster(context, prefs, widget.apiKey);

    if (yeni != null && mounted) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) =>
              AiSorguSayfasi(standart: widget.standart, apiKey: yeni),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.standart;

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            const Text('YZ Asistan', style: TextStyle(fontSize: 15)),

            Text(
              s.numara,

              style: const TextStyle(fontSize: 11, color: Colors.white70),
            ),
          ],
        ),

        backgroundColor: kAi,

        actions: [
          IconButton(
            icon: const Icon(Icons.key_rounded),

            tooltip: 'API Anahtarını Güncelle',

            onPressed: _apiGuncelle,
          ),
        ],
      ),

      body: Column(
        children: [
          Container(
            width: double.infinity,

            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),

            color: kAi.withAlpha(15),

            child: Text(
              '${s.numara} \u2014 ${s.ad}',

              style: const TextStyle(
                fontSize: 12,

                color: kAi,

                fontWeight: FontWeight.w600,
              ),

              maxLines: 2,

              overflow: TextOverflow.ellipsis,
            ),
          ),

          Expanded(
            child: ListView.builder(
              controller: _scrollCtrl,

              padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),

              itemCount: _mesajlar.length + (_yukleniyor ? 1 : 0),

              itemBuilder: (ctx, i) {
                if (i == _mesajlar.length) return const _YaziyorBubble();

                final m = _mesajlar[i];

                return _MesajBubble(
                  metin: m['text']!,

                  kullanici: m['role'] == 'user',
                );
              },
            ),
          ),

          _MesajGiris(
            controller: _ctrl,

            yukleniyor: _yukleniyor,

            onGonder: _gonder,
          ),
        ],
      ),
    );
  }
}

// Mesaj Balonu

class _MesajBubble extends StatelessWidget {
  const _MesajBubble({required this.metin, required this.kullanici});

  final String metin;

  final bool kullanici;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: kullanici ? Alignment.centerRight : Alignment.centerLeft,

      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),

        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.78,
        ),

        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),

        decoration: BoxDecoration(
          color: kullanici ? kAi : Colors.white,

          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(16),

            topRight: const Radius.circular(16),

            bottomLeft: Radius.circular(kullanici ? 16 : 4),

            bottomRight: Radius.circular(kullanici ? 4 : 16),
          ),

          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(12),

              blurRadius: 4,

              offset: const Offset(0, 2),
            ),
          ],
        ),

        child: Text(
          metin,

          style: TextStyle(
            fontSize: 14,

            color: kullanici ? Colors.white : Colors.black87,

            height: 1.5,
          ),
        ),
      ),
    );
  }
}

// Yaziyor Balonu

class _YaziyorBubble extends StatelessWidget {
  const _YaziyorBubble();

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,

      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),

        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),

        decoration: BoxDecoration(
          color: Colors.white,

          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(16),

            topRight: Radius.circular(16),

            bottomRight: Radius.circular(16),

            bottomLeft: Radius.circular(4),
          ),

          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(12),

              blurRadius: 4,

              offset: const Offset(0, 2),
            ),
          ],
        ),

        child: const SizedBox(
          width: 40,

          height: 16,

          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,

            children: [
              _Nokta(delay: 0),

              _Nokta(delay: 200),

              _Nokta(delay: 400),
            ],
          ),
        ),
      ),
    );
  }
}

class _Nokta extends StatefulWidget {
  const _Nokta({required this.delay});

  final int delay;

  @override
  State<_Nokta> createState() => _NoktaState();
}

class _NoktaState extends State<_Nokta> with SingleTickerProviderStateMixin {
  late final AnimationController _anim;

  late final Animation<double> _fade;

  @override
  void initState() {
    super.initState();

    _anim = AnimationController(
      vsync: this,

      duration: const Duration(milliseconds: 600),
    );

    _fade = Tween<double>(
      begin: 0.3,

      end: 1.0,
    ).animate(CurvedAnimation(parent: _anim, curve: Curves.easeInOut));

    Future.delayed(Duration(milliseconds: widget.delay), () {
      if (mounted) _anim.repeat(reverse: true);
    });
  }

  @override
  void dispose() {
    _anim.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fade,

      child: const CircleAvatar(radius: 4, backgroundColor: kAi),
    );
  }
}

// Ana Sayfa MenÃ¼ KartÄ±

class _AnaSayfaMenuKarti extends StatelessWidget {
  const _AnaSayfaMenuKarti({
    required this.icon,

    required this.renk,

    required this.baslik,

    required this.aciklama,

    required this.onTap,
  });

  final IconData icon;

  final Color renk;

  final String baslik;

  final String aciklama;

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),

        side: BorderSide(color: renk.withOpacity(0.25)),
      ),

      child: InkWell(
        borderRadius: BorderRadius.circular(16),

        onTap: onTap,

        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(14),

                decoration: BoxDecoration(
                  color: renk.withOpacity(0.12),

                  borderRadius: BorderRadius.circular(14),
                ),

                child: Icon(icon, color: renk, size: 28),
              ),

              const SizedBox(width: 16),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Text(
                      baslik,

                      style: const TextStyle(
                        fontSize: 15,

                        fontWeight: FontWeight.w700,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      aciklama,

                      style: TextStyle(
                        fontSize: 12,

                        color: Colors.grey[600],

                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 8),

              Icon(Icons.chevron_right_rounded, color: Colors.grey[400]),
            ],
          ),
        ),
      ),
    );
  }
}

// Sayfa KabuÄŸu â€” geri tuÅŸlu scaffold

class _SayfaKabugu extends StatelessWidget {
  const _SayfaKabugu({
    required this.baslik,

    required this.child,

    this.actions,

    this.drawer,
  });

  final String baslik;

  final Widget child;

  final List<Widget>? actions;

  final Widget? drawer;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(baslik),

        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),

          onPressed: () => Navigator.pop(context),
        ),

        actions: [
          if (drawer != null)
            Builder(
              builder: (ctx) => IconButton(
                icon: const Icon(Icons.menu_rounded),

                tooltip: 'PDF Listesi',

                onPressed: () => Scaffold.of(ctx).openDrawer(),
              ),
            ),

          ...?actions,
        ],
      ),

      drawer: drawer,

      body: child is _MaddeAraSekmesi || child is _StandartRehberiSekmesi
          ? child
          : ListView(padding: const EdgeInsets.all(16), children: [child]),
    );
  }
}

// Hesaplamalar Sekmesi (artÄ±k kullanÄ±lmÄ±yor, ileride referans iÃ§in)

class _HesaplamalarSekmesi extends StatelessWidget {
  const _HesaplamalarSekmesi({required this.onStandartSecildi});

  final VoidCallback onStandartSecildi;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 24),

      children: [
        const Text(
          'Ne yapmak istersiniz?',

          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
        ),

        const SizedBox(height: 6),

        const Text(
          'Bir araç seçin',

          style: TextStyle(fontSize: 14, color: Colors.grey),
        ),

        const SizedBox(height: 24),

        _MenuKarti(
          icon: Icons.library_books_rounded,

          renk: kPrimary,

          baslik: 'Standart İnceleme',

          aciklama:
              'İş koluna ve maddeye göre ilgili standartları bulun, içerik ve kapsam bilgisine ulaşın.',

          onTap: onStandartSecildi,
        ),

        const SizedBox(height: 12),

        _MenuKarti(
          icon: Icons.propane_tank_rounded,

          renk: const Color(0xFF7C3AED),

          baslik: 'Basınçlı Kap Kontrolü',

          aciklama:
              'TS EN 13445 — İşletme basıncına göre minimum et kalınlığı hesabı.',

          onTap: () => Navigator.push(
            context,

            MaterialPageRoute(
              builder: (_) => const _HesapSayfasi(
                baslik: 'Basınçlı Kap Kontrolü',

                child: _BasincliKapHesapKarti(),
              ),
            ),
          ),
        ),

        const SizedBox(height: 12),

        _MenuKarti(
          icon: Icons.link_rounded,

          renk: kGreen,

          baslik: 'Zincir Dayanım Kontrolü',

          aciklama:
              'TS EN 818-2 — Grade seçimine göre tek bacak WLL ve aşınma/incelme ıskarta kriteri.',

          onTap: () => Navigator.push(
            context,

            MaterialPageRoute(
              builder: (_) => const _HesapSayfasi(
                baslik: 'Zincir Dayanım Kontrolü',

                child: _ZincirHesapKarti(),
              ),
            ),
          ),
        ),

        const SizedBox(height: 12),

        _MenuKarti(
          icon: Icons.cable_rounded,

          renk: const Color(0xFF0284C7),

          baslik: 'Halat Dayanım Kontrolü',

          aciklama:
              'TS EN 12385-4 — Konstrüksiyon, öz tipi ve mukavemet sınıfına göre WLL hesabı ve ıskarta kriterleri.',

          onTap: () => Navigator.push(
            context,

            MaterialPageRoute(
              builder: (_) => const _HesapSayfasi(
                baslik: 'Halat Dayanım Hesabı',

                child: _HalatHesapKarti(),
              ),
            ),
          ),
        ),

        const SizedBox(height: 12),

        _MenuKarti(
          icon: Icons.warehouse_rounded,

          renk: const Color(0xFF0369A1),

          baslik: 'Endüstriyel Raf Kontrolü',

          aciklama:
              'TS EN 15620 — Kolon düşeylik sapması, yerel eğrilik ve kiriş seviye farkı tolerans kontrolü.',

          onTap: () => Navigator.push(
            context,

            MaterialPageRoute(
              builder: (_) => const _HesapSayfasi(
                baslik: 'Endüstriyel Raf Kontrolü',

                child: _RafKontrolKarti(),
              ),
            ),
          ),
        ),

        const SizedBox(height: 12),

        _MenuKarti(
          icon: Icons.forklift,

          renk: const Color(0xFFEA580C),

          baslik: 'Forklift Denge Kontrolü',

          aciklama:
              'ISO 22915-2 / FEM 4.004 — Yük merkezi sapmasına göre kapasite düşümü, devrilme momenti ve arka aks kalkma kontrolu (1–100 t).',

          onTap: () => Navigator.push(
            context,

            MaterialPageRoute(
              builder: (_) => const _HesapSayfasi(
                baslik: 'Forklift Denge Kontrolü',

                child: _ForkliftDengeKarti(),
              ),
            ),
          ),
        ),

        const SizedBox(height: 12),

        _MenuKarti(
          icon: Icons.hardware_rounded,

          renk: const Color(0xFF0891B2),

          baslik: 'Çatal Kol Hesabı',

          aciklama:
              'ISO 2330:2002 — Yük merkezine göre kapasite düşümü, topuk eğilme gerilmesi ve aşınma limit kontrolü.',

          onTap: () => Navigator.push(
            context,

            MaterialPageRoute(
              builder: (_) => const _HesapSayfasi(
                baslik: 'Çatal Kol Hesabı',

                child: _CatalKolHesapKarti(),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _MenuKarti extends StatelessWidget {
  const _MenuKarti({
    required this.icon,

    required this.renk,

    required this.baslik,

    required this.aciklama,

    required this.onTap,
  });

  final IconData icon;

  final Color renk;

  final String baslik;

  final String aciklama;

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),

        side: BorderSide(color: renk.withOpacity(0.2)),
      ),

      child: InkWell(
        borderRadius: BorderRadius.circular(16),

        onTap: onTap,

        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(14),

                decoration: BoxDecoration(
                  color: renk.withOpacity(0.12),

                  borderRadius: BorderRadius.circular(14),
                ),

                child: Icon(icon, color: renk, size: 28),
              ),

              const SizedBox(width: 16),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Text(
                      baslik,

                      style: const TextStyle(
                        fontSize: 15,

                        fontWeight: FontWeight.w700,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      aciklama,

                      style: TextStyle(
                        fontSize: 12,

                        color: Colors.grey[600],

                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 8),

              Icon(Icons.chevron_right_rounded, color: Colors.grey[400]),
            ],
          ),
        ),
      ),
    );
  }
}

class _HesapSayfasi extends StatelessWidget {
  const _HesapSayfasi({required this.baslik, required this.child});

  final String baslik;

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(baslik)),

      body: ListView(padding: const EdgeInsets.all(16), children: [child]),
    );
  }
}

class _BasincliKapHesapKarti extends StatefulWidget {
  const _BasincliKapHesapKarti();

  @override
  State<_BasincliKapHesapKarti> createState() => _BasincliKapHesapKartiState();
}

class _BasincliKapHesapKartiState extends State<_BasincliKapHesapKarti> {
  // Malzeme tablosu: ad â†’ izin verilen gerilme f (N/mm²) â€” TS EN 13445-3 Tablo 6.1 (200Â°C)

  static const Map<String, double> _malzemeler = {
    'P265GH (1.0425)': 170.0,

    'P295GH (1.0481)': 196.0,

    'P355GH (1.0473)': 223.0,

    '16Mo3  (1.5415)': 196.0,

    '13CrMo4-5 (1.7335)': 196.0,

    '304L / X2CrNi18-9': 115.0,

    '316L / X2CrNiMo17-12-2': 120.0,
  };

  // Malzeme aÃ§Ä±klamalarÄ±

  static const Map<String, String> _malzemeAciklamalar = {
    'P265GH (1.0425)':
        'Basınçlı kaplarda genel amaçlı yapı çeliği. Kazan ve ısı eşanjörü gövdeleri.',

    'P295GH (1.0481)':
        'Yüksek sıcaklık uygulamaları için çelik. Boru ve kap imalatı.',

    'P355GH (1.0473)':
        'Yüksek mukavemetli basınçlı kap çeliği. Yüksek basınçlı kazan ve reaktörler.',

    '16Mo3  (1.5415)':
        'Molibden alaşımlı çelik. 530°C\'ye kadar sürünme dayanımı. Buhar kazanları.',

    '13CrMo4-5 (1.7335)':
        'Krom-molibden alaşımlı çelik. Yüksek sıcaklık ve hidrojen ortamları.',

    '304L / X2CrNi18-9':
        'Paslanmaz çelik (düşük C). Gıda, kimya ve farmasötik basınçlı kaplar.',

    '316L / X2CrNiMo17-12-2':
        'Mo içerikli paslanmaz çelik. Klorür ve asit ortamları, deniz suyu uygulamaları.',
  };

  // Kaynak faktÃ¶rÃ¼ z

  static const Map<String, double> _kaynakFaktorleri = {
    'z = 1,0  (Tam muayene)': 1.0,

    'z = 0,85 (Kısmi muayene)': 0.85,

    'z = 0,70 (Muayenesiz)': 0.70,
  };

  // Kaynak faktÃ¶rÃ¼ aÃ§Ä±klamalarÄ±

  static const Map<String, String> _kaynakAciklamalar = {
    'z = 1,0  (Tam muayene)':
        'Tüm kaynak dikişleri %100 tahribatsız muayeneye (UT/RT) tabidir. En yüksek güvenlik seviyesi. PED Kategori III–IV kaplar için zorunludur.',

    'z = 0,85 (Kısmi muayene)':
        'Kaynak dikişlerinin en az %10\'u tahribatsız muayene ile kontrol edilir. Orta risk seviyeli kaplar için standart uygulama. PED Kategori I–II kaplarında yaygın kullanım.',

    'z = 0,70 (Muayenesiz)':
        'Kaynak dikişlerine tahribatsız muayene uygulanmaz, yalnızca görsel kontrol yapılır. Düşük basınç ve düşük risk sınıfı uygulamalar için kullanılabilir. Et kalınlığı daha fazla çıkar.',
  };

  // HazÄ±r kapasite â†’ standart dÄ±ÅŸ Ã§ap (EN 10220 / Ã¼retici standardÄ±)

  static const Map<String, double> _kapasiteCaplari = {
    '40 lt  → 323 mm': 323,

    '50 lt  → 323 mm': 323,

    '100 lt → 323 mm': 323,

    '200 lt → 450 mm': 450,

    '300 lt → 450 mm': 450,

    '500 lt → 600 mm': 600,

    '1000 lt → 850 mm': 850,

    '1500 lt → 1000 mm': 1000,
    '2000 lt → 1200 mm': 1200,
    '3000 lt → 1200 mm': 1200,
  };

  final _formKey = GlobalKey<FormState>();

  final _pCtrl = TextEditingController();

  final _dCtrl = TextEditingController();

  final _cevreCtrl = TextEditingController();

  final _tImalatCtrl = TextEditingController();

  final _tOlculenCtrl = TextEditingController();

  String _secilenMalzeme = 'P265GH (1.0425)';

  String _secilenKaynak = 'z = 0,85 (Kısmi muayene)';

  String? _secilenKapasite;

  double? _tMin;

  String? _hata;

  double _eNMutlakMin(double d) {
    if (d <= 200) return 2.5;

    if (d <= 500) return 3.5;

    return 5.0;
  }

  void _cevredenCapHesapla(String deger) {
    final cevre = double.tryParse(deger);

    setState(() {
      if (cevre != null && cevre > 0) {
        final cap = cevre / math.pi;

        _dCtrl.text = cap.toStringAsFixed(1);

        _secilenKapasite = null;
      }
    });
  }

  @override
  void dispose() {
    _pCtrl.dispose();

    _dCtrl.dispose();

    _cevreCtrl.dispose();

    _tImalatCtrl.dispose();

    _tOlculenCtrl.dispose();

    super.dispose();
  }

  void _hesapla() {
    if (!_formKey.currentState!.validate()) return;

    final pBar = double.parse(_pCtrl.text);

    final pNmm = pBar / 10; // bar â†’ N/mm²

    final d = double.parse(_dCtrl.text);

    final f = _malzemeler[_secilenMalzeme]!; // N/mm²

    final z = _kaynakFaktorleri[_secilenKaynak]!;

    final r = d / 2; // mm

    // TS EN 13445-3 Md. 7.4.2 â€” silindirik gÃ¶vde iÃ§ basÄ±nÃ§

    // t_min = PÂ·R / (f·z âˆ’ 0,5Â·P)

    final fz = f * z;

    final payda = fz - 0.5 * pNmm;

    if (payda <= 0) {
      setState(() {
        _tMin = null;

        _hata = 'f·z − 0,5·P ≤ 0: Basınç malzeme sınırını aşıyor.';
      });

      return;
    }

    final tMin = (pNmm * r) / payda;

    setState(() {
      _tMin = tMin;

      _hata = null;
    });
  }

  String? _sayiDogrula(String? v) {
    if (v == null || v.trim().isEmpty) return 'Zorunlu alan';

    if (double.tryParse(v) == null) return 'Geçerli sayı girin';

    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),

        child: Form(
          key: _formKey,

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              const _HesapUyariBandi(),

              // BaÅŸlÄ±k
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),

                    decoration: BoxDecoration(
                      color: kPrimary.withOpacity(0.1),

                      borderRadius: BorderRadius.circular(10),
                    ),

                    child: const Icon(
                      Icons.propane_tank_rounded,

                      color: kPrimary,

                      size: 24,
                    ),
                  ),

                  const SizedBox(width: 12),

                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        Text(
                          'Basınçlı Kap Et Kalınlığı',

                          style: TextStyle(
                            fontSize: 16,

                            fontWeight: FontWeight.w700,
                          ),
                        ),

                        Text(
                          'TS EN 13445-3 Md. 7.4.2 — Silindirik gövde, iç basınç',

                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 14),

              // Standart bilgi kutusu
              Container(
                width: double.infinity,

                padding: const EdgeInsets.symmetric(
                  horizontal: 14,

                  vertical: 10,
                ),

                decoration: BoxDecoration(
                  color: kPrimary.withOpacity(0.06),

                  borderRadius: BorderRadius.circular(10),

                  border: Border.all(color: kPrimary.withOpacity(0.18)),
                ),

                child: const Text(
                  't = P · R / (f · z − 0,5 · P)\n\n'
                  'P : Tasarım basıncı (N/mm²) R : Dış yarıçap (mm)\n'
                  'f : İzin verilen gerilme (N/mm²)  z : Kaynak faktörü',

                  style: TextStyle(
                    fontFamily: 'monospace',

                    fontSize: 10,

                    color: kPrimaryDk,

                    height: 1.6,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Malzeme seÃ§imi
              DropdownButtonFormField<String>(
                value: _secilenMalzeme,

                isExpanded: true,

                decoration: InputDecoration(
                  labelText: 'Malzeme',

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),

                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 14,

                    vertical: 12,
                  ),
                ),

                items: _malzemeler.keys
                    .map(
                      (m) => DropdownMenuItem(
                        value: m,

                        child: Text(
                          '$m  —  f = ${_malzemeler[m]!.toInt()} N/mm²',

                          style: const TextStyle(fontSize: 13),
                        ),
                      ),
                    )
                    .toList(),

                onChanged: (v) => setState(() => _secilenMalzeme = v!),
              ),

              // SeÃ§ilen malzeme aÃ§Ä±klamasÄ±
              Container(
                width: double.infinity,

                padding: const EdgeInsets.symmetric(
                  horizontal: 12,

                  vertical: 8,
                ),

                decoration: BoxDecoration(
                  color: kPrimary.withOpacity(0.06),

                  borderRadius: BorderRadius.circular(8),
                ),

                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Icon(
                      Icons.info_outline_rounded,

                      size: 14,

                      color: kPrimary.withOpacity(0.7),
                    ),

                    const SizedBox(width: 6),

                    Expanded(
                      child: Text(
                        _malzemeAciklamalar[_secilenMalzeme]!,

                        style: TextStyle(
                          fontSize: 12,

                          color: Colors.grey[700],

                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              // Kaynak faktÃ¶rÃ¼
              DropdownButtonFormField<String>(
                value: _secilenKaynak,

                decoration: InputDecoration(
                  labelText: 'Kaynak Faktörü  z',

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),

                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 14,

                    vertical: 12,
                  ),
                ),

                items: _kaynakFaktorleri.keys
                    .map((k) => DropdownMenuItem(value: k, child: Text(k)))
                    .toList(),

                onChanged: (v) => setState(() => _secilenKaynak = v!),
              ),

              // SeÃ§ilen kaynak faktÃ¶rÃ¼ aÃ§Ä±klamasÄ±
              Container(
                width: double.infinity,

                padding: const EdgeInsets.symmetric(
                  horizontal: 12,

                  vertical: 8,
                ),

                decoration: BoxDecoration(
                  color: kPrimary.withOpacity(0.06),

                  borderRadius: BorderRadius.circular(8),
                ),

                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Icon(
                      Icons.info_outline_rounded,

                      size: 14,

                      color: kPrimary.withOpacity(0.7),
                    ),

                    const SizedBox(width: 6),

                    Expanded(
                      child: Text(
                        _kaynakAciklamalar[_secilenKaynak]!,

                        style: TextStyle(
                          fontSize: 12,

                          color: Colors.grey[700],

                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 14),

              // HazÄ±r kapasite seÃ§imi
              DropdownButtonFormField<String>(
                value: _secilenKapasite,

                isExpanded: true,

                decoration: InputDecoration(
                  labelText: 'Hazır Kapasite (isteğe bağlı)',

                  hintText: 'Kapasiteye göre çap seç',

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),

                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 14,

                    vertical: 12,
                  ),

                  suffixIcon: _secilenKapasite != null
                      ? IconButton(
                          icon: const Icon(Icons.clear, size: 18),

                          onPressed: () => setState(() {
                            _secilenKapasite = null;
                          }),
                        )
                      : null,
                ),

                items: _kapasiteCaplari.keys
                    .map(
                      (k) => DropdownMenuItem(
                        value: k,

                        child: Text(k, style: const TextStyle(fontSize: 13)),
                      ),
                    )
                    .toList(),

                onChanged: (v) {
                  if (v == null) return;

                  setState(() {
                    _secilenKapasite = v;

                    _dCtrl.text = _kapasiteCaplari[v]!.toStringAsFixed(0);

                    _cevreCtrl.clear();
                  });
                },
              ),

              const SizedBox(height: 12),

              // GiriÅŸ alanlarÄ±
              _GirisAlani(
                ctrl: _pCtrl,

                etiket: 'Tasarım Basıncı  P',

                birim: 'bar',

                ipucu: 'örn. 10',

                dogrula: _sayiDogrula,
              ),

              const SizedBox(height: 12),

              _GirisAlani(
                ctrl: _dCtrl,

                etiket: 'Dış Çap  D',

                birim: 'mm',

                ipucu: 'örn. 600',

                dogrula: _sayiDogrula,

                onChanged: (_) => setState(() => _secilenKapasite = null),
              ),

              const SizedBox(height: 12),

              _GirisAlani(
                ctrl: _cevreCtrl,

                etiket: 'Çevre Uzunluğu  C',

                birim: 'mm',

                ipucu: 'örn. 1885 → D = 600 mm',

                onChanged: _cevredenCapHesapla,
              ),

              if (_cevreCtrl.text.isNotEmpty &&
                  double.tryParse(_cevreCtrl.text) != null)
                Padding(
                  padding: const EdgeInsets.only(top: 4, left: 4),

                  child: Text(
                    '→ D = ${(double.parse(_cevreCtrl.text) / math.pi).toStringAsFixed(1)} mm  (C / π)',

                    style: const TextStyle(
                      fontSize: 12,

                      color: kPrimary,

                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

              const SizedBox(height: 12),

              // Denetim Ã¶lÃ§Ã¼m deÄŸerleri
              Container(
                padding: const EdgeInsets.all(12),

                decoration: BoxDecoration(
                  color: const Color(0xFFF0F9FF),

                  borderRadius: BorderRadius.circular(10),

                  border: Border.all(
                    color: const Color(0xFF0EA5E9).withOpacity(0.4),
                  ),
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    const Text(
                      'Denetim Ölçüm Değerleri',

                      style: TextStyle(
                        fontSize: 12,

                        fontWeight: FontWeight.w700,

                        color: Color(0xFF0369A1),
                      ),
                    ),

                    const SizedBox(height: 4),

                    const Text(
                      'ÜST SINIR: t_imalat  |  MEVCUT: t_ölçülen  |  ALT SINIR: t_min (hesaplanan)',

                      style: TextStyle(fontSize: 10, color: Color(0xFF0369A1)),
                    ),

                    const SizedBox(height: 10),

                    Row(
                      children: [
                        Expanded(
                          child: _GirisAlani(
                            ctrl: _tImalatCtrl,

                            etiket: 'İmalat kalınlığı (t_imalat)',

                            birim: 'mm',

                            ipucu: 'örn. 6',

                            onChanged: (_) => setState(() {}),
                          ),
                        ),

                        const SizedBox(width: 10),

                        Expanded(
                          child: _GirisAlani(
                            ctrl: _tOlculenCtrl,

                            etiket: 'Ölçülen kalınlık (t_ölç)',

                            birim: 'mm',

                            ipucu: 'örn. 4.8',

                            onChanged: (_) => setState(() {}),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 4),

                    Text(
                      't_imalat: Tasarım/imalat kalınlığı — üst referans\n'
                      't_ölçülen: Mevcut durum ölçümü — hesaplanan t_min ile karşılaştırılır',

                      style: TextStyle(
                        fontSize: 11,

                        color: Colors.grey[600],

                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Hesapla Butonu
              SizedBox(
                width: double.infinity,

                child: FilledButton.icon(
                  icon: const Icon(Icons.calculate_rounded),

                  label: const Text('Hesapla'),

                  style: FilledButton.styleFrom(
                    backgroundColor: kPrimary,

                    padding: const EdgeInsets.symmetric(vertical: 14),

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),

                  onPressed: _hesapla,
                ),
              ),

              // Hata
              if (_hata != null) ...[
                const SizedBox(height: 16),

                Container(
                  width: double.infinity,

                  padding: const EdgeInsets.all(12),

                  decoration: BoxDecoration(
                    color: kRed.withOpacity(0.1),

                    borderRadius: BorderRadius.circular(10),
                  ),

                  child: Text(
                    _hata!,

                    style: const TextStyle(color: kRed),

                    textAlign: TextAlign.center,
                  ),
                ),
              ],

              if (_tMin != null) ...[
                const SizedBox(height: 16),

                Builder(
                  builder: (context) {
                    final d = double.tryParse(_dCtrl.text) ?? 0.0;

                    final mutlakMin = _eNMutlakMin(d);

                    final tMin = _tMin!;

                    final tImalat = double.tryParse(_tImalatCtrl.text);

                    final tOlculen = double.tryParse(_tOlculenCtrl.text);

                    final mutlakAsildi = tMin < mutlakMin;

                    // Denetim durum analizi

                    final olculenVarMi = tOlculen != null;

                    final imalatVarMi = tImalat != null;

                    // Denetim kriteri: hesaplanan tMin (basınç formülünden)
                    // mutlakMin = imalat/tasarım minimumu, hizmet dışı kriteri değil
                    final guvenliMi = olculenVarMi && tOlculen > tMin;

                    final kritikMi = olculenVarMi && tOlculen <= tMin;

                    // Ek uyarı: basınç limitinin üzerinde ama imalat minimumunun altında
                    final imalatMinUyariMi =
                        olculenVarMi &&
                        tOlculen > tMin &&
                        tOlculen <= mutlakMin;

                    final kalanMarj = olculenVarMi ? tOlculen - tMin : null;

                    final asinmaOrani =
                        (olculenVarMi && imalatVarMi && tImalat > tMin)
                        ? ((tImalat - tOlculen) / (tImalat - tMin) * 100).clamp(
                            0.0,
                            100.0,
                          )
                        : null;

                    return Column(
                      children: [
                        // Ana sonuÃ§ kutusu
                        Container(
                          width: double.infinity,

                          padding: const EdgeInsets.all(16),

                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFF4F46E5), Color(0xFF6366F1)],
                            ),

                            borderRadius: BorderRadius.circular(12),
                          ),

                          child: Column(
                            children: [
                              const Text(
                                'HESAPLAMA SONUCU',

                                style: TextStyle(
                                  color: Colors.white70,

                                  fontSize: 11,

                                  fontWeight: FontWeight.w600,

                                  letterSpacing: 1.2,
                                ),
                              ),

                              const SizedBox(height: 12),

                              if (imalatVarMi)
                                _SonucKutusu(
                                  etiket: 'ÜST SINIR — İmalat kalınlığı',

                                  deger: '${tImalat!.toStringAsFixed(2)} mm',
                                ),

                              if (imalatVarMi) const SizedBox(height: 6),

                              if (olculenVarMi)
                                _SonucKutusu(
                                  etiket: 'MEVCUT DURUM — Ölçülen kalınlık',

                                  deger: '${tOlculen!.toStringAsFixed(2)} mm',
                                ),

                              if (olculenVarMi) const SizedBox(height: 6),

                              _SonucKutusu(
                                etiket: 'ALT SINIR — t_min (patlama limiti)',

                                deger: '${tMin.toStringAsFixed(2)} mm',
                              ),

                              const SizedBox(height: 6),

                              _SonucKutusu(
                                etiket: 'Mutlak min. (EN 13445-3 §7.4.2)',

                                deger:
                                    '${math.max(tMin, mutlakMin).toStringAsFixed(2)} mm',
                              ),

                              if (kalanMarj != null) ...[
                                const SizedBox(height: 6),

                                _SonucKutusu(
                                  etiket: 'Kalan güvenlik marjı',

                                  deger: '${kalanMarj.toStringAsFixed(2)} mm',
                                ),
                              ],
                            ],
                          ),
                        ),

                        const SizedBox(height: 8),

                        // AÅŸÄ±nma ilerleme Ã§ubuÄŸu
                        if (olculenVarMi && imalatVarMi && asinmaOrani != null)
                          Container(
                            width: double.infinity,

                            padding: const EdgeInsets.all(12),

                            decoration: BoxDecoration(
                              color: Colors.white,

                              borderRadius: BorderRadius.circular(10),

                              border: Border.all(
                                color: Colors.grey.withOpacity(0.3),
                              ),
                            ),

                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,

                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,

                                  children: [
                                    const Text(
                                      'Aşınma İlerlemesi',

                                      style: TextStyle(
                                        fontSize: 12,

                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),

                                    Text(
                                      '%${asinmaOrani.toStringAsFixed(1)}',

                                      style: TextStyle(
                                        fontSize: 12,

                                        fontWeight: FontWeight.w700,

                                        color: asinmaOrani < 50
                                            ? const Color(0xFF16A34A)
                                            : asinmaOrani < 80
                                            ? const Color(0xFFD97706)
                                            : kRed,
                                      ),
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 6),

                                ClipRRect(
                                  borderRadius: BorderRadius.circular(4),

                                  child: LinearProgressIndicator(
                                    value: asinmaOrani / 100,

                                    minHeight: 10,

                                    backgroundColor: Colors.grey[200],

                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      asinmaOrani < 50
                                          ? const Color(0xFF22C55E)
                                          : asinmaOrani < 80
                                          ? const Color(0xFFF59E0B)
                                          : kRed,
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 6),

                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,

                                  children: [
                                    Text(
                                      'İmalat (${tImalat.toStringAsFixed(1)}mm)',

                                      style: const TextStyle(
                                        fontSize: 10,
                                        color: Colors.grey,
                                      ),
                                    ),

                                    Text(
                                      'Limit (${math.max(tMin, mutlakMin).toStringAsFixed(1)}mm)',

                                      style: const TextStyle(
                                        fontSize: 10,
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),

                        if (olculenVarMi && imalatVarMi)
                          const SizedBox(height: 8),

                        // Denetim kararÄ±
                        if (olculenVarMi)
                          Container(
                            width: double.infinity,

                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,

                              vertical: 10,
                            ),

                            decoration: BoxDecoration(
                              color: kritikMi
                                  ? kRed.withOpacity(0.08)
                                  : const Color(0xFFF0FDF4),

                              borderRadius: BorderRadius.circular(10),

                              border: Border.all(
                                color: kritikMi
                                    ? kRed.withOpacity(0.4)
                                    : const Color(0xFF22C55E).withOpacity(0.4),
                              ),
                            ),

                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,

                              children: [
                                Icon(
                                  kritikMi
                                      ? Icons.warning_amber_rounded
                                      : Icons.check_circle_outline_rounded,

                                  size: 16,

                                  color: kritikMi
                                      ? kRed
                                      : const Color(0xFF16A34A),
                                ),

                                const SizedBox(width: 8),

                                Expanded(
                                  child: Text(
                                    kritikMi
                                        ? 'DENETİM KARARI: Ölçülen kalınlık (${tOlculen.toStringAsFixed(2)} mm) '
                                              'hesaplanan basınç limitinin (${tMin.toStringAsFixed(2)} mm) '
                                              'altında — KULLANIM DIŞI BIRAKILMALI! (EN 13445-3 §10 / PED 2014/68/EU)'
                                        : imalatMinUyariMi
                                        ? 'DENETİM KARARI: Ölçülen kalınlık (${tOlculen.toStringAsFixed(2)} mm) '
                                              'basınç limitinin (${tMin.toStringAsFixed(2)} mm) üzerinde — GÜVENLİ. '
                                              'Ancak imalat minimumunun (${mutlakMin.toStringAsFixed(2)} mm) altında — yakın takip! '
                                              '(EN 13445-3 §7.4.2)'
                                        : 'DENETİM KARARI: Ölçülen kalınlık (${tOlculen.toStringAsFixed(2)} mm) '
                                              'hesaplanan limite (${tMin.toStringAsFixed(2)} mm) göre '
                                              '${kalanMarj!.toStringAsFixed(2)} mm marjla GÜVENLİ. '
                                              '(EN 13445-3 §10 / PED 2014/68/EU)',

                                    style: TextStyle(
                                      fontSize: 12,

                                      fontWeight: FontWeight.w600,

                                      color: kritikMi
                                          ? kRed
                                          : const Color(0xFF166534),

                                      height: 1.4,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                        if (!olculenVarMi)
                          Container(
                            width: double.infinity,

                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 10,
                            ),

                            decoration: BoxDecoration(
                              color: mutlakAsildi
                                  ? kRed.withOpacity(0.08)
                                  : const Color(0xFFF0FDF4),

                              borderRadius: BorderRadius.circular(10),

                              border: Border.all(
                                color: mutlakAsildi
                                    ? kRed.withOpacity(0.4)
                                    : const Color(0xFF22C55E).withOpacity(0.4),
                              ),
                            ),

                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,

                              children: [
                                Icon(
                                  mutlakAsildi
                                      ? Icons.warning_amber_rounded
                                      : Icons.info_outline_rounded,

                                  size: 16,

                                  color: mutlakAsildi
                                      ? kRed
                                      : const Color(0xFF0369A1),
                                ),

                                const SizedBox(width: 8),

                                Expanded(
                                  child: Text(
                                    'EN 13445-3 §7.4.2 — D=${d.toStringAsFixed(0)} mm için '
                                    'hesaplanan t_min = ${tMin.toStringAsFixed(2)} mm, '
                                    'mutlak min. = ${mutlakMin.toStringAsFixed(1)} mm. '
                                    'Karşılaştırma için ölçülen kalınlığı girin.',

                                    style: TextStyle(
                                      fontSize: 12,

                                      color: mutlakAsildi
                                          ? kRed
                                          : const Color(0xFF0369A1),

                                      height: 1.4,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                        const SizedBox(height: 8),

                        // Bilgi notu
                        Container(
                          width: double.infinity,

                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,

                            vertical: 10,
                          ),

                          decoration: BoxDecoration(
                            color: const Color(0xFFFFFBEB),

                            borderRadius: BorderRadius.circular(10),

                            border: Border.all(
                              color: const Color(0xFFF59E0B).withOpacity(0.5),
                            ),
                          ),

                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              const Icon(
                                Icons.info_outline_rounded,

                                size: 16,

                                color: Color(0xFFD97706),
                              ),

                              const SizedBox(width: 8),

                              Expanded(
                                child: RichText(
                                  text: TextSpan(
                                    style: const TextStyle(
                                      fontSize: 12,

                                      color: Color(0xFF78350F),

                                      height: 1.5,
                                    ),

                                    children: [
                                      const TextSpan(
                                        text: 'Kullanılan değerler  ',

                                        style: TextStyle(
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),

                                      const TextSpan(text: '(TS EN 13445-3)\n'),

                                      TextSpan(
                                        text: '• Malzeme: $_secilenMalzeme\n',
                                      ),

                                      TextSpan(
                                        text:
                                            '• f = ${_malzemeler[_secilenMalzeme]!.toInt()} N/mm²  '
                                            '| z = ${_kaynakFaktorleri[_secilenKaynak]!}  '
                                            '| f·z = ${(_malzemeler[_secilenMalzeme]! * _kaynakFaktorleri[_secilenKaynak]!).toStringAsFixed(1)} N/mm²\n',
                                      ),

                                      const TextSpan(
                                        text:
                                            '• t_min: Teorik patlama limiti — ölçülen bu değerin üzerinde olmalı.',

                                        style: TextStyle(
                                          fontStyle: FontStyle.italic,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

// Zincir WLL Hesap Karti (TS EN 818)

class _ZincirHesapKarti extends StatefulWidget {
  const _ZincirHesapKarti();

  @override
  State<_ZincirHesapKarti> createState() => _ZincirHesapKartiState();
}

class _ZincirHesapKartiState extends State<_ZincirHesapKarti> {
  // WLL katsayÄ±larÄ± (kg/mmÂ²) â€” TS EN 818-2

  static const Map<String, double> _gradeler = {
    'G8 (Sınıf 8)': 31.5,

    'G10 (Sınıf 10)': 40.0,

    'G12 (Sınıf 12)': 50.0,
  };

  // KullanÄ±m alanÄ± aÃ§Ä±klamalarÄ±

  static const Map<String, String> _gradeAciklamalar = {
    'G8 (Sınıf 8)':
        'Genel endüstriyel kaldırma ve bağlama işlemleri. İmalat tesisleri, depo ve lojistik operasyonlarında yaygın kullanım.',

    'G10 (Sınıf 10)':
        'Ağır kaldırma işlemleri. İnşaat, madencilik ve ağır sanayi uygulamaları. G8\'e göre yaklaşık %27 daha yüksek taşıma kapasitesi.',

    'G12 (Sınıf 12)':
        'Yüksek performanslı özel uygulamalar. Offshore, denizcilik ve uzay tasarrufu gerektiren kritik kaldırma operasyonları. En yüksek kapasite/ağırlık oranı.',
  };

  // ISO 1704 / IACS UR W7 Ã§apa zinciri katsayÄ±larÄ± (C, MBL kN = C Ã— dÂ² Ã— (44 âˆ’ 0.08d))

  static const Map<String, double> _capaGradeler = {
    'U1 — ISO 1704 (Çapa Zinciri)': 0.0223,

    'U2 — ISO 1704 (Çapa Zinciri)': 0.0274,

    'U3 — ISO 1704 (Çapa Zinciri)': 0.0320,
  };

  static const Map<String, String> _capaGradeAciklamalar = {
    'U1 — ISO 1704 (Çapa Zinciri)':
        'Düşük mukavemetli çapa zinciri. Küçük tekneler, yelkenli yatlar ve hafif demirleme koşulları. Stud-link (ırgatçılı) ve açık halka tipte üretilir.',

    'U2 — ISO 1704 (Çapa Zinciri)':
        'Standart gemi çapa zinciri. Ticari gemiler, balıkçı tekneleri ve orta boy yatlar. En yaygın kullanılan sınıf. U1\'e göre ~%23 daha yüksek MBL.',

    'U3 — ISO 1704 (Çapa Zinciri)':
        'Yüksek mukavemetli çapa zinciri. Büyük ticari gemiler, açık deniz tesisleri ve şiddetli demirleme koşulları. U2\'ye göre ~%17 daha yüksek MBL.',
  };

  final _formKey = GlobalKey<FormState>();

  final _dCtrl = TextEditingController();

  final _olcumCtrl = TextEditingController();

  String _secilenGrade = 'G8 (Sınıf 8)';

  bool _isCapaGrade = false;

  double? _wll;

  double? _kopmaYuku;

  double? _iskartaCopu;

  double? _olcumDegeri;

  @override
  void dispose() {
    _dCtrl.dispose();

    _olcumCtrl.dispose();

    super.dispose();
  }

  void _hesapla() {
    if (!_formKey.currentState!.validate()) return;

    final d = double.parse(_dCtrl.text);

    final isCapa = _capaGradeler.containsKey(_secilenGrade);

    final olcumStr = _olcumCtrl.text.trim();

    double wll, kopma;

    if (isCapa) {
      // IACS UR W7 / ISO 1704: MBL (kN) = C Ã— dÂ² Ã— (44 âˆ’ 0.08Ã—d), SF = 3

      final C = _capaGradeler[_secilenGrade]!;

      final mblKN = C * d * d * (44.0 - 0.08 * d);

      final mblKg = mblKN * 1000.0 / 9.81;

      kopma = mblKg;

      wll = mblKg / 4.0;
    } else {
      // TS EN 818-2: WLL = k Ã— dÂ², SF = 4

      final k = _gradeler[_secilenGrade]!;

      wll = k * d * d;

      kopma = wll * 4.0;
    }

    setState(() {
      _isCapaGrade = isCapa;

      _wll = wll;

      _kopmaYuku = kopma;

      // ISO 1704 / IACS UR W7: %12 aÅŸÄ±nma â†’ dÃ—0.88

      // TS EN 818-6 Md. 5.3 : %10 aÅŸÄ±nma â†’ dÃ—0.90

      _iskartaCopu = isCapa ? d * 0.88 : d * 0.9;

      _olcumDegeri = olcumStr.isEmpty ? null : double.tryParse(olcumStr);
    });
  }

  String? _sayiDogrula(String? v) {
    if (v == null || v.trim().isEmpty) return 'Zorunlu alan';

    if (double.tryParse(v) == null) return 'Geçerli sayı girin';

    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),

        child: Form(
          key: _formKey,

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              const _HesapUyariBandi(),

              // BaÅŸlÄ±k
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),

                    decoration: BoxDecoration(
                      color: kGreen.withOpacity(0.12),

                      borderRadius: BorderRadius.circular(10),
                    ),

                    child: const Icon(
                      Icons.link_rounded,

                      color: kGreen,

                      size: 24,
                    ),
                  ),

                  const SizedBox(width: 12),

                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        Text(
                          'Zincir Çalışma Yük Limiti',

                          style: TextStyle(
                            fontSize: 16,

                            fontWeight: FontWeight.w700,
                          ),
                        ),

                        Text(
                          'TS EN 818-2 — Tek bacak WLL',

                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // FormÃ¼l (grade tipine gÃ¶re)
              Builder(
                builder: (ctx) {
                  final isCapa = _capaGradeler.containsKey(_secilenGrade);

                  return Container(
                    width: double.infinity,

                    padding: const EdgeInsets.symmetric(
                      vertical: 12,

                      horizontal: 16,
                    ),

                    decoration: BoxDecoration(
                      color: const Color(0xFFF0FFF4),

                      borderRadius: BorderRadius.circular(10),

                      border: Border.all(color: kGreen.withOpacity(0.3)),
                    ),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        Center(
                          child: Text(
                            isCapa
                                ? 'MBL = C × d² × (44 − 0.08×d) WLL = MBL / 4'
                                : 'WLL = k × d² [k = (π/4)·η·σ] F_kopma = 4 × WLL',

                            textAlign: TextAlign.center,

                            style: const TextStyle(
                              fontFamily: 'monospace',

                              fontSize: 10,

                              color: kGreen,

                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),

                        const SizedBox(height: 8),

                        Divider(color: kGreen.withOpacity(0.3), height: 1),

                        const SizedBox(height: 8),

                        DefaultTextStyle(
                          style: const TextStyle(
                            fontSize: 11.5,

                            color: Color(0xFF374151),

                            height: 1.6,
                          ),

                          child: Text(
                            isCapa
                                ? 'C   :  IACS sınıfı katsayısı (kN/mm²) — IACS UR W7\n'
                                      'd   :  Nominal zincir çapı (mm)\n'
                                      'MBL :  Minimum kopma yüku (kN → kg)\n'
                                      'WLL :  Çalışma yük limiti — Güvenlik katsayısı  4 : 1'
                                : 'k   :  Grade katsayısı (kg/mm²) — TS EN 818-2 Tablo 5\n'
                                      'd   :  Nominal halka çapı (mm)\n'
                                      'WLL :  Tek bacak çalışma yük limiti (kg → tonne)\n'
                                      'Güvenlik katsayısı  :  4 : 1  (TS EN 818-4)',

                            style: const TextStyle(
                              fontFamily: 'monospace',

                              fontSize: 10,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),

              const SizedBox(height: 20),

              // Grade seÃ§imi
              DropdownButtonFormField<String>(
                value: _secilenGrade,

                decoration: InputDecoration(
                  labelText: 'Zincir Kalitesi',

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),

                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 14,

                    vertical: 12,
                  ),
                ),

                items: [
                  // â”€â”€ KaldÄ±rma Zincirleri (TS EN 818-2)
                  const DropdownMenuItem<String>(
                    enabled: false,

                    value: '__SEP1__',

                    child: Text(
                      'Kaldırma Zincirleri — TS EN 818-2',

                      style: TextStyle(
                        fontSize: 11,

                        color: Color(0xFF0369A1),

                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),

                  ..._gradeler.keys.map(
                    (g) => DropdownMenuItem(value: g, child: Text(g)),
                  ),

                  // â”€â”€ Ã‡apa Zincirleri (ISO 1704)
                  const DropdownMenuItem<String>(
                    enabled: false,

                    value: '__SEP2__',

                    child: Text(
                      'Çapa Zincirleri — ISO 1704 / IACS UR W7',

                      style: TextStyle(
                        fontSize: 11,

                        color: Color(0xFF0369A1),

                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),

                  ..._capaGradeler.keys.map(
                    (g) => DropdownMenuItem(value: g, child: Text(g)),
                  ),
                ],

                onChanged: (v) {
                  if (v != null) setState(() => _secilenGrade = v);
                },
              ),

              const SizedBox(height: 8),

              // Grade kullanÄ±m aÃ§Ä±klamasÄ±
              Container(
                width: double.infinity,

                padding: const EdgeInsets.symmetric(
                  horizontal: 12,

                  vertical: 10,
                ),

                decoration: BoxDecoration(
                  color: kGreen.withOpacity(0.07),

                  borderRadius: BorderRadius.circular(8),

                  border: Border.all(color: kGreen.withOpacity(0.2)),
                ),

                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Icon(
                      Icons.info_outline_rounded,

                      size: 16,

                      color: kGreen.withOpacity(0.8),
                    ),

                    const SizedBox(width: 8),

                    Expanded(
                      child: Text(
                        _gradeAciklamalar[_secilenGrade] ??
                            _capaGradeAciklamalar[_secilenGrade] ??
                            '',

                        style: TextStyle(
                          fontSize: 12,

                          color: Colors.grey[700],

                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              // Ä°malat toleransÄ± bilgi kutusu (sadece endÃ¼striyel zincirlerde)
              if (!_capaGradeler.containsKey(_secilenGrade)) ...[
                Container(
                  width: double.infinity,

                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,

                    vertical: 10,
                  ),

                  decoration: BoxDecoration(
                    color: const Color(0xFFEFF6FF),

                    borderRadius: BorderRadius.circular(8),

                    border: Border.all(color: const Color(0xFF93C5FD)),
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      const Row(
                        children: [
                          Icon(
                            Icons.straighten_rounded,

                            size: 14,

                            color: Color(0xFF1D4ED8),
                          ),

                          SizedBox(width: 6),

                          Text(
                            'İmalat Toleransları  (TS EN 818-2 Tablo 1)',

                            style: TextStyle(
                              fontSize: 11.5,

                              fontWeight: FontWeight.w700,

                              color: Color(0xFF1D4ED8),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 6),

                      DefaultTextStyle(
                        style: const TextStyle(
                          fontSize: 11.5,

                          color: Color(0xFF1E3A5F),

                          height: 1.6,
                        ),

                        child: const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            Text('• Halka çapı (d)       :  0 / +3 %'),

                            Text('• Bağlantı ağzı iç genişliği  :  ±0,5 mm'),

                            Text('• Halka iç uzunluğu    :  0 / +3 %'),

                            Text(
                              'Not: Ölçüm, halkanın en ince noktasından yapılmalıdır.',

                              style: TextStyle(
                                fontStyle: FontStyle.italic,

                                color: Color(0xFF374151),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ], // end tolerans if

              const SizedBox(height: 12),

              _GirisAlani(
                ctrl: _dCtrl,

                etiket: 'Nominal Çap  d',

                birim: 'mm',

                ipucu: 'örn. 10',

                dogrula: _sayiDogrula,
              ),

              const SizedBox(height: 10),

              _GirisAlani(
                ctrl: _olcumCtrl,

                etiket: 'Ölçülen Çap  (muayene)',

                birim: 'mm',

                ipucu: 'örn. 9,2  —  boş bırakılabilir',

                dogrula: (v) {
                  if (v == null || v.trim().isEmpty) return null;

                  if (double.tryParse(v) == null) return 'Geçerli sayı girin';

                  return null;
                },
              ),

              const SizedBox(height: 20),

              // Hesapla butonu
              SizedBox(
                width: double.infinity,

                child: FilledButton.icon(
                  icon: const Icon(Icons.calculate_rounded),

                  label: const Text('Hesapla'),

                  style: FilledButton.styleFrom(
                    backgroundColor: kGreen,

                    padding: const EdgeInsets.symmetric(vertical: 14),

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),

                  onPressed: _hesapla,
                ),
              ),

              // SonuÃ§
              if (_wll != null) ...[
                const SizedBox(height: 16),

                Container(
                  width: double.infinity,

                  padding: const EdgeInsets.all(16),

                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF16A34A), Color(0xFF22C55E)],
                    ),

                    borderRadius: BorderRadius.circular(12),
                  ),

                  child: Column(
                    children: [
                      const Text(
                        'HESAPLAMA SONUCU',

                        style: TextStyle(
                          color: Colors.white70,

                          fontSize: 11,

                          fontWeight: FontWeight.w600,

                          letterSpacing: 1.2,
                        ),
                      ),

                      const SizedBox(height: 12),

                      _SonucKutusu(
                        etiket: 'WLL (Tek Bacak)',

                        deger: '${(_wll! / 1000).toStringAsFixed(2)} t',
                      ),

                      const SizedBox(height: 10),

                      Text(
                        _isCapaGrade
                            ? 'IACS UR W7 / ISO 1704 — 4:1 emniyet katsayısı\nuygulanarak hesaplanmıştır.'
                            : 'TS EN 818-4 Md. 4.1 gereği 4:1 emniyet katsayısı\nuygulanarak hesaplanmıştır.',

                        textAlign: TextAlign.center,

                        style: const TextStyle(
                          fontSize: 10,

                          color: Colors.white70,

                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),

                if (_iskartaCopu != null) ...[
                  const SizedBox(height: 10),

                  Container(
                    width: double.infinity,

                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,

                      vertical: 10,
                    ),

                    decoration: BoxDecoration(
                      color: const Color(0xFFFFFBEB),

                      borderRadius: BorderRadius.circular(10),

                      border: Border.all(
                        color: const Color(0xFFF59E0B).withOpacity(0.5),
                      ),
                    ),

                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        const Icon(
                          Icons.warning_amber_rounded,

                          size: 16,

                          color: Color(0xFFD97706),
                        ),

                        const SizedBox(width: 8),

                        Expanded(
                          child: RichText(
                            text: TextSpan(
                              style: const TextStyle(
                                fontSize: 12,

                                color: Color(0xFF78350F),

                                height: 1.4,
                              ),

                              children: [
                                const TextSpan(
                                  text: 'Aşınma / İncelme Limiti  ',

                                  style: TextStyle(fontWeight: FontWeight.w700),
                                ),

                                TextSpan(
                                  text: _isCapaGrade
                                      ? '(ISO 1704 / IACS UR W7)\n'
                                      : '(TS EN 818-6 Md. 5.3)\n',
                                ),

                                const TextSpan(text: 'Nominal çapın '),

                                TextSpan(
                                  text: _isCapaGrade
                                      ? '%12\'den fazla '
                                      : '%10\'dan fazla ',

                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),

                                const TextSpan(
                                  text:
                                      'incelmesi → zinciri hizmetten çıkar.\n',
                                ),

                                const TextSpan(
                                  text: 'Minimum kabul edilebilir çap: ',
                                ),

                                TextSpan(
                                  text:
                                      '${_iskartaCopu!.toStringAsFixed(2)} mm',

                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),

                                TextSpan(
                                  text: _isCapaGrade
                                      ? '  (= 0,88 × d)'
                                      : '  (= 0,9 × d)',
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Ã–lÃ§Ã¼m karÅŸÄ±laÅŸtÄ±rma sonucu
                  if (_olcumDegeri != null) ...[
                    const SizedBox(height: 8),

                    Builder(
                      builder: (context) {
                        final d = double.parse(_dCtrl.text);

                        final olcum = _olcumDegeri!;

                        final dMin = _iskartaCopu ?? d * 0.9;

                        final dMaxImalat = d * 1.03;

                        final bool iskarta = olcum < dMin;

                        final bool asindirmis = olcum < d && !iskarta;

                        final renk = iskarta
                            ? const Color(0xFFDC2626)
                            : asindirmis
                            ? const Color(0xFFD97706)
                            : const Color(0xFF16A34A);

                        final bgRenk = iskarta
                            ? const Color(0xFFFEF2F2)
                            : asindirmis
                            ? const Color(0xFFFFFBEB)
                            : const Color(0xFFF0FFF4);

                        final icon = iskarta
                            ? Icons.cancel_rounded
                            : asindirmis
                            ? Icons.warning_amber_rounded
                            : Icons.check_circle_rounded;

                        final durum = iskarta
                            ? 'ISKARTA — Hizmetten çıkar'
                            : asindirmis
                            ? 'KULLANILAB\u0130L\u0130R — Aşınma var, takip et'
                            : 'KABUL — Tolerans içinde';

                        return Container(
                          width: double.infinity,

                          padding: const EdgeInsets.all(12),

                          decoration: BoxDecoration(
                            color: bgRenk,

                            borderRadius: BorderRadius.circular(10),

                            border: Border.all(color: renk.withOpacity(0.4)),
                          ),

                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Row(
                                children: [
                                  Icon(icon, size: 18, color: renk),

                                  const SizedBox(width: 8),

                                  Expanded(
                                    child: Text(
                                      durum,

                                      style: TextStyle(
                                        fontSize: 13,

                                        fontWeight: FontWeight.w700,

                                        color: renk,
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 8),

                              DefaultTextStyle(
                                style: TextStyle(
                                  fontSize: 11.5,

                                  color: Colors.grey[800],

                                  height: 1.6,
                                ),

                                child: Table(
                                  columnWidths: const {
                                    0: FlexColumnWidth(2),

                                    1: FlexColumnWidth(1.5),

                                    2: FlexColumnWidth(1.5),
                                  },

                                  children: [
                                    TableRow(
                                      children: [
                                        const Text(
                                          'Parametre',

                                          style: TextStyle(
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),

                                        const Text(
                                          'Limit (mm)',

                                          style: TextStyle(
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),

                                        const Text(
                                          'Durum',

                                          style: TextStyle(
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ],
                                    ),

                                    TableRow(
                                      children: [
                                        const Text('Nominal çap'),

                                        Text(d.toStringAsFixed(2)),

                                        const Text('—'),
                                      ],
                                    ),

                                    TableRow(
                                      children: [
                                        const Text('İmalat üst (+3%)'),

                                        Text(dMaxImalat.toStringAsFixed(2)),

                                        Text(
                                          olcum <= dMaxImalat ? '✓' : 'Üstünde',

                                          style: TextStyle(
                                            color: olcum <= dMaxImalat
                                                ? const Color(0xFF16A34A)
                                                : const Color(0xFFD97706),

                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ],
                                    ),

                                    TableRow(
                                      children: [
                                        const Text('Iskarta alt (%10)'),

                                        Text(
                                          dMin.toStringAsFixed(2),

                                          style: const TextStyle(
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),

                                        Text(
                                          olcum >= dMin
                                              ? '✓ Kabul'
                                              : '✗ Iskarta',

                                          style: TextStyle(
                                            color: olcum >= dMin
                                                ? const Color(0xFF16A34A)
                                                : const Color(0xFFDC2626),

                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ],
                                    ),

                                    TableRow(
                                      children: [
                                        const Text(
                                          'Ölçülen çap',

                                          style: TextStyle(
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),

                                        Text(
                                          olcum.toStringAsFixed(2),

                                          style: TextStyle(
                                            fontWeight: FontWeight.w700,

                                            color: renk,
                                          ),
                                        ),

                                        Text(
                                          '△ ${(d - olcum).toStringAsFixed(2)} mm',

                                          style: const TextStyle(
                                            color: Color(0xFF6B7280),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ],

                  // Ã‡ok BacaklÄ± Sapan WLL Tablosu (TS EN 818-4)
                  const SizedBox(height: 10),

                  Container(
                    width: double.infinity,

                    padding: const EdgeInsets.all(14),

                    decoration: BoxDecoration(
                      color: kGreen.withOpacity(0.05),

                      borderRadius: BorderRadius.circular(10),

                      border: Border.all(color: kGreen.withOpacity(0.25)),
                    ),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        const Text(
                          'Çok Bacaklı Sapan WLL',

                          style: TextStyle(
                            fontSize: 13,

                            fontWeight: FontWeight.w700,

                            color: kGreen,
                          ),
                        ),

                        const SizedBox(height: 2),

                        Text(
                          'TS EN 818-4 — Tek bacak değerine mod katsayısı uygulanır',

                          style: TextStyle(
                            fontSize: 11,

                            color: Colors.grey[600],
                          ),
                        ),

                        const SizedBox(height: 10),

                        // Tablo baÅŸlÄ±ÄŸÄ±
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 3),

                          child: Row(
                            children: const [
                              Expanded(
                                flex: 3,

                                child: Text(
                                  'Konfigürasyon',

                                  style: TextStyle(
                                    fontSize: 11,

                                    fontWeight: FontWeight.w700,

                                    color: Color(0xFF374151),
                                  ),
                                ),
                              ),

                              Expanded(
                                flex: 2,

                                child: Text(
                                  'Açı',

                                  style: TextStyle(
                                    fontSize: 11,

                                    fontWeight: FontWeight.w700,

                                    color: Color(0xFF374151),
                                  ),

                                  textAlign: TextAlign.center,
                                ),
                              ),

                              Expanded(
                                flex: 2,

                                child: Text(
                                  'Katsayı',

                                  style: TextStyle(
                                    fontSize: 11,

                                    fontWeight: FontWeight.w700,

                                    color: Color(0xFF374151),
                                  ),

                                  textAlign: TextAlign.center,
                                ),
                              ),

                              Expanded(
                                flex: 3,

                                child: Text(
                                  'WLL (t)',

                                  style: TextStyle(
                                    fontSize: 11,

                                    fontWeight: FontWeight.w700,

                                    color: Color(0xFF374151),
                                  ),

                                  textAlign: TextAlign.end,
                                ),
                              ),
                            ],
                          ),
                        ),

                        Divider(color: kGreen.withOpacity(0.3), height: 6),

                        ...[
                          ('1 Bacak', '—', 1.0),

                          ('2 Bacak', '0°', 2.0),

                          ('2 Bacak', '≤ 60°', 1.4),

                          ('2 Bacak', '≤ 90°', 1.0),

                          ('4 Bacak', '≤ 60°', 2.1),

                          ('4 Bacak', '≤ 90°', 1.5),
                        ].map(
                          (r) => Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4),

                            child: Row(
                              children: [
                                Expanded(
                                  flex: 3,

                                  child: Text(
                                    r.$1,

                                    style: const TextStyle(fontSize: 12),
                                  ),
                                ),

                                Expanded(
                                  flex: 2,

                                  child: Text(
                                    r.$2,

                                    textAlign: TextAlign.center,

                                    style: const TextStyle(
                                      fontSize: 12,

                                      color: Color(0xFF6B7280),
                                    ),
                                  ),
                                ),

                                Expanded(
                                  flex: 2,

                                  child: Text(
                                    '× ${r.$3.toStringAsFixed(1)}',

                                    textAlign: TextAlign.center,

                                    style: const TextStyle(
                                      fontSize: 12,

                                      fontFamily: 'monospace',

                                      color: kGreen,

                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),

                                Expanded(
                                  flex: 3,

                                  child: Text(
                                    '${(_wll! * r.$3 / 1000).toStringAsFixed(3)} t',

                                    textAlign: TextAlign.end,

                                    style: const TextStyle(
                                      fontSize: 12,

                                      fontWeight: FontWeight.w700,

                                      color: kGreen,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ],
          ),
        ),
      ),
    );
  }
}

// â”€â”€â”€ Halat WLL Hesap KartÄ± (TS EN 12385-4) â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

class _HalatHesapKarti extends StatefulWidget {
  const _HalatHesapKarti({this.vincModu = false});

  final bool vincModu;

  @override
  State<_HalatHesapKarti> createState() => _HalatHesapKartiState();
}

class _HalatHesapKartiState extends State<_HalatHesapKarti> {
  // K katsayÄ±sÄ± (kN/mm²) â€” TS EN 12385-4 Tablo 1&2, TS EN 12385-10

  // 2160: 1960 Ã— (2160/1960) oranÄ±yla tÃ¼retilmiÅŸtir

  // 8Ã—19: 8 demetli warrington-seale | 35Ã—7: dÃ¶nmez/rotation-resistant

  static const Map<String, double> _kFaktoru = {
    // 6Ã—19 grubu â€” IWRC
    '6x19_IWRC_1570': 0.340,

    '6x19_IWRC_1770': 0.383,

    '6x19_IWRC_1960': 0.424,

    '6x19_IWRC_2160': 0.467,

    // 6Ã—19 grubu â€” FC
    '6x19_FC_1570': 0.318,

    '6x19_FC_1770': 0.359,

    '6x19_FC_1960': 0.396,

    '6x19_FC_2160': 0.436,

    // 6Ã—37 grubu â€” IWRC
    '6x37_IWRC_1570': 0.325,

    '6x37_IWRC_1770': 0.366,

    '6x37_IWRC_1960': 0.406,

    '6x37_IWRC_2160': 0.448,

    // 6Ã—37 grubu â€” FC
    '6x37_FC_1570': 0.304,

    '6x37_FC_1770': 0.342,

    '6x37_FC_1960': 0.379,

    '6x37_FC_2160': 0.418,

    // 8Ã—19 grubu â€” IWRC (8 demetli, yÃ¼ksek yorulma dayanÄ±mÄ±)
    '8x19_IWRC_1570': 0.356,

    '8x19_IWRC_1770': 0.401,

    '8x19_IWRC_1960': 0.444,

    '8x19_IWRC_2160': 0.490,

    // 8Ã—19 grubu â€” FC
    '8x19_FC_1570': 0.333,

    '8x19_FC_1770': 0.375,

    '8x19_FC_1960': 0.415,

    '8x19_FC_2160': 0.457,

    // 35Ã—7 DÃ¶nmez tip â€” yalnÄ±zca IWRC (TS EN 12385-10)
    '35x7_IWRC_1570': 0.285,

    '35x7_IWRC_1770': 0.322,

    '35x7_IWRC_1960': 0.357,

    '35x7_IWRC_2160': 0.393,
  };

  // KÄ±rÄ±k tel Ä±skarta kriteri â€” ISO 4309 / TS EN 13414

  // Adet eÅŸiÄŸi (6d lay uzunluÄŸunda)

  static const Map<String, int> _kirikTelSayisi = {
    '6x19': 12,

    '6x37': 22,

    '8x19': 16,

    '35x7': 6,
  };

  // Ã–lÃ§Ã¼m uzunluÄŸu katsayÄ±sÄ± (lay = k Ã— d)

  static const Map<String, double> _kirikTelLayKatsayisi = {
    '6x19': 6.0,

    '6x37': 6.0,

    '8x19': 6.0,

    '35x7': 6.0,
  };

  // KonstrÃ¼ksiyon bilgi kartlarÄ± â€” muayenede doÄŸru tip tespiti iÃ§in

  static const Map<String, Map<String, String>> _konstruksiyonBilgi = {
    '6x19': {
      'tip': '6 Demetli — Çok Telli  (6×19 grubu)',

      'aciklama':
          'Genel amaçlı kaldırma halatı. Orta esneklik, iyi aşınma dayanımı. '
          'Az sayıda kalın tel; aşınmaya dayanıklı, sert yüzeylere uygun.',

      'kullanim':
          'Vinç halatı, kaldırma sapanı, genel yük taşıma, liman ekipmanı.',

      'makara': 'Min. makara / tambur çapı: ≥ 20 × d',

      'donme':
          'Dönme kuvveti VARDIR — serbest asılı yük döner; '
          'çok makaralı sistem veya döndürme önleyici gerektirir.',

      'donmeDurum': 'uyari',
    },

    '6x37': {
      'tip': '6 Demetli — İnce Telli Esnek  (6×37 grubu)',

      'aciklama':
          'Yüksek esneklik, küçük bükülme yarıçapı. Daha fazla ince tel; '
          'yorulma dayanımı yüksek, aşınma dayanımı 6×19\'a göre düşük.',

      'kullanim':
          'Vinç, kreyn, mobil ekipman, çok makaralı sistemler, küçük tambur uygulamaları.',

      'makara': 'Min. makara / tambur çapı: ≥ 14 × d',

      'donme':
          'Dönme kuvveti VARDIR — çok makaralı dengeli sistemde kullanılmalı.',

      'donmeDurum': 'uyari',
    },

    '8x19': {
      'tip': '8 Demetli — Yüksek Esneklik  (8×19 grubu)',

      'aciklama':
          '8 demet → daha geniş temas yüzeyi ve yüksek yorulma dayanımı. '
          'Aynı çap için 6×19\'dan daha yumuşak bükülme. Seale veya Warrington yapısı.',

      'kullanim':
          'Tower vinç, mobil vinç, küçük makaralı yük asansörleri, makara blok sistemleri.',

      'makara': 'Min. makara / tambur çapı: ≥ 16 × d',

      'donme':
          'Dönme kuvveti VARDIR — çok makaralı dengeli sistemde kullanılmalıdır.',

      'donmeDurum': 'uyari',
    },

    '35x7': {
      'tip': '35×7 Dönmez Tip  (Rotation-Resistant) — TS EN 12385-10',

      'aciklama':
          'İç ve dış demet sarım yönleri ZITTIR: iç grup sağ sarım, dış grup sol sarım. '
          'Açılma ve kapanma momentleri birbirini dengeler → yük altında halat dönmez.',

      'kullanim':
          'Tek makaralı kanca vinci, mobil kreyn kanca teli. '
          'Serbest asılı yük kaldırmada ZORUNLUDUR.',

      'makara': 'Min. makara / tambur çapı: ≥ 18 × d  |  Yalnızca IWRC öz',

      'donme':
          '✓ Dönme DENGELİ — serbest asılı yük için güvenli.\n'
          '✗ Sapan bağlaması veya çok makaralı sistemde KULLANILAMAZ '
          '(iç gerilme artar, erken hasar riski).',

      'donmeDurum': 'guvenli',
    },
  };

  static const double _guvenlikKatsayisi = 5.0;

  // Kategori â†’ Ã¶z kodu (K faktÃ¶rÃ¼ anahtarÄ± iÃ§in)

  static const Map<String, String> _kategoriOz = {
    'IWRC': 'IWRC',

    'FC': 'FC',

    'DONMEZ': 'IWRC',
  };

  // Kategori â†’ eriÅŸilebilir konstrÃ¼ksiyonlar

  static const Map<String, List<String>> _kategoriKonstruksiyonlar = {
    'IWRC': ['6x19', '6x37', '8x19'],

    'FC': ['6x19', '6x37', '8x19'],

    'DONMEZ': ['35x7'],
  };

  final _formKey = GlobalKey<FormState>();

  final _dCtrl = TextEditingController();

  final _olcumCtrl = TextEditingController();

  final _tamburCtrl = TextEditingController(); // Tambur Ã§apÄ± D (mm)

  final _katSayisiCtrl = TextEditingController(); // SarÄ±m kat sayÄ±sÄ±

  final _halatUzCtrl = TextEditingController(); // Tambur faydalÄ± boyu L (mm)

  final _mesafeCtrl =
      TextEditingController(); // Tamburâ€“makara merkez mesafesi A (mm)

  bool _yivliTambur = true; // true = yivli, false = yivsiz

  late String _kullanimYeri;

  @override
  void initState() {
    super.initState();

    _kullanimYeri = widget.vincModu ? 'VINC' : 'SAPAN';
  }

  String _kategori = 'IWRC'; // 'IWRC' | 'FC' | 'DONMEZ'

  String _konstruksiyon = '6x19';

  String _sinif = '1770';

  double? _mbf;

  double? _wll;

  double? _diskCap;

  double? _olcumDegeri;

  @override
  void dispose() {
    _dCtrl.dispose();

    _olcumCtrl.dispose();

    _tamburCtrl.dispose();

    _katSayisiCtrl.dispose();

    _halatUzCtrl.dispose();

    _mesafeCtrl.dispose();

    super.dispose();
  }

  void _hesapla() {
    if (!_formKey.currentState!.validate()) return;

    final d = double.parse(_dCtrl.text);

    final oz = _kategoriOz[_kategori]!;

    final key = '${_konstruksiyon}_${oz}_$_sinif';

    final k = _kFaktoru[key]!;

    final mbf = k * d * d; // kN

    final olcumStr = _olcumCtrl.text.trim();

    setState(() {
      _mbf = mbf;

      _wll = mbf / _guvenlikKatsayisi;

      _diskCap = d * 0.94; // ISO 4309 Tablo 2: %6 incelme â†’ Ä±skarta

      _olcumDegeri = olcumStr.isEmpty ? null : double.tryParse(olcumStr);
    });
  }

  Widget _kullanimKarti(
    String kod,

    String baslik,

    IconData ikon,

    String aciklama, {

    String? sema,
  }) {
    final secili = _kullanimYeri == kod;

    return GestureDetector(
      onTap: () => setState(() => _kullanimYeri = kod),

      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),

        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),

        decoration: BoxDecoration(
          color: secili ? _kMavi : Colors.white,

          borderRadius: BorderRadius.circular(8),

          border: Border.all(
            color: secili ? _kMavi : const Color(0xFFCBD5E1),

            width: secili ? 2 : 1,
          ),

          boxShadow: secili
              ? [
                  BoxShadow(
                    color: _kMavi.withOpacity(0.2),

                    blurRadius: 6,

                    offset: const Offset(0, 2),
                  ),
                ]
              : [],
        ),

        child: Row(
          mainAxisSize: MainAxisSize.min,

          children: [
            Icon(ikon, size: 18, color: secili ? Colors.white : _kMavi),

            const SizedBox(width: 8),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  baslik,

                  style: TextStyle(
                    fontSize: 12,

                    fontWeight: FontWeight.w700,

                    color: secili ? Colors.white : const Color(0xFF374151),
                  ),
                ),

                Text(
                  aciklama,

                  style: TextStyle(
                    fontSize: 10,

                    color: secili
                        ? Colors.white.withOpacity(0.85)
                        : Colors.grey[500],

                    height: 1.3,
                  ),
                ),

                if (sema != null) ...[
                  const SizedBox(height: 3),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 5,

                      vertical: 2,
                    ),

                    decoration: BoxDecoration(
                      color: secili
                          ? Colors.white.withOpacity(0.15)
                          : const Color(0xFFE0F2FE),

                      borderRadius: BorderRadius.circular(4),
                    ),

                    child: Text(
                      sema,

                      style: TextStyle(
                        fontSize: 9,

                        fontFamily: 'monospace',

                        color: secili
                            ? Colors.white.withOpacity(0.9)
                            : const Color(0xFF0369A1),

                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  String? _sayiDogrula(String? v) {
    if (v == null || v.trim().isEmpty) return 'Zorunlu alan';

    if (double.tryParse(v) == null) return 'Geçerli sayı girin';

    return null;
  }

  static const Color _kMavi = Color(0xFF0284C7);

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),

        child: Form(
          key: _formKey,

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              const _HesapUyariBandi(),

              // BaÅŸlÄ±k
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),

                    decoration: BoxDecoration(
                      color: _kMavi.withOpacity(0.12),

                      borderRadius: BorderRadius.circular(10),
                    ),

                    child: const Icon(
                      Icons.cable_rounded,

                      color: _kMavi,

                      size: 24,
                    ),
                  ),

                  const SizedBox(width: 12),

                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        Text(
                          'Çelik Halat WLL Hesabı',

                          style: TextStyle(
                            fontSize: 16,

                            fontWeight: FontWeight.w700,
                          ),
                        ),

                        Text(
                          'TS EN 12385-4 / 12385-10 — Tek bacak WLL',

                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              if (!widget.vincModu) ...[
                const SizedBox(height: 16),

                // KullanÄ±m Yeri seÃ§imi
                Container(
                  width: double.infinity,

                  padding: const EdgeInsets.all(14),

                  decoration: BoxDecoration(
                    color: const Color(0xFFF8FAFF),

                    borderRadius: BorderRadius.circular(10),

                    border: Border.all(color: _kMavi.withOpacity(0.2)),
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      const Text(
                        'Kullanım Yeri',

                        style: TextStyle(
                          fontSize: 12,

                          fontWeight: FontWeight.w700,

                          color: Color(0xFF374151),
                        ),
                      ),

                      const SizedBox(height: 10),

                      Wrap(
                        spacing: 8,

                        runSpacing: 8,

                        children: [
                          _kullanimKarti(
                            'SAPAN',

                            'Kaldırma Sapanı',

                            Icons.hardware_rounded,

                            'TS EN 13414\nSerbest yük bağlama',

                            sema: 'Yük ─[◆]─ Bağlantı ─ Kanca',
                          ),

                          _kullanimKarti(
                            'PALANGA',

                            'Palanga / Lif Takımı',

                            Icons.sync_alt_rounded,

                            'TS EN 13411\nHalat → makara → makara → yük',

                            sema: 'Fıxed─○─○─○─ Yük\n       ↿  ↿  ↾',
                          ),

                          _kullanimKarti(
                            'SABIT',

                            'Sabit Gerilim / Guy Tel',

                            Icons.cable_rounded,

                            'TS EN 1808\nYaylı ∕ sabit bağlama teli',

                            sema: 'Direnç ╱ ╱ ╱ Sabit Nokta',
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],

              const SizedBox(height: 16),

              // FormÃ¼l
              Container(
                width: double.infinity,

                padding: const EdgeInsets.symmetric(
                  vertical: 10,

                  horizontal: 16,
                ),

                decoration: BoxDecoration(
                  color: _kMavi.withOpacity(0.07),

                  borderRadius: BorderRadius.circular(10),

                  border: Border.all(color: _kMavi.withOpacity(0.25)),
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    const Center(
                      child: Text(
                        'F_min = K × d² [k = (π/4)·φ·σ/SF] (kN) WLL = F_min / 5',

                        textAlign: TextAlign.center,

                        style: TextStyle(
                          fontFamily: 'monospace',

                          fontSize: 10,

                          color: _kMavi,

                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),

                    const SizedBox(height: 8),

                    Divider(color: _kMavi.withOpacity(0.3), height: 1),

                    const SizedBox(height: 8),

                    const DefaultTextStyle(
                      style: TextStyle(
                        fontFamily: 'monospace',

                        fontSize: 10,

                        color: Color(0xFF374151),

                        height: 1.6,
                      ),

                      child: Text(
                        'K      :  Konstrüksiyon katsayısı (kN/mm²) — TS EN 12385-4 Tablo\n'
                        'd      :  Nominal halat çapı (mm)\n'
                        'F_min  :  Min. kopma kuvveti (kN)\n'
                        'WLL    :  Çalışma yük limiti (kN → tonne)\n'
                        'Güvenlik katsayısı  :  5 : 1  (TS EN 13414)',
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Kategori seÃ§imi (Ã‡elik Ã–zlÃ¼ / Lif Ã–zlÃ¼ / DÃ¶nmez Tip)
              DropdownButtonFormField<String>(
                value: _kategori,

                isExpanded: true,

                decoration: InputDecoration(
                  labelText: 'Halat Kategorisi',

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),

                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 14,

                    vertical: 12,
                  ),
                ),

                items: const [
                  DropdownMenuItem(
                    value: 'IWRC',

                    child: Text(
                      'Çelik Özlü (IWRC) — TS EN 12385-4',

                      overflow: TextOverflow.ellipsis,
                    ),
                  ),

                  DropdownMenuItem(
                    value: 'FC',

                    child: Text(
                      'Lif Özlü (FC) — TS EN 12385-4',

                      overflow: TextOverflow.ellipsis,
                    ),
                  ),

                  DropdownMenuItem(
                    value: 'DONMEZ',

                    child: Text(
                      'Dönmez Tip (35×7) — TS EN 12385-10',

                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],

                onChanged: (v) => setState(() {
                  _kategori = v!;

                  _konstruksiyon = _kategoriKonstruksiyonlar[_kategori]!.first;

                  _mbf = null;

                  _wll = null;
                }),
              ),

              const SizedBox(height: 8),

              // Kategori aÃ§Ä±klama kutusu
              Builder(
                builder: (context) {
                  const aciklamalar = {
                    'IWRC':
                        'Bağımsız çelik tel öz (Independent Wire Rope Core). '
                        'Lif öze (FC) kıyasla %5–10 daha yüksek min. kopma kuvveti sağlar. '
                        'Yüksek ezilme ve basınç dayanımı. TS EN 12385-4.',

                    'FC':
                        'Lif öz (Fibre Core) — doğal veya sentetik. '
                        'IWRC\'ye kıyasla daha esnek ve hafif. '
                        'Kimyasal ortamlara karşı daha dayanıklıdır. TS EN 12385-4.',

                    'DONMEZ':
                        'İç ve dış demet sarım yönleri zıttır; dönme momentleri birbirini dengeler. '
                        'Serbest asılı yük uygulamaları için idealdir. '
                        'Çok sıkı kırık tel kriterleri uygulanır. TS EN 12385-10.',
                  };

                  return Container(
                    width: double.infinity,

                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,

                      vertical: 9,
                    ),

                    decoration: BoxDecoration(
                      color: _kMavi.withOpacity(0.05),

                      borderRadius: BorderRadius.circular(8),

                      border: Border.all(color: _kMavi.withOpacity(0.2)),
                    ),

                    child: Text(
                      aciklamalar[_kategori]!,

                      style: TextStyle(
                        fontSize: 12,

                        color: Colors.grey[700],

                        height: 1.5,
                      ),
                    ),
                  );
                },
              ),

              const SizedBox(height: 10),

              // KonstrÃ¼ksiyon seÃ§imi (kategoriye gÃ¶re filtreli)
              Builder(
                builder: (context) {
                  final listesi = _kategoriKonstruksiyonlar[_kategori]!;

                  if (listesi.length == 1) {
                    return Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,

                        vertical: 10,
                      ),

                      decoration: BoxDecoration(
                        color: const Color(0xFFE0F2FE),

                        borderRadius: BorderRadius.circular(10),

                        border: Border.all(color: const Color(0xFF7DD3FC)),
                      ),

                      child: const Row(
                        children: [
                          Icon(
                            Icons.lock_rounded,

                            size: 14,

                            color: Color(0xFF0369A1),
                          ),

                          SizedBox(width: 6),

                          Text(
                            'Konstrüksiyon: 35×7  (Dönmez tip için tek seçenek)',

                            style: TextStyle(
                              fontSize: 12,

                              color: Color(0xFF0369A1),

                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  const etiketler = {
                    '6x19': '6×19 — Orta esneklik, genel kaldırma',

                    '6x37': '6×37 — Yüksek esneklik, vinç/makara',

                    '8x19': '8×19 — Yüksek esneklik, tower/mobil vinç',
                  };

                  return DropdownButtonFormField<String>(
                    value: _konstruksiyon,

                    isExpanded: true,

                    decoration: InputDecoration(
                      labelText: 'Konstrüksiyon',

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),

                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 14,

                        vertical: 12,
                      ),
                    ),

                    items: listesi
                        .map(
                          (k) => DropdownMenuItem(
                            value: k,

                            child: Text(
                              etiketler[k]!,

                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        )
                        .toList(),

                    onChanged: (v) => setState(() {
                      _konstruksiyon = v!;

                      _mbf = null;

                      _wll = null;
                    }),
                  );
                },
              ),

              const SizedBox(height: 8),

              // KonstrÃ¼ksiyon bilgi kutusu
              Builder(
                builder: (context) {
                  final bilgi = _konstruksiyonBilgi[_konstruksiyon]!;

                  final guvenli = bilgi['donmeDurum'] == 'guvenli';

                  return Container(
                    width: double.infinity,

                    padding: const EdgeInsets.all(12),

                    decoration: BoxDecoration(
                      color: _kMavi.withOpacity(0.05),

                      borderRadius: BorderRadius.circular(8),

                      border: Border.all(color: _kMavi.withOpacity(0.2)),
                    ),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        Row(
                          children: [
                            const Icon(
                              Icons.info_outline_rounded,

                              size: 14,

                              color: _kMavi,
                            ),

                            const SizedBox(width: 6),

                            Expanded(
                              child: Text(
                                bilgi['tip']!,

                                style: const TextStyle(
                                  fontSize: 11.5,

                                  fontWeight: FontWeight.w700,

                                  color: _kMavi,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 6),

                        Text(
                          bilgi['aciklama']!,

                          style: TextStyle(
                            fontSize: 11.5,

                            color: Colors.grey[700],

                            height: 1.5,
                          ),
                        ),

                        const SizedBox(height: 6),

                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            const Text('⚙  ', style: TextStyle(fontSize: 11)),

                            Expanded(
                              child: Text(
                                bilgi['kullanim']!,

                                style: const TextStyle(
                                  fontSize: 11.5,

                                  color: Color(0xFF374151),

                                  height: 1.5,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 4),

                        Text(
                          '▸ ${bilgi['makara']!}',

                          style: const TextStyle(
                            fontSize: 11.5,

                            fontFamily: 'monospace',

                            color: Color(0xFF1D4ED8),
                          ),
                        ),

                        const SizedBox(height: 6),

                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,

                            vertical: 6,
                          ),

                          decoration: BoxDecoration(
                            color: guvenli
                                ? const Color(0xFFF0FFF4)
                                : const Color(0xFFFFFBEB),

                            borderRadius: BorderRadius.circular(6),

                            border: Border.all(
                              color: guvenli
                                  ? const Color(0xFF86EFAC)
                                  : const Color(0xFFFCD34D),
                            ),
                          ),

                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Icon(
                                guvenli
                                    ? Icons.check_circle_rounded
                                    : Icons.rotate_right_rounded,

                                size: 14,

                                color: guvenli
                                    ? const Color(0xFF16A34A)
                                    : const Color(0xFFD97706),
                              ),

                              const SizedBox(width: 6),

                              Expanded(
                                child: Text(
                                  bilgi['donme']!,

                                  style: TextStyle(
                                    fontSize: 11.5,

                                    color: guvenli
                                        ? const Color(0xFF166534)
                                        : const Color(0xFF92400E),

                                    height: 1.5,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),

              const SizedBox(height: 12),

              // SÄ±nÄ±f
              DropdownButtonFormField<String>(
                value: _sinif,

                decoration: InputDecoration(
                  labelText: 'Tel Mukavemet Sınıfı',

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),

                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 14,

                    vertical: 12,
                  ),
                ),

                items: const [
                  DropdownMenuItem(
                    value: '1570',

                    child: Text('1570 N/mm² — Genel amaç'),
                  ),

                  DropdownMenuItem(
                    value: '1770',

                    child: Text('1770 N/mm² — Yüksek mukavemet'),
                  ),

                  DropdownMenuItem(
                    value: '1960',

                    child: Text('1960 N/mm² — Çok yüksek mukavemet'),
                  ),

                  DropdownMenuItem(
                    value: '2160',

                    child: Text('2160 N/mm² — Ultra yüksek mukavemet'),
                  ),
                ],

                onChanged: (v) => setState(() => _sinif = v!),
              ),

              const SizedBox(height: 8),

              // SÄ±nÄ±f aÃ§Ä±klama kutusu
              Builder(
                builder: (context) {
                  const sinifBilgi = {
                    '1570': (
                      baslik: '1570 N/mm² — Genel Amaç',

                      aciklama:
                          'En yaygın standart sınıf. Sapan, bağlama ve genel kaldırma uygulamaları. '
                          'Vinç ve makara sistemlerinde kullanılabilir. '
                          'TS EN 12385-4 kapsamında en geniş uygulama alanı.',

                      uyari: '',
                    ),

                    '1770': (
                      baslik: '1770 N/mm² — Yüksek Mukavemet',

                      aciklama:
                          'Sapan ve kaldırma takımlarında yaygın tercih. '
                          'Vinç ve makara sistemlerinde kullanılabilir. '
                          'Aynı çapta 1570 sınıfına göre ~%13 daha yüksek WLL sağlar.',

                      uyari: '',
                    ),

                    '1960': (
                      baslik: '1960 N/mm² — Çok Yüksek Mukavemet',

                      aciklama:
                          'Kompakt çaplarda yüksek kapasite gereken uygulamalar. '
                          'Makara ve vinç sistemlerinde kullanılabilir; '
                          'ancak yorulma ve kıvrılma hassasiyeti artar — min. makara çapına kesinlikle uyulmalıdır.',

                      uyari:
                          'Kırık tel muayenesinde daha sık aralıklar önerilir (ISO 4309).',
                    ),

                    '2160': (
                      baslik: '2160 N/mm² — Ultra Yüksek Mukavemet',

                      aciklama:
                          'Asansör (TS EN 81) ve offshore kaldırma uygulamalarına özgü özel sınıf. '
                          'Standart kaldırma sapanlarında ve genel vinç sistemlerinde '
                          'bu sınıf TS EN 12385-4 kapsamında önerilmez.',

                      uyari:
                          'Özel uygulama — tasarımcı onayı ve standart kapsamı doğrulanmadan kullanmayın.',
                    ),
                  };

                  final bilgi = sinifBilgi[_sinif]!;

                  final uyariVar = bilgi.uyari.isNotEmpty;

                  return Container(
                    width: double.infinity,

                    padding: const EdgeInsets.all(12),

                    decoration: BoxDecoration(
                      color: uyariVar
                          ? const Color(0xFFFFFBEB)
                          : _kMavi.withOpacity(0.05),

                      borderRadius: BorderRadius.circular(8),

                      border: Border.all(
                        color: uyariVar
                            ? const Color(0xFFFCD34D)
                            : _kMavi.withOpacity(0.2),
                      ),
                    ),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        Text(
                          bilgi.baslik,

                          style: TextStyle(
                            fontSize: 11.5,

                            fontWeight: FontWeight.w700,

                            color: uyariVar ? const Color(0xFF92400E) : _kMavi,
                          ),
                        ),

                        const SizedBox(height: 5),

                        Text(
                          bilgi.aciklama,

                          style: TextStyle(
                            fontSize: 11.5,

                            color: Colors.grey[700],

                            height: 1.5,
                          ),
                        ),

                        if (uyariVar) ...[
                          const SizedBox(height: 6),

                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              const Icon(
                                Icons.warning_amber_rounded,

                                size: 14,

                                color: Color(0xFFD97706),
                              ),

                              const SizedBox(width: 5),

                              Expanded(
                                child: Text(
                                  bilgi.uyari,

                                  style: const TextStyle(
                                    fontSize: 11.5,

                                    color: Color(0xFF92400E),

                                    height: 1.5,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  );
                },
              ),

              const SizedBox(height: 12),

              // Ä°malat toleransÄ± bilgi kutusu (TS EN 12385-4 Md. 5.1)
              Container(
                width: double.infinity,

                padding: const EdgeInsets.symmetric(
                  horizontal: 12,

                  vertical: 10,
                ),

                decoration: BoxDecoration(
                  color: const Color(0xFFEFF6FF),

                  borderRadius: BorderRadius.circular(8),

                  border: Border.all(color: const Color(0xFF93C5FD)),
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    const Row(
                      children: [
                        Icon(
                          Icons.straighten_rounded,

                          size: 14,

                          color: Color(0xFF1D4ED8),
                        ),

                        SizedBox(width: 6),

                        Text(
                          'İmalat Toleransları  (TS EN 12385-4 Md. 5.1)',

                          style: TextStyle(
                            fontSize: 11.5,

                            fontWeight: FontWeight.w700,

                            color: Color(0xFF1D4ED8),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 6),

                    const DefaultTextStyle(
                      style: TextStyle(
                        fontSize: 11.5,

                        color: Color(0xFF1E3A5F),

                        height: 1.6,
                      ),

                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          Text(
                            '• Halat çapı (d)     :  0 / +4 %  (eksi tolerans yoktur)',
                          ),

                          Text('• Uzunluk toleransı  :  ±0,5 %'),

                          Text(
                            'Not: Ölçüm, halat ekseni dikey iken doğrusal bölümden yapılmalıdır.',

                            style: TextStyle(
                              fontStyle: FontStyle.italic,

                              color: Color(0xFF374151),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              _GirisAlani(
                ctrl: _dCtrl,

                etiket: 'Nominal Çap  d',

                birim: 'mm',

                ipucu: 'örn. 16',

                dogrula: _sayiDogrula,
              ),

              const SizedBox(height: 10),

              _GirisAlani(
                ctrl: _olcumCtrl,

                etiket: 'Ölçülen Çap  (muayene)',

                birim: 'mm',

                ipucu: 'örn. 15,1  — boş bırakılabilir',

                dogrula: (v) {
                  if (v == null || v.trim().isEmpty) return null;

                  if (double.tryParse(v) == null) return 'Geçerli sayı girin';

                  return null;
                },
              ),

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,

                child: FilledButton.icon(
                  icon: const Icon(Icons.calculate_rounded),

                  label: const Text('Hesapla'),

                  style: FilledButton.styleFrom(
                    backgroundColor: _kMavi,

                    padding: const EdgeInsets.symmetric(vertical: 14),

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),

                  onPressed: _hesapla,
                ),
              ),

              // SonuÃ§
              if (_mbf != null) ...[
                const SizedBox(height: 16),

                Container(
                  width: double.infinity,

                  padding: const EdgeInsets.all(16),

                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF0284C7), Color(0xFF38BDF8)],
                    ),

                    borderRadius: BorderRadius.circular(12),
                  ),

                  child: Column(
                    children: [
                      const Text(
                        'HESAPLAMA SONUCU',

                        style: TextStyle(
                          color: Colors.white70,

                          fontSize: 11,

                          fontWeight: FontWeight.w600,

                          letterSpacing: 1.2,
                        ),
                      ),

                      const SizedBox(height: 12),

                      _SonucKutusu(
                        etiket: 'WLL (5:1 Güvenlik)',

                        deger: '${(_wll! / 9.81).toStringAsFixed(2)} t',
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 10),

                // Ä°ncelme & kÄ±rÄ±k tel Ä±skarta kriteri
                Container(
                  width: double.infinity,

                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,

                    vertical: 10,
                  ),

                  decoration: BoxDecoration(
                    color: const Color(0xFFFFFBEB),

                    borderRadius: BorderRadius.circular(10),

                    border: Border.all(
                      color: const Color(0xFFF59E0B).withOpacity(0.5),
                    ),
                  ),

                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      const Icon(
                        Icons.warning_amber_rounded,

                        size: 16,

                        color: Color(0xFFD97706),
                      ),

                      const SizedBox(width: 8),

                      Expanded(
                        child: Builder(
                          builder: (ctx) {
                            final d = double.tryParse(_dCtrl.text) ?? 0;

                            final adet = _kirikTelSayisi[_konstruksiyon]!;

                            final lay = _kirikTelLayKatsayisi[_konstruksiyon]!;

                            final layMm = (lay * d).toStringAsFixed(0);

                            final is35 = _konstruksiyon == '35x7';

                            final uzunlukStr = d > 0
                                ? '${lay.toStringAsFixed(0)}×d = $layMm mm'
                                : '6×d';

                            return RichText(
                              text: TextSpan(
                                style: const TextStyle(
                                  fontSize: 12,

                                  color: Color(0xFF78350F),

                                  height: 1.5,
                                ),

                                children: [
                                  const TextSpan(
                                    text: 'Iskarta Kriterleri  ',

                                    style: TextStyle(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),

                                  const TextSpan(
                                    text: '(TS EN 13411 / ISO 4309)\n',
                                  ),

                                  const TextSpan(text: '• Çap incelmesi: '),

                                  TextSpan(
                                    text: '${_diskCap!.toStringAsFixed(2)} mm',

                                    style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),

                                  const TextSpan(
                                    text: ' altında → ıskarta  (0,94 × d)\n',
                                  ),

                                  const TextSpan(text: '• Kırık tel:  '),

                                  TextSpan(
                                    text: '$adet adet',

                                    style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),

                                  TextSpan(
                                    text: '  /  $uzunlukStr uzunluğunda',
                                  ),

                                  if (is35)
                                    const TextSpan(
                                      text: '  (dönmez tip — çok sıkı kriter)',
                                    ),

                                  const TextSpan(text: '  aşılırsa → ıskarta'),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),

                // Ã–lÃ§Ã¼m karÅŸÄ±laÅŸtÄ±rma sonucu
                if (_olcumDegeri != null) ...[
                  const SizedBox(height: 8),

                  Builder(
                    builder: (context) {
                      final d = double.parse(_dCtrl.text);

                      final olcum = _olcumDegeri!;

                      final dMin = d * 0.94; // ISO 4309 Tablo 2

                      final dMaxImalat = d * 1.04; // TS EN 12385-4 Md. 5.1

                      final bool iskarta = olcum < dMin;

                      final bool asindirmis = olcum < d && !iskarta;

                      final renk = iskarta
                          ? const Color(0xFFDC2626)
                          : asindirmis
                          ? const Color(0xFFD97706)
                          : const Color(0xFF0284C7);

                      final bgRenk = iskarta
                          ? const Color(0xFFFEF2F2)
                          : asindirmis
                          ? const Color(0xFFFFFBEB)
                          : const Color(0xFFEFF6FF);

                      final icon = iskarta
                          ? Icons.cancel_rounded
                          : asindirmis
                          ? Icons.warning_amber_rounded
                          : Icons.check_circle_rounded;

                      final durum = iskarta
                          ? 'ISKARTA — Hizmetten çıkar'
                          : asindirmis
                          ? 'KULLANILABİLİR — Aşınma var, takip et'
                          : 'KABUL — Tolerans içinde';

                      return Container(
                        width: double.infinity,

                        padding: const EdgeInsets.all(12),

                        decoration: BoxDecoration(
                          color: bgRenk,

                          borderRadius: BorderRadius.circular(10),

                          border: Border.all(color: renk.withOpacity(0.4)),
                        ),

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            Row(
                              children: [
                                Icon(icon, size: 18, color: renk),

                                const SizedBox(width: 8),

                                Expanded(
                                  child: Text(
                                    durum,

                                    style: TextStyle(
                                      fontSize: 13,

                                      fontWeight: FontWeight.w700,

                                      color: renk,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 8),

                            DefaultTextStyle(
                              style: TextStyle(
                                fontSize: 11.5,

                                color: Colors.grey[800],

                                height: 1.6,
                              ),

                              child: Table(
                                columnWidths: const {
                                  0: FlexColumnWidth(2),

                                  1: FlexColumnWidth(1.5),

                                  2: FlexColumnWidth(1.5),
                                },

                                children: [
                                  TableRow(
                                    children: [
                                      const Text(
                                        'Parametre',

                                        style: TextStyle(
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),

                                      const Text(
                                        'Limit (mm)',

                                        style: TextStyle(
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),

                                      const Text(
                                        'Durum',

                                        style: TextStyle(
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ],
                                  ),

                                  TableRow(
                                    children: [
                                      const Text('Nominal çap'),

                                      Text(d.toStringAsFixed(2)),

                                      const Text('—'),
                                    ],
                                  ),

                                  TableRow(
                                    children: [
                                      const Text('İmalat üst (+4%)'),

                                      Text(dMaxImalat.toStringAsFixed(2)),

                                      Text(
                                        olcum <= dMaxImalat ? '✓' : 'Üstünde',

                                        style: TextStyle(
                                          color: olcum <= dMaxImalat
                                              ? const Color(0xFF16A34A)
                                              : const Color(0xFFD97706),

                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ],
                                  ),

                                  TableRow(
                                    children: [
                                      const Text('Iskarta alt (%6)'),

                                      Text(
                                        dMin.toStringAsFixed(2),

                                        style: const TextStyle(
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),

                                      Text(
                                        olcum >= dMin ? '✓ Kabul' : '✗ Iskarta',

                                        style: TextStyle(
                                          color: olcum >= dMin
                                              ? const Color(0xFF16A34A)
                                              : const Color(0xFFDC2626),

                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ],
                                  ),

                                  TableRow(
                                    children: [
                                      const Text(
                                        'Ölçülen çap',

                                        style: TextStyle(
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),

                                      Text(
                                        olcum.toStringAsFixed(2),

                                        style: TextStyle(
                                          fontWeight: FontWeight.w700,

                                          color: renk,
                                        ),
                                      ),

                                      Text(
                                        '△ ${(d - olcum).toStringAsFixed(2)} mm',

                                        style: const TextStyle(
                                          color: Color(0xFF6B7280),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ],

                // Ã‡ok BacaklÄ± Sapan WLL Tablosu (TS EN 13414)
                if (_kullanimYeri != 'VINC') ...[
                  const SizedBox(height: 10),

                  Container(
                    width: double.infinity,

                    padding: const EdgeInsets.all(14),

                    decoration: BoxDecoration(
                      color: _kMavi.withOpacity(0.05),

                      borderRadius: BorderRadius.circular(10),

                      border: Border.all(color: _kMavi.withOpacity(0.25)),
                    ),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        const Text(
                          'Çok Bacaklı Sapan WLL',

                          style: TextStyle(
                            fontSize: 13,

                            fontWeight: FontWeight.w700,

                            color: _kMavi,
                          ),
                        ),

                        const SizedBox(height: 2),

                        Text(
                          'TS EN 13414 — Tek bacak değerine mod katsayısı uygulanır',

                          style: TextStyle(
                            fontSize: 11,

                            color: Colors.grey[600],
                          ),
                        ),

                        const SizedBox(height: 10),

                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 3),

                          child: Row(
                            children: const [
                              Expanded(
                                flex: 3,

                                child: Text(
                                  'Konfigürasyon',

                                  style: TextStyle(
                                    fontSize: 11,

                                    fontWeight: FontWeight.w700,

                                    color: Color(0xFF374151),
                                  ),
                                ),
                              ),

                              Expanded(
                                flex: 2,

                                child: Text(
                                  'Açı',

                                  style: TextStyle(
                                    fontSize: 11,

                                    fontWeight: FontWeight.w700,

                                    color: Color(0xFF374151),
                                  ),

                                  textAlign: TextAlign.center,
                                ),
                              ),

                              Expanded(
                                flex: 2,

                                child: Text(
                                  'Katsayı',

                                  style: TextStyle(
                                    fontSize: 11,

                                    fontWeight: FontWeight.w700,

                                    color: Color(0xFF374151),
                                  ),

                                  textAlign: TextAlign.center,
                                ),
                              ),

                              Expanded(
                                flex: 3,

                                child: Text(
                                  'WLL (t)',

                                  style: TextStyle(
                                    fontSize: 11,

                                    fontWeight: FontWeight.w700,

                                    color: Color(0xFF374151),
                                  ),

                                  textAlign: TextAlign.end,
                                ),
                              ),
                            ],
                          ),
                        ),

                        Divider(color: _kMavi.withOpacity(0.3), height: 6),

                        Builder(
                          builder: (ctx) {
                            // (konfigÃ¼rasyon, aÃ§Ä±, katsayÄ±, dÃ¶nmezTipKisitli)

                            const satirlar = [
                              ('1 Bacak', '—', 1.0, false),

                              ('2 Bacak', '0°', 2.0, true),

                              ('2 Bacak', '≤ 60°', 1.4, true),

                              ('2 Bacak', '≤ 90°', 1.0, true),

                              ('4 Bacak', '≤ 60°', 2.1, true),

                              ('4 Bacak', '≤ 90°', 1.5, true),
                            ];

                            final donmez = _kategori == 'DONMEZ';

                            return Column(
                              children: satirlar.map((r) {
                                final kisitli = donmez && r.$4;

                                if (kisitli) {
                                  return Padding(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 3,
                                    ),

                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,

                                      children: [
                                        Expanded(
                                          flex: 3,

                                          child: Text(
                                            r.$1,

                                            style: const TextStyle(
                                              fontSize: 12,

                                              color: Color(0xFF9CA3AF),
                                            ),
                                          ),
                                        ),

                                        const Icon(
                                          Icons.block_rounded,

                                          size: 12,

                                          color: Color(0xFFD97706),
                                        ),

                                        const SizedBox(width: 4),

                                        Expanded(
                                          flex: 7,

                                          child: Text(
                                            'TS EN 12385-10 — Dönmez tip yalnızca tek yük noktası (tek bacak) uygulamaları içindir',

                                            style: const TextStyle(
                                              fontSize: 10,

                                              color: Color(0xFF92400E),

                                              height: 1.4,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                }

                                return Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 4,
                                  ),

                                  child: Row(
                                    children: [
                                      Expanded(
                                        flex: 3,

                                        child: Text(
                                          r.$1,

                                          style: const TextStyle(fontSize: 12),
                                        ),
                                      ),

                                      Expanded(
                                        flex: 2,

                                        child: Text(
                                          r.$2,

                                          textAlign: TextAlign.center,

                                          style: const TextStyle(
                                            fontSize: 12,

                                            color: Color(0xFF6B7280),
                                          ),
                                        ),
                                      ),

                                      Expanded(
                                        flex: 2,

                                        child: Text(
                                          '× ${r.$3.toStringAsFixed(1)}',

                                          textAlign: TextAlign.center,

                                          style: const TextStyle(
                                            fontSize: 12,

                                            fontFamily: 'monospace',

                                            color: _kMavi,

                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),

                                      Expanded(
                                        flex: 3,

                                        child: Text(
                                          '${(_wll! * r.$3 / 9.81).toStringAsFixed(3)} t',

                                          textAlign: TextAlign.end,

                                          style: const TextStyle(
                                            fontSize: 12,

                                            fontWeight: FontWeight.w700,

                                            color: _kMavi,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              }).toList(),
                            );
                          },
                        ),

                        if (_kategori == 'DONMEZ') ...[
                          const SizedBox(height: 8),

                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,

                              vertical: 7,
                            ),

                            decoration: BoxDecoration(
                              color: const Color(0xFFFFFBEB),

                              borderRadius: BorderRadius.circular(6),

                              border: Border.all(
                                color: const Color(0xFFFCD34D),
                              ),
                            ),

                            child: const Row(
                              crossAxisAlignment: CrossAxisAlignment.start,

                              children: [
                                Icon(
                                  Icons.info_outline_rounded,

                                  size: 13,

                                  color: Color(0xFFD97706),
                                ),

                                SizedBox(width: 5),

                                Expanded(
                                  child: Text(
                                    'TS EN 12385-10 Md. 7 — 35×7 dönmez tip halatlar, sarım yönlerinin zıt olması nedeniyle yalnızca tek yük noktası uygulamaları için tasarlanmıştır. Çok bacaklı sapan konfigürasyonlarında kullanımı standartta öngörülmemiştir.',

                                    style: TextStyle(
                                      fontSize: 10.5,

                                      color: Color(0xFF92400E),

                                      height: 1.5,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ], // if (_kullanimYeri != 'VINC')
              // VinÃ§ / Tambur hesabÄ± â€” yeni bÃ¶lÃ¼me yÃ¶nlendirme
              if (_kullanimYeri == 'VINC' && _wll != null) ...[
                const SizedBox(height: 16),

                Container(
                  width: double.infinity,

                  padding: const EdgeInsets.all(14),

                  decoration: BoxDecoration(
                    color: const Color(0xFFF0FDFA),

                    borderRadius: BorderRadius.circular(10),

                    border: Border.all(color: const Color(0xFF5EEAD4)),
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      const Row(
                        children: [
                          Icon(
                            Icons.precision_manufacturing_rounded,

                            size: 16,

                            color: Color(0xFF0F766E),
                          ),

                          SizedBox(width: 6),

                          Text(
                            'Tambur & Filo Açısı Hesabı',

                            style: TextStyle(
                              fontSize: 13,

                              fontWeight: FontWeight.w700,

                              color: Color(0xFF0F766E),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 8),

                      const Text(
                        'Tambur sarım kapasitesi ve filo açısı hesabı artık '
                        'Kren / Vinç Hesabı bölümünde bulunmaktadır.',

                        style: TextStyle(
                          fontSize: 12,

                          color: Color(0xFF374151),

                          height: 1.5,
                        ),
                      ),

                      const SizedBox(height: 10),

                      SizedBox(
                        width: double.infinity,

                        child: OutlinedButton.icon(
                          icon: const Icon(
                            Icons.arrow_forward_rounded,

                            size: 16,

                            color: Color(0xFF0F766E),
                          ),

                          label: const Text(
                            'Kren / Vinç Hesabına Git',

                            style: TextStyle(
                              color: Color(0xFF0F766E),

                              fontWeight: FontWeight.w600,
                            ),
                          ),

                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Color(0xFF0F766E)),

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),

                            padding: const EdgeInsets.symmetric(vertical: 10),
                          ),

                          onPressed: () => Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => const _SayfaKabugu(
                                baslik: 'Tambur & Filo Açısı Hesabı',

                                child: SingleChildScrollView(
                                  padding: EdgeInsets.all(16),
                                  child: _TamburHesapBolumu(),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

// â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•

// Kren / VinÃ§ HesabÄ± â€” Tambur & Sehim

// â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•

class _KrenVincHesapKarti extends StatefulWidget {
  const _KrenVincHesapKarti();

  @override
  State<_KrenVincHesapKarti> createState() => _KrenVincHesapKartiState();
}

class _KrenVincHesapKartiState extends State<_KrenVincHesapKarti>
    with SingleTickerProviderStateMixin {
  late final TabController _tab;

  @override
  void initState() {
    super.initState();

    _tab = TabController(length: 2, vsync: this);

    _tab.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _tab.dispose();

    super.dispose();
  }

  static const Color _kTeal = Color(0xFF0F766E);

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            // â”€â”€ BaÅŸlÄ±k â”€â”€
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),

                  decoration: BoxDecoration(
                    color: _kTeal.withOpacity(0.12),

                    borderRadius: BorderRadius.circular(10),
                  ),

                  child: const Icon(
                    Icons.precision_manufacturing_rounded,

                    color: _kTeal,

                    size: 24,
                  ),
                ),

                const SizedBox(width: 12),

                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Text(
                        'Kren / Vinç Hesabı',

                        style: TextStyle(
                          fontSize: 16,

                          fontWeight: FontWeight.w700,
                        ),
                      ),

                      Text(
                        'TS EN 12385 / ISO 4308 / FEM 1.001 — Halat & tambur ve sehim hesabı',

                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // â”€â”€ Sekme Ã‡ubuÄŸu â”€â”€
            Container(
              decoration: BoxDecoration(
                color: _kTeal.withOpacity(0.08),

                borderRadius: BorderRadius.circular(10),
              ),

              child: TabBar(
                controller: _tab,

                indicator: BoxDecoration(
                  color: _kTeal,

                  borderRadius: BorderRadius.circular(10),
                ),

                indicatorSize: TabBarIndicatorSize.tab,

                dividerColor: Colors.transparent,

                labelColor: Colors.white,

                unselectedLabelColor: _kTeal,

                labelStyle: const TextStyle(
                  fontSize: 13,

                  fontWeight: FontWeight.w700,
                ),

                unselectedLabelStyle: const TextStyle(fontSize: 13),

                tabs: const [
                  Tab(text: 'Halat / Tambur Hesabı'),

                  Tab(text: 'Sehim Hesabı'),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // â”€â”€ Sekme Ä°Ã§erikleri â”€â”€
            if (_tab.index == 0) const _HalatHesapKarti(vincModu: true),

            if (_tab.index == 1) const _SehimHesapBolumu(),
          ],
        ),
      ),
    );
  }
}

// â”€â”€â”€ Tambur Hesap BÃ¶lÃ¼mÃ¼ (ISO 4308-1 / ISO 4308-2) â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

class _HalatKonstruksiyon {
  const _HalatKonstruksiyon({required this.onerilendDd, this.minimumdDd});
  final int onerilendDd;
  final int? minimumdDd;
}

class _TamburHesapBolumu extends StatefulWidget {
  const _TamburHesapBolumu();

  @override
  State<_TamburHesapBolumu> createState() => _TamburHesapBolumuState();
}

class _TamburHesapBolumuState extends State<_TamburHesapBolumu> {
  static const Color _kTeal = Color(0xFF0F766E);

  // KonstrÃ¼ksiyon â†’ min tambur katsayÄ±sÄ± (e = D/d â‰¥ minKat)

  // Halat konstrüksiyonu → Önerilen D/d ve Minimum D/d (Tablo 23 – Tambur çapı/halat çapı ilişkisi)
  static const Map<String, _HalatKonstruksiyon> _halatDdMap = {
    '6×7': _HalatKonstruksiyon(onerilendDd: 72, minimumdDd: null),
    '6×19 S': _HalatKonstruksiyon(onerilendDd: 51, minimumdDd: 34),
    '19×7 – 18×7': _HalatKonstruksiyon(onerilendDd: 51, minimumdDd: 34),
    '6×25 B Düzleştirilmiş damar': _HalatKonstruksiyon(
      onerilendDd: 45,
      minimumdDd: 30,
    ),
    '6×27 H Düzleştirilmiş damar': _HalatKonstruksiyon(
      onerilendDd: 45,
      minimumdDd: 30,
    ),
    '6×30 G Düzleştirilmiş damar': _HalatKonstruksiyon(
      onerilendDd: 45,
      minimumdDd: 30,
    ),
    '6×21 FW': _HalatKonstruksiyon(onerilendDd: 45, minimumdDd: 30),
    '6×26 WS': _HalatKonstruksiyon(onerilendDd: 45, minimumdDd: 30),
    '6×25 FW': _HalatKonstruksiyon(onerilendDd: 39, minimumdDd: 26),
    '6×31 WS': _HalatKonstruksiyon(onerilendDd: 39, minimumdDd: 26),
    '6×37 SFW': _HalatKonstruksiyon(onerilendDd: 39, minimumdDd: 26),
    '6×36 WS': _HalatKonstruksiyon(onerilendDd: 35, minimumdDd: 23),
    '6×43 FWS': _HalatKonstruksiyon(onerilendDd: 35, minimumdDd: 23),
    '6×41 WS': _HalatKonstruksiyon(onerilendDd: 32, minimumdDd: 21),
    '6×41 SWF': _HalatKonstruksiyon(onerilendDd: 32, minimumdDd: 21),
    '6×49 SWS': _HalatKonstruksiyon(onerilendDd: 32, minimumdDd: 21),
    '6×43 FW': _HalatKonstruksiyon(onerilendDd: 28, minimumdDd: 18),
    '6×46 SFW': _HalatKonstruksiyon(onerilendDd: 28, minimumdDd: 18),
    '6×46 WS': _HalatKonstruksiyon(onerilendDd: 28, minimumdDd: 18),
    '8×19 S': _HalatKonstruksiyon(onerilendDd: 41, minimumdDd: 27),
    '8×25 FW': _HalatKonstruksiyon(onerilendDd: 32, minimumdDd: 21),
  };

  String _konstruksiyon = '6×19 S';

  bool _yivliTambur = true;

  final _dCtrl = TextEditingController();

  final _tamburCtrl = TextEditingController();

  final _halatUzCtrl = TextEditingController();

  final _katSayisiCtrl = TextEditingController();

  final _mesafeCtrl = TextEditingController();

  @override
  void dispose() {
    _dCtrl.dispose();

    _tamburCtrl.dispose();

    _halatUzCtrl.dispose();

    _katSayisiCtrl.dispose();

    _mesafeCtrl.dispose();

    super.dispose();
  }

  Widget _tamburTipiBtn(String etiket, bool yivli) {
    final secili = _yivliTambur == yivli;

    return GestureDetector(
      onTap: () => setState(() => _yivliTambur = yivli),

      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),

        decoration: BoxDecoration(
          color: secili ? _kTeal : Colors.white,

          borderRadius: BorderRadius.circular(8),

          border: Border.all(
            color: secili ? _kTeal : const Color(0xFFCBD5E1),

            width: secili ? 2 : 1,
          ),
        ),

        child: Text(
          etiket,

          style: TextStyle(
            fontSize: 13,

            fontWeight: FontWeight.w600,

            color: secili ? Colors.white : const Color(0xFF374151),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final d = double.tryParse(_dCtrl.text) ?? 0;

    final kat = _halatDdMap[_konstruksiyon]!;
    final dMinOneri = d > 0 ? d * kat.onerilendDd : 0.0;
    final dMinLimit = d > 0 && kat.minimumdDd != null
        ? d * kat.minimumdDd!
        : 0.0;

    final D = double.tryParse(_tamburCtrl.text);

    final halatBoyu = double.tryParse(_halatUzCtrl.text) != null
        ? double.parse(_halatUzCtrl.text) * 1000
        : null;

    final n = int.tryParse(_katSayisiCtrl.text) ?? 0;

    final A = double.tryParse(_mesafeCtrl.text);

    final tanAlfa = _yivliTambur ? 0.02619 : 0.03492;

    final lMaxFleet = (D != null && A != null && A > 0)
        ? 2 * A * tanAlfa
        : null;

    final dHatasi = D != null && dMinLimit > 0 && D < dMinLimit;
    final dUyari = !dHatasi && D != null && dMinOneri > 0 && D < dMinOneri;

    final nUyari = n > 3;

    double? lMin;

    double? olduSarimBoyu;

    if (D != null && halatBoyu != null && d > 0 && n >= 1 && !dHatasi) {
      olduSarimBoyu = 2 * 3.14159 * (D + d);

      final toplamHalat = halatBoyu + olduSarimBoyu;

      lMin = toplamHalat * d / (3.14159 * n * (D + n * d));
    }

    final lHatasi = lMin != null && lMaxFleet != null && lMin > lMaxFleet;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        const _HesapUyariBandi(),

        // FormÃ¼l kutusu
        Container(
          width: double.infinity,

          padding: const EdgeInsets.all(12),

          decoration: BoxDecoration(
            color: _kTeal.withOpacity(0.07),

            borderRadius: BorderRadius.circular(10),

            border: Border.all(color: _kTeal.withOpacity(0.25)),
          ),

          child: const Text(
            'D_min = e × d  (ISO 4308-1 Tablo 1)  |  L_min = (L_halat + L_ölü) × d / (π × n × (D + n×d))\n'
            'L_max = 2 × A × tan(α)  |  α_yivli = 1°30′  |  α_yivsiz = 2°00′  (ISO 4308-1 §6.4.1)',

            style: TextStyle(
              fontFamily: 'monospace',

              fontSize: 10,

              color: _kTeal,

              height: 1.6,
            ),
          ),
        ),

        const SizedBox(height: 16),

        // â”€â”€ SÄ±nÄ±r deÄŸerleri Ã¶zet tablosu â”€â”€
        Container(
          width: double.infinity,

          padding: const EdgeInsets.all(10),

          decoration: BoxDecoration(
            color: Colors.white,

            borderRadius: BorderRadius.circular(8),

            border: Border.all(color: const Color(0xFFBAE6FD)),
          ),

          child: Column(
            children: [
              const Padding(
                padding: EdgeInsets.only(bottom: 6),

                child: Row(
                  children: [
                    Expanded(
                      flex: 3,

                      child: Text(
                        'Parametre',

                        style: TextStyle(
                          fontSize: 10.5,

                          fontWeight: FontWeight.w700,

                          color: Color(0xFF374151),
                        ),
                      ),
                    ),

                    Expanded(
                      flex: 2,

                      child: Text(
                        'Min',

                        textAlign: TextAlign.center,

                        style: TextStyle(
                          fontSize: 10.5,

                          fontWeight: FontWeight.w700,

                          color: Color(0xFF374151),
                        ),
                      ),
                    ),

                    Expanded(
                      flex: 2,

                      child: Text(
                        'Max',

                        textAlign: TextAlign.center,

                        style: TextStyle(
                          fontSize: 10.5,

                          fontWeight: FontWeight.w700,

                          color: Color(0xFF374151),
                        ),
                      ),
                    ),

                    Expanded(
                      flex: 2,

                      child: Text(
                        'Kaynak',

                        textAlign: TextAlign.end,

                        style: TextStyle(
                          fontSize: 10.5,

                          fontWeight: FontWeight.w700,

                          color: Color(0xFF374151),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              Divider(height: 1, color: const Color(0xFFBAE6FD)),

              const SizedBox(height: 4),

              _sinirSatiri(
                'Önerilen D\n(Tablo 23)',

                dMinOneri > 0
                    ? '${dMinOneri.toStringAsFixed(0)} mm\n(${kat.onerilendDd} × d)'
                    : '${kat.onerilendDd} × d',

                'Tanımlanmaz',

                'Tablo 23\nD/d ilişkisi',

                dUyari,
              ),

              _sinirSatiri(
                'Minimum D\n(Tablo 23)',

                kat.minimumdDd != null
                    ? (dMinLimit > 0
                          ? '${dMinLimit.toStringAsFixed(0)} mm\n(${kat.minimumdDd} × d)'
                          : '${kat.minimumdDd} × d')
                    : '—',

                'Tanımlanmaz',

                'Tablo 23\nD/d ilişkisi',

                dHatasi,
              ),

              _sinirSatiri(
                'Kat sayısı n',

                '1',

                '3 kat',

                'ISO 4308-2\nMd. 5.7',

                nUyari,
              ),

              _sinirSatiri(
                'Tambur boyu L\n(filo açısı kısıtı)',

                '—',

                'L ≤ 2·A·tan(α)',

                'ISO 4308-1\nMd. 6.4.1',

                false,
              ),

              _sinirSatiri(
                'Filo açısı α',

                '—',

                _yivliTambur ? '1° 30′' : '2° 00′',

                _yivliTambur ? 'Yivli\ntambur' : 'Yivsiz\ntambur',

                false,
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),

        // KonstrÃ¼ksiyon seÃ§imi
        DropdownButtonFormField<String>(
          value: _konstruksiyon,

          decoration: InputDecoration(
            labelText: 'Halat Konstrüksiyonu',

            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),

            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,

              vertical: 12,
            ),
          ),

          items: _halatDdMap.keys
              .map((k) => DropdownMenuItem(value: k, child: Text(k)))
              .toList(),

          onChanged: (v) => setState(() => _konstruksiyon = v!),
        ),

        const SizedBox(height: 10),

        // Tambur tipi
        Row(
          children: [
            const Text(
              'Tambur tipi:',

              style: TextStyle(
                fontSize: 12,

                fontWeight: FontWeight.w600,

                color: Color(0xFF374151),
              ),
            ),

            const SizedBox(width: 10),

            _tamburTipiBtn('Yivli', true),

            const SizedBox(width: 8),

            _tamburTipiBtn('Yivsiz', false),
          ],
        ),

        const SizedBox(height: 14),

        // GiriÅŸ alanlarÄ± satÄ±r 1
        Row(
          children: [
            Expanded(
              child: _tamburInput(
                ctrl: _dCtrl,

                etiket: 'Halat çapı d',

                birim: 'mm',

                ipucu: 'örn. 16',

                hata: null,

                helper: null,

                onChanged: (_) => setState(() {}),
              ),
            ),

            const SizedBox(width: 10),

            Expanded(
              child: _tamburInput(
                ctrl: _tamburCtrl,

                etiket: 'Tambur çapı D',

                birim: 'mm',

                ipucu: 'örn. 400',

                hata: dHatasi
                    ? '< min ${dMinLimit.toStringAsFixed(0)} mm'
                    : (dUyari
                          ? '< önerilen ${dMinOneri.toStringAsFixed(0)} mm'
                          : null),

                helper: dMinLimit > 0
                    ? 'Min: ${dMinLimit.toStringAsFixed(0)} mm  |  Önerilen: ${dMinOneri.toStringAsFixed(0)} mm'
                    : (dMinOneri > 0
                          ? 'Önerilen: ${dMinOneri.toStringAsFixed(0)} mm'
                          : null),

                onChanged: (_) => setState(() {}),
              ),
            ),
          ],
        ),

        const SizedBox(height: 10),

        // GiriÅŸ alanlarÄ± satÄ±r 2
        Row(
          children: [
            Expanded(
              child: _tamburInput(
                ctrl: _halatUzCtrl,

                etiket: 'Halat uzunluğu',

                birim: 'm',

                ipucu: 'örn. 32',

                hata: null,

                helper: '2 ölü sarım otomatik eklenir',

                onChanged: (_) => setState(() {}),
              ),
            ),

            const SizedBox(width: 10),

            Expanded(
              child: _tamburInput(
                ctrl: _katSayisiCtrl,

                etiket: 'Kat sayısı n',

                birim: '',

                ipucu: '1',

                hata: nUyari ? 'Max 3 kat' : null,

                helper: 'ISO 4308-2 Max: 3',

                onChanged: (_) => setState(() {}),
              ),
            ),
          ],
        ),

        const SizedBox(height: 10),

        _tamburInput(
          ctrl: _mesafeCtrl,

          etiket: 'Tambur–makara merkez mesafesi A',

          birim: 'mm',

          ipucu: 'örn. 3000  (filo açısı için)',

          hata: null,

          helper: 'Tambur ekseni → ilk makara (opsiyonel)',

          onChanged: (_) => setState(() {}),
        ),

        const SizedBox(height: 20),

        // â”€â”€ SonuÃ§lar (canlÄ± hesaplama) â”€â”€
        if (lMin != null) ...[
          Container(
            width: double.infinity,

            padding: const EdgeInsets.all(14),

            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [_kTeal, const Color(0xFF14B8A6)],
              ),

              borderRadius: BorderRadius.circular(12),
            ),

            child: Column(
              children: [
                const Text(
                  'TAMBUR BOYUTU SONUCU',

                  style: TextStyle(
                    color: Colors.white70,

                    fontSize: 11,

                    fontWeight: FontWeight.w600,

                    letterSpacing: 1.2,
                  ),
                ),

                const SizedBox(height: 12),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,

                  children: [
                    _tamburSonucKutu(
                      etiket: 'Min. Tambur Boyu L',

                      deger: '${lMin.toStringAsFixed(0)} mm',
                    ),

                    Container(width: 1, height: 40, color: Colors.white30),

                    _tamburSonucKutu(
                      etiket: 'Kullanılabilir Halat',

                      deger: '${(halatBoyu! / 1000).toStringAsFixed(2)} m',
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                Divider(color: Colors.white.withOpacity(0.3)),

                const SizedBox(height: 6),

                Text(
                  '+ 2 ölü sarım: ${(olduSarimBoyu! / 1000).toStringAsFixed(2)} m  |  '
                  'Toplam: ${((halatBoyu + olduSarimBoyu) / 1000).toStringAsFixed(2)} m\n'
                  'D = ${D!.toStringAsFixed(0)} mm  |  $n kat  |  d = ${d.toStringAsFixed(0)} mm',

                  style: const TextStyle(
                    fontSize: 10.5,

                    color: Colors.white70,

                    fontFamily: 'monospace',

                    height: 1.5,
                  ),

                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),

          // Filo aÃ§Ä±sÄ± kontrolÃ¼
          if (lMaxFleet != null) ...[
            Builder(
              builder: (ctx) {
                final asim = lMin! > lMaxFleet!;

                return Container(
                  width: double.infinity,

                  padding: const EdgeInsets.all(12),

                  decoration: BoxDecoration(
                    color: asim
                        ? const Color(0xFFFEF2F2)
                        : const Color(0xFFF0FFF4),

                    borderRadius: BorderRadius.circular(10),

                    border: Border.all(
                      color: asim
                          ? const Color(0xFFFCA5A5)
                          : const Color(0xFF86EFAC),
                    ),
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Row(
                        children: [
                          Icon(
                            asim
                                ? Icons.error_rounded
                                : Icons.check_circle_rounded,

                            size: 15,

                            color: asim
                                ? const Color(0xFFDC2626)
                                : const Color(0xFF16A34A),
                          ),

                          const SizedBox(width: 6),

                          Text(
                            'Filo açısı kontrolü  (ISO 4308-1 Md. 6.4.1)',

                            style: TextStyle(
                              fontSize: 12,

                              fontWeight: FontWeight.w700,

                              color: asim
                                  ? const Color(0xFF991B1B)
                                  : const Color(0xFF166534),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 6),

                      Text(
                        'L_max = 2 × ${A!.toStringAsFixed(0)} × ${tanAlfa.toStringAsFixed(5)} = ${lMaxFleet.toStringAsFixed(0)} mm\n'
                        '${asim ? "L_hesap = ${lMin!.toStringAsFixed(0)} mm > L_max → filo açısı aşılıyor!" : "L_hesap = ${lMin!.toStringAsFixed(0)} mm ≤ L_max → uygun."}',

                        style: TextStyle(
                          fontSize: 11.5,

                          fontFamily: 'monospace',

                          color: asim
                              ? const Color(0xFFDC2626)
                              : const Color(0xFF16A34A),

                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],

          // Önerilen D/d uyarısı (minimum üstünde ama önerilen altında)
          if (dUyari) ...[
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFFFFBEB),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: const Color(0xFFFCD34D)),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.warning_amber_rounded,
                    size: 15,
                    color: Color(0xFFD97706),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Tambur çapı minimum değerin üzerinde ancak önerilen D/d = ${kat.onerilendDd} × d = ${dMinOneri.toStringAsFixed(0)} mm değerinin altında.\n'
                      'Uzun vadeli kullanım için önerilen değer tercih edilmelidir. (Tablo 23)',
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF92400E),
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ] else if (D != null && dHatasi) ...[
          Container(
            padding: const EdgeInsets.all(12),

            decoration: BoxDecoration(
              color: const Color(0xFFFEF2F2),

              borderRadius: BorderRadius.circular(10),

              border: Border.all(color: const Color(0xFFFCA5A5)),
            ),

            child: const Row(
              children: [
                Icon(Icons.error_rounded, size: 14, color: Color(0xFFDC2626)),

                SizedBox(width: 8),

                Expanded(
                  child: Text(
                    'Tambur çapı Tablo 23 minimum D/d değerinin altında — '
                    'tambur boyu hesabı yapılamaz.',

                    style: TextStyle(fontSize: 12, color: Color(0xFF991B1B)),
                  ),
                ),
              ],
            ),
          ),
        ] else if (d > 0) ...[
          Container(
            padding: const EdgeInsets.all(12),

            decoration: BoxDecoration(
              color: _kTeal.withOpacity(0.07),

              borderRadius: BorderRadius.circular(10),

              border: Border.all(color: _kTeal.withOpacity(0.25)),
            ),

            child: Text(
              'Tambur çapı D, halat uzunluğu ve kat sayısını girerek\ncanlı hesaplama yapabilirsiniz.',

              style: TextStyle(
                fontSize: 12,

                color: Colors.grey[600],

                height: 1.5,
              ),

              textAlign: TextAlign.center,
            ),
          ),
        ],
      ],
    );
  }

  Widget _sinirSatiri(
    String parametre,

    String min,

    String max,

    String kaynak,

    bool hata,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Expanded(
            flex: 3,

            child: Text(
              parametre,

              style: TextStyle(
                fontSize: 11,

                height: 1.4,

                color: hata ? const Color(0xFFDC2626) : const Color(0xFF374151),

                fontWeight: hata ? FontWeight.w700 : FontWeight.normal,
              ),
            ),
          ),

          Expanded(
            flex: 2,

            child: Text(
              min,

              textAlign: TextAlign.center,

              style: const TextStyle(
                fontSize: 11,

                fontFamily: 'monospace',

                color: Color(0xFF374151),

                height: 1.4,
              ),
            ),
          ),

          Expanded(
            flex: 2,

            child: Text(
              max,

              textAlign: TextAlign.center,

              style: TextStyle(
                fontSize: 11,

                fontFamily: 'monospace',

                color: hata ? const Color(0xFFDC2626) : const Color(0xFF374151),

                fontWeight: hata ? FontWeight.w700 : FontWeight.normal,

                height: 1.4,
              ),
            ),
          ),

          Expanded(
            flex: 2,

            child: Text(
              kaynak,

              textAlign: TextAlign.end,

              style: const TextStyle(
                fontSize: 9.5,

                color: Color(0xFF94A3B8),

                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _tamburInput({
    required TextEditingController ctrl,

    required String etiket,

    required String birim,

    required String ipucu,

    required String? hata,

    required String? helper,

    required void Function(String) onChanged,
  }) {
    final isHata = hata != null;

    return TextFormField(
      controller: ctrl,

      keyboardType: const TextInputType.numberWithOptions(decimal: true),

      inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]'))],

      onChanged: onChanged,

      decoration: InputDecoration(
        labelText: etiket,

        hintText: ipucu,

        suffixText: birim.isEmpty ? null : birim,

        errorText: hata,

        helperText: helper,

        helperStyle: const TextStyle(fontSize: 10, color: Color(0xFF64748B)),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),

          borderSide: BorderSide(
            color: isHata ? const Color(0xFFDC2626) : const Color(0xFFCBD5E1),
          ),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),

          borderSide: BorderSide(
            color: isHata ? const Color(0xFFDC2626) : _kTeal,

            width: 2,
          ),
        ),

        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),

          borderSide: const BorderSide(color: Color(0xFFDC2626)),
        ),

        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),

          borderSide: const BorderSide(color: Color(0xFFDC2626), width: 2),
        ),

        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,

          vertical: 10,
        ),
      ),
    );
  }

  Widget _tamburSonucKutu({required String etiket, required String deger}) {
    return Column(
      children: [
        Text(
          deger,

          style: const TextStyle(
            color: Colors.white,

            fontSize: 18,

            fontWeight: FontWeight.w800,

            fontFamily: 'monospace',
          ),
        ),

        const SizedBox(height: 4),

        Text(
          etiket,

          style: const TextStyle(color: Colors.white70, fontSize: 11),

          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

// â”€â”€â”€ Sehim Hesap BÃ¶lÃ¼mÃ¼ (FEM 1.001 / EN 13001) â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

class _SehimHesapBolumu extends StatefulWidget {
  const _SehimHesapBolumu();

  @override
  State<_SehimHesapBolumu> createState() => _SehimHesapBolumuState();
}

class _SehimHesapBolumuState extends State<_SehimHesapBolumu> {
  static const Color _kTeal = Color(0xFF0F766E);

  // Standart profil tablosu â€” Ix deÄŸerleri (cmâ´)

  static const Map<String, double> _profiller = {
    'Manuel giriş': 0,

    '── IPE Profiller ──': -1,

    'IPE 80': 80.1,

    'IPE 100': 171.0,

    'IPE 120': 318.0,

    'IPE 140': 541.0,

    'IPE 160': 869.0,

    'IPE 180': 1317.0,

    'IPE 200': 1943.0,

    'IPE 220': 2772.0,

    'IPE 240': 3892.0,

    'IPE 270': 5790.0,

    'IPE 300': 8356.0,

    'IPE 330': 11770.0,

    'IPE 360': 16270.0,

    'IPE 400': 23130.0,

    'IPE 450': 33740.0,

    'IPE 500': 48200.0,

    'IPE 550': 67120.0,

    'IPE 600': 92080.0,

    '── HEA Profiller ──': -1,

    'HEA 100': 349.2,

    'HEA 120': 606.2,

    'HEA 140': 1033.0,

    'HEA 160': 1673.0,

    'HEA 180': 2510.0,

    'HEA 200': 3692.0,

    'HEA 220': 5410.0,

    'HEA 240': 7763.0,

    'HEA 260': 10450.0,

    'HEA 280': 13670.0,

    'HEA 300': 18260.0,

    '── HEB Profiller ──': -1,

    'HEB 100': 449.5,

    'HEB 120': 864.4,

    'HEB 140': 1509.0,

    'HEB 160': 2492.0,

    'HEB 180': 3831.0,

    'HEB 200': 5696.0,

    'HEB 220': 8091.0,

    'HEB 240': 11260.0,

    'HEB 260': 14920.0,

    'HEB 280': 19270.0,

    'HEB 300': 25170.0,
  };

  // Mesnet tipi

  String _mesnetTipi = 'Tek Kiriş';

  // YÃ¼k tipi

  String _yukTipi = 'Merkezi Nokta Yükü';

  // Profil tÃ¼rÃ¼: 'standart' | 'kutu'

  String _profilTuru = 'standart';

  // Profil

  String _secilenProfil = 'Manuel giriş';

  final _lCtrl = TextEditingController();

  final _pCtrl = TextEditingController(); // t

  final _iCtrl = TextEditingController(); // cmâ´ (manuel)

  final _limitCtrl = TextEditingController(); // L/xxx

  final _psiCtrl = TextEditingController(text: '1.0'); // Ïˆ katsayÄ±sÄ±

  // Kutu profil boyutlarÄ±

  final _bCtrl = TextEditingController(); // DÄ±ÅŸ geniÅŸlik B (mm)

  final _hCtrl = TextEditingController(); // DÄ±ÅŸ yÃ¼kseklik H (mm)

  final _t1Ctrl = TextEditingController(); // FlanÅŸ et kalÄ±nlÄ±ÄŸÄ± tf (mm)

  final _t2Ctrl = TextEditingController(); // GÃ¶vde et kalÄ±nlÄ±ÄŸÄ± tw (mm)

  final _formKey = GlobalKey<FormState>();

  // YÃ¼k kombinasyonu: 'Karakteristik' | 'Sık Tekrarlanan' | 'Yarı Kalıcı'

  String _yukKombinasyonu = 'Karakteristik';

  double? _sehim; // Î´_k â€” karakteristik yÃ¼k altÄ±nda sehim (mm)

  double? _sehimEfektif; // Î´_eff = Ïˆ Ã— Î´_k (mm)

  double? _limitMm;

  String? _durum;

  @override
  void dispose() {
    _lCtrl.dispose();

    _pCtrl.dispose();

    _iCtrl.dispose();

    _limitCtrl.dispose();

    _psiCtrl.dispose();

    _bCtrl.dispose();

    _hCtrl.dispose();

    _t1Ctrl.dispose();

    _t2Ctrl.dispose();

    super.dispose();
  }

  // Profil seÃ§ildiÄŸinde I deÄŸerini Ã¶nceden doldur

  void _profilSecildi(String? v) {
    if (v == null) return;

    setState(() {
      _secilenProfil = v;

      final ival = _profiller[v]!;

      if (ival > 0) {
        _iCtrl.text = ival.toStringAsFixed(1);
      } else if (v == 'Manuel giriş') {
        _iCtrl.clear();
      }

      _sehim = null;
    });
  }

  // Kutu profil Ix hesabÄ±

  void _kutuProfildenI() {
    final B = double.tryParse(_bCtrl.text.replaceAll(',', '.'));

    final H = double.tryParse(_hCtrl.text.replaceAll(',', '.'));

    final tf = double.tryParse(_t1Ctrl.text.replaceAll(',', '.'));

    final tw = double.tryParse(_t2Ctrl.text.replaceAll(',', '.'));

    if (B == null || H == null || tf == null || tw == null) return;

    if (tf >= H / 2 || tw >= B / 2) return;

    // Ix = BÂ·HÂ³/12 âˆ’ (B-2Â·tw)Â·(H-2Â·tf)Â³/12  [mmâ´ â†’ cmâ´]

    final ixMm4 =
        (B * H * H * H / 12.0) -
        ((B - 2 * tw) * (H - 2 * tf) * (H - 2 * tf) * (H - 2 * tf) / 12.0);

    final ixCm4 = ixMm4 / 10000.0;

    setState(() => _iCtrl.text = ixCm4.toStringAsFixed(1));
  }

  void _hesapla() {
    if (_profilTuru == 'kutu') _kutuProfildenI();

    if (!_formKey.currentState!.validate()) return;

    final L = double.parse(_lCtrl.text.replaceAll(',', '.')) * 1000; // m â†’ mm

    // Nokta yÃ¼kÃ¼ tonne girilir (1 t = 9.81 kN = 9810 N)

    final P = double.parse(_pCtrl.text.replaceAll(',', '.')) * 9810; // t â†’ N

    final I =
        double.parse(_iCtrl.text.replaceAll(',', '.')) *
        10000; // cmâ´ â†’ mmâ´

    const E = 210000.0; // N/mm²

    final limitStr = _limitCtrl.text.trim();

    final limitN = double.tryParse(limitStr);

    double sehim;

    // FormÃ¼ller â€” merkezi nokta yÃ¼kÃ¼

    // Tek KiriÅŸ:  Î´ = PLÂ³/48EI

    // Ã‡ift KiriÅŸ: Î´ = PLÂ³/96EI (P/2 her kiriÅŸe)

    // Pergel:     Î´ = PLÂ³/3EI  (bir uÃ§ ankastre, serbest uca uÃ§ yÃ¼k)

    if (_mesnetTipi == 'Tek Kiriş') {
      sehim = (P * L * L * L) / (48.0 * E * I);
    } else if (_mesnetTipi == 'Çift Kiriş') {
      sehim = (P * L * L * L) / (96.0 * E * I);
    } else {
      // Pergel

      sehim = (P * L * L * L) / (3.0 * E * I);
    }

    final limitMm = limitN != null && limitN > 0 ? L / limitN : null;

    final psi = double.tryParse(_psiCtrl.text.replaceAll(',', '.')) ?? 1.0;

    final sehimEfektif = sehim * psi;

    final kontrolSehim = _yukKombinasyonu == 'Karakteristik'
        ? sehim
        : sehimEfektif;

    setState(() {
      _sehim = sehim;

      _sehimEfektif = sehimEfektif;

      _limitMm = limitMm;

      _durum = limitMm != null
          ? (kontrolSehim <= limitMm ? 'UYGUN' : 'SINIR AŞILDI')
          : null;
    });
  }

  void _limitGuncelle() {
    if (_sehim == null) return;

    final L = double.tryParse(_lCtrl.text.replaceAll(',', '.'));

    if (L == null || L <= 0) return;

    final Lmm = L * 1000;

    final limitN = double.tryParse(_limitCtrl.text.trim());

    final limitMm = limitN != null && limitN > 0 ? Lmm / limitN : null;

    final psi = double.tryParse(_psiCtrl.text.replaceAll(',', '.')) ?? 1.0;

    final kontrolSehim = _yukKombinasyonu == 'Karakteristik'
        ? _sehim!
        : _sehim! * psi;

    setState(() {
      _limitMm = limitMm;

      _sehimEfektif = _sehim! * psi;

      _durum = limitMm != null
          ? (kontrolSehim <= limitMm ? 'UYGUN' : 'SINIR AŞILDI')
          : null;
    });
  }

  String? _sayiDogrula(String? v) {
    if (v == null || v.trim().isEmpty) return 'Zorunlu alan';

    if (double.tryParse(v.replaceAll(',', '.')) == null) {
      return 'Geçerli sayı girin';
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          // FormÃ¼l kutusu
          const _HesapUyariBandi(),

          Container(
            width: double.infinity,

            padding: const EdgeInsets.all(12),

            decoration: BoxDecoration(
              color: _kTeal.withOpacity(0.07),

              borderRadius: BorderRadius.circular(10),

              border: Border.all(color: _kTeal.withOpacity(0.25)),
            ),

            child: const Text(
              'Tek Kiriş:  δ = P·L³ / (48·E·I)\n'
              'Çift Kiriş: δ = P·L³ / (96·E·I)  [P/2 her kiriş]\n'
              'Pergel:     δ = P·L³ / (3·E·I)   [ankastre+serbest uç]\n'
              'P [t→N: ×9810]  L [m→mm: ×1000]  I [cm⁴→mm⁴: ×10000]\n'
              'E_çelik = 210 000 N/mm²',

              style: TextStyle(
                fontFamily: 'monospace',

                fontSize: 10,

                color: _kTeal,

                height: 1.65,
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Mesnet tipi
          const Text(
            'Kiriş Tipi',

            style: TextStyle(
              fontSize: 12,

              fontWeight: FontWeight.w700,

              color: Color(0xFF374151),
            ),
          ),

          const SizedBox(height: 8),

          Row(
            children: [
              for (final tip in ['Tek Kiriş', 'Çift Kiriş', 'Pergel'])
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(right: 8),

                    child: GestureDetector(
                      onTap: () => setState(() {
                        _mesnetTipi = tip;

                        _sehim = null;
                      }),

                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 150),

                        padding: const EdgeInsets.fromLTRB(8, 10, 8, 8),

                        decoration: BoxDecoration(
                          color: _mesnetTipi == tip ? _kTeal : Colors.white,

                          borderRadius: BorderRadius.circular(8),

                          border: Border.all(
                            color: _mesnetTipi == tip
                                ? _kTeal
                                : const Color(0xFFCBD5E1),

                            width: _mesnetTipi == tip ? 2 : 1,
                          ),
                        ),

                        child: Column(
                          children: [
                            SizedBox(
                              height: 64,

                              width: double.infinity,

                              child: CustomPaint(
                                painter: _SehimMesnetPainter(
                                  kiristipi: tip == 'Tek Kiriş'
                                      ? 'tek'
                                      : tip == 'Çift Kiriş'
                                      ? 'cift'
                                      : 'pergel',

                                  color: _mesnetTipi == tip
                                      ? Colors.white
                                      : _kTeal,
                                ),
                              ),
                            ),

                            const SizedBox(height: 4),

                            Text(
                              tip,

                              textAlign: TextAlign.center,

                              style: TextStyle(
                                fontSize: 12,

                                fontWeight: FontWeight.w700,

                                color: _mesnetTipi == tip
                                    ? Colors.white
                                    : const Color(0xFF374151),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),

          const SizedBox(height: 14),

          const SizedBox(height: 14),

          // â”€â”€ Profil Tipi SeÃ§imi â”€â”€
          const Text(
            'Profil Tipi',

            style: TextStyle(
              fontSize: 12,

              fontWeight: FontWeight.w700,

              color: Color(0xFF374151),
            ),
          ),

          const SizedBox(height: 8),

          Row(
            children: [
              for (final entry in [
                (
                  'standart',

                  'Hadde Profil\n(IPE/HEA/HEB)',

                  _ProfilSekliTip.ipe,
                ),

                ('kutu', 'Kutu Profil\n(Kaynaklı)', _ProfilSekliTip.kutu),
              ])
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(right: 8),

                    child: GestureDetector(
                      onTap: () => setState(() {
                        _profilTuru = entry.$1;

                        _sehim = null;

                        _iCtrl.clear();
                      }),

                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 150),

                        padding: const EdgeInsets.fromLTRB(8, 10, 8, 8),

                        decoration: BoxDecoration(
                          color: _profilTuru == entry.$1
                              ? _kTeal
                              : Colors.white,

                          borderRadius: BorderRadius.circular(8),

                          border: Border.all(
                            color: _profilTuru == entry.$1
                                ? _kTeal
                                : const Color(0xFFCBD5E1),

                            width: _profilTuru == entry.$1 ? 2 : 1,
                          ),
                        ),

                        child: Column(
                          children: [
                            SizedBox(
                              height: 60,

                              width: double.infinity,

                              child: CustomPaint(
                                painter: _ProfilSekliPainter(
                                  tip: entry.$3,

                                  color: _profilTuru == entry.$1
                                      ? Colors.white
                                      : _kTeal,
                                ),
                              ),
                            ),

                            const SizedBox(height: 4),

                            Text(
                              entry.$2,

                              textAlign: TextAlign.center,

                              style: TextStyle(
                                fontSize: 11,

                                fontWeight: FontWeight.w700,

                                height: 1.35,

                                color: _profilTuru == entry.$1
                                    ? Colors.white
                                    : const Color(0xFF374151),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),

          const SizedBox(height: 14),

          // â”€â”€ Hadde Profil seÃ§imi â”€â”€
          if (_profilTuru == 'standart') ...[
            DropdownButtonFormField<String>(
              value: _secilenProfil,

              decoration: InputDecoration(
                labelText: 'Profil Seçimi',

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),

                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 14,

                  vertical: 12,
                ),
              ),

              items: _profiller.entries.map((e) {
                if (e.value == -1) {
                  return DropdownMenuItem<String>(
                    enabled: false,

                    value: e.key,

                    child: Text(
                      e.key,

                      style: const TextStyle(
                        fontSize: 11,

                        color: Color(0xFF0369A1),

                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  );
                }

                return DropdownMenuItem<String>(
                  value: e.key,

                  child: Text(
                    e.key == 'Manuel giriş'
                        ? 'Manuel giriş (I değerini elle girin)'
                        : '${e.key}  —  Ix = ${e.value.toStringAsFixed(1)} cm⁴',

                    style: const TextStyle(fontSize: 13),
                  ),
                );
              }).toList(),

              onChanged: _profilSecildi,
            ),

            const SizedBox(height: 12),
          ],

          // â”€â”€ Kutu profil boyut giriÅŸleri â”€â”€
          if (_profilTuru == 'kutu') ...[
            Container(
              padding: const EdgeInsets.all(12),

              decoration: BoxDecoration(
                color: _kTeal.withOpacity(0.06),

                borderRadius: BorderRadius.circular(10),

                border: Border.all(color: _kTeal.withOpacity(0.2)),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Row(
                    children: [
                      // Kutu kesit ÅŸemasÄ±
                      SizedBox(
                        width: 100,

                        height: 100,

                        child: CustomPaint(
                          painter: _ProfilSekliPainter(
                            tip: _ProfilSekliTip.kutuDetay,

                            color: _kTeal,
                          ),
                        ),
                      ),

                      const SizedBox(width: 12),

                      const Expanded(
                        child: Text(
                          'Ix = B·H³/12 − (B−2tw)·(H−2tf)³/12\n\n'
                          'B  : Dış genişlik (mm)\n'
                          'H  : Dış yükseklik (mm)\n'
                          'tf  : Flanş et kalınlığı (mm)\n'
                          'tw : Gövde et kalınlığı (mm)',

                          style: TextStyle(
                            fontFamily: 'monospace',

                            fontSize: 10,

                            color: Color(0xFF0F766E),

                            height: 1.6,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _bCtrl,

                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),

                          inputFormatters: [
                            FilteringTextInputFormatter.allow(
                              RegExp(r'[0-9.,]'),
                            ),
                          ],

                          validator: _profilTuru == 'kutu'
                              ? _sayiDogrula
                              : null,

                          decoration: InputDecoration(
                            labelText: 'B',

                            suffixText: 'mm',

                            hintText: 'örn. 300',

                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),

                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 12,

                              vertical: 10,
                            ),
                          ),

                          onChanged: (_) => _kutuProfildenI(),
                        ),
                      ),

                      const SizedBox(width: 8),

                      Expanded(
                        child: TextFormField(
                          controller: _hCtrl,

                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),

                          inputFormatters: [
                            FilteringTextInputFormatter.allow(
                              RegExp(r'[0-9.,]'),
                            ),
                          ],

                          validator: _profilTuru == 'kutu'
                              ? _sayiDogrula
                              : null,

                          decoration: InputDecoration(
                            labelText: 'H',

                            suffixText: 'mm',

                            hintText: 'örn. 400',

                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),

                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 12,

                              vertical: 10,
                            ),
                          ),

                          onChanged: (_) => _kutuProfildenI(),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _t1Ctrl,

                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),

                          inputFormatters: [
                            FilteringTextInputFormatter.allow(
                              RegExp(r'[0-9.,]'),
                            ),
                          ],

                          validator: _profilTuru == 'kutu'
                              ? _sayiDogrula
                              : null,

                          decoration: InputDecoration(
                            labelText: 'tf (flanş)',

                            suffixText: 'mm',

                            hintText: 'örn. 10',

                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),

                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 12,

                              vertical: 10,
                            ),
                          ),

                          onChanged: (_) => _kutuProfildenI(),
                        ),
                      ),

                      const SizedBox(width: 8),

                      Expanded(
                        child: TextFormField(
                          controller: _t2Ctrl,

                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),

                          inputFormatters: [
                            FilteringTextInputFormatter.allow(
                              RegExp(r'[0-9.,]'),
                            ),
                          ],

                          validator: _profilTuru == 'kutu'
                              ? _sayiDogrula
                              : null,

                          decoration: InputDecoration(
                            labelText: 'tw (gövde)',

                            suffixText: 'mm',

                            hintText: 'örn. 8',

                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),

                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 12,

                              vertical: 10,
                            ),
                          ),

                          onChanged: (_) => _kutuProfildenI(),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),
          ],

          // Atalet momenti (her iki modda da)
          TextFormField(
            controller: _iCtrl,

            keyboardType: const TextInputType.numberWithOptions(decimal: true),

            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
            ],

            validator: _sayiDogrula,

            decoration: InputDecoration(
              labelText: 'Atalet Momenti  Ix',

              suffixText: 'cm⁴',

              hintText: 'örn. 5790',

              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),

              contentPadding: const EdgeInsets.symmetric(
                horizontal: 14,

                vertical: 12,
              ),

              helperText: 'Profil seçildiğinde otomatik dolar',

              helperStyle: const TextStyle(
                fontSize: 10,

                color: Color(0xFF64748B),
              ),
            ),
          ),

          const SizedBox(height: 12),

          // AÃ§Ä±klÄ±k
          TextFormField(
            controller: _lCtrl,

            keyboardType: const TextInputType.numberWithOptions(decimal: true),

            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
            ],

            validator: _sayiDogrula,

            decoration: InputDecoration(
              labelText: _mesnetTipi == 'Pergel'
                  ? 'Pergel Uzunluğu  L'
                  : 'Açıklık  L',

              suffixText: 'm',

              hintText: 'örn. 6',

              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),

              contentPadding: const EdgeInsets.symmetric(
                horizontal: 14,

                vertical: 12,
              ),
            ),
          ),

          const SizedBox(height: 12),

          // YÃ¼k
          TextFormField(
            controller: _pCtrl,

            keyboardType: const TextInputType.numberWithOptions(decimal: true),

            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
            ],

            validator: _sayiDogrula,

            decoration: InputDecoration(
              labelText: 'Nokta Yükü  P',

              suffixText: 't',

              hintText: 'örn. 5',

              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),

              contentPadding: const EdgeInsets.symmetric(
                horizontal: 14,

                vertical: 12,
              ),

              helperText: '1 t = 9.81 kN olarak hesaplanır',

              helperStyle: const TextStyle(
                fontSize: 10,

                color: Color(0xFF64748B),
              ),
            ),
          ),

          const SizedBox(height: 16),

          // â”€â”€ YÃ¼k Kombinasyonu (EN 1990) â”€â”€
          const Text(
            'Yük Kombinasyonu  (EN 1990)',

            style: TextStyle(
              fontSize: 12,

              fontWeight: FontWeight.w700,

              color: Color(0xFF374151),
            ),
          ),

          const SizedBox(height: 6),

          Container(
            padding: const EdgeInsets.all(10),

            decoration: BoxDecoration(
              color: _kTeal.withOpacity(0.05),

              borderRadius: BorderRadius.circular(10),

              border: Border.all(color: _kTeal.withOpacity(0.2)),
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                for (final item in [
                  (
                    'Karakteristik',

                    '1.0',

                    'Fd = P',

                    'Nadir oluşan maksimum yük — ψ = 1.0',
                  ),

                  (
                    'Sık Tekrarlanan',

                    '0.7',

                    'Fd = ψ₁ · P',

                    'Zaman zaman oluşan yük — tipik ψ₁ = 0.5 … 0.7',
                  ),

                  (
                    'Yarı Kalıcı',

                    '0.5',

                    'Fd = ψ₂ · P',

                    'Uzun süreli ortalama yük — tipik ψ₂ = 0.2 … 0.6',
                  ),
                ])
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        _yukKombinasyonu = item.$1;

                        _psiCtrl.text = item.$2;

                        _sehim = null;

                        _sehimEfektif = null;
                      });
                    },

                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 120),

                      margin: const EdgeInsets.only(bottom: 5),

                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,

                        vertical: 8,
                      ),

                      decoration: BoxDecoration(
                        color: _yukKombinasyonu == item.$1
                            ? _kTeal
                            : Colors.white,

                        borderRadius: BorderRadius.circular(8),

                        border: Border.all(
                          color: _yukKombinasyonu == item.$1
                              ? _kTeal
                              : const Color(0xFFD1FAE5),

                          width: _yukKombinasyonu == item.$1 ? 2 : 1,
                        ),
                      ),

                      child: Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Text(
                                item.$1,

                                style: TextStyle(
                                  fontSize: 12,

                                  fontWeight: FontWeight.w800,

                                  color: _yukKombinasyonu == item.$1
                                      ? Colors.white
                                      : const Color(0xFF374151),
                                ),
                              ),

                              Text(
                                item.$3,

                                style: TextStyle(
                                  fontSize: 10.5,

                                  fontFamily: 'monospace',

                                  color: _yukKombinasyonu == item.$1
                                      ? Colors.white70
                                      : _kTeal,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(width: 10),

                          Expanded(
                            child: Text(
                              item.$4,

                              style: TextStyle(
                                fontSize: 10,

                                height: 1.3,

                                color: _yukKombinasyonu == item.$1
                                    ? Colors.white.withOpacity(0.85)
                                    : const Color(0xFF64748B),
                              ),
                            ),
                          ),

                          Icon(
                            _yukKombinasyonu == item.$1
                                ? Icons.check_circle_rounded
                                : Icons.radio_button_unchecked_rounded,

                            size: 16,

                            color: _yukKombinasyonu == item.$1
                                ? Colors.white
                                : _kTeal.withOpacity(0.4),
                          ),
                        ],
                      ),
                    ),
                  ),

                if (_yukKombinasyonu != 'Karakteristik') ...[
                  const SizedBox(height: 4),

                  TextFormField(
                    controller: _psiCtrl,

                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),

                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                    ],

                    onChanged: (_) => setState(() {}),

                    decoration: InputDecoration(
                      labelText: _yukKombinasyonu == 'Sık Tekrarlanan'
                          ? 'ψ₁ Katsayısı'
                          : 'ψ₂ Katsayısı',

                      hintText: '0.0 – 1.0',

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),

                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,

                        vertical: 10,
                      ),

                      helperText:
                          'EN 1990 Tablo A1.1 — Hareketli yük kategorisine göre seçin',

                      helperStyle: const TextStyle(
                        fontSize: 10,

                        color: Color(0xFF64748B),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),

          const SizedBox(height: 12),

          // Sehim limiti
          const Text(
            'Sehim Limiti',

            style: TextStyle(
              fontSize: 12,

              fontWeight: FontWeight.w700,

              color: Color(0xFF374151),
            ),
          ),

          const SizedBox(height: 6),

          // â”€â”€ Standart referans kartlarÄ± â”€â”€
          Container(
            padding: const EdgeInsets.all(10),

            decoration: BoxDecoration(
              color: const Color(0xFFF0FDFA),

              borderRadius: BorderRadius.circular(10),

              border: Border.all(color: _kTeal.withOpacity(0.25)),
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                const Text(
                  'Standart sınır değerleri — seçmek için dokun:',

                  style: TextStyle(
                    fontSize: 10.5,

                    color: Color(0xFF374151),

                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 8),

                for (final item in [
                  (
                    'L / 150',

                    '150',

                    'EN 1993-1-1 Ek A — Pergel (konsol)',

                    'Genel çelik konsol kirişler — karakteristik yük altında izin verilen sehim',
                  ),

                  (
                    'L / 250',

                    '250',

                    'EN 1993-1-1 Ek A — Pergel (konsol)',

                    'Konsol kirişler — yarı kalıcı yük altında net sehim sınırı',
                  ),

                  (
                    'L / 400',

                    '400',

                    'FEM 1.001 — Hafif sınıf',

                    'El kumandalı, hafif hizmet sınıfı vinçler (M3-M4)',
                  ),

                  (
                    'L / 500',

                    '500',

                    'FEM 1.001 Md. 4.1.1.2',

                    'Genel köprülü vinç (overhead crane) — statik yük altında ana kiriş',
                  ),

                  (
                    'L / 600',

                    '600',

                    'EN 13001-3-1',

                    'Kren taşıyıcı kirişi — yorulma ve elastik deformasyon sınırı',
                  ),

                  (
                    'L / 750',

                    '750',

                    'EN 1993-6 (Çelik yapı-vinç kirişi)',

                    'Vinç rayı taşıyıcı pergel kirişler — hassas çalışma',
                  ),

                  (
                    'L / 1000',

                    '1000',

                    'DIN 4132 — Vinç ray kirişi',

                    'Tam yüklü vinç geçişinde ray taşıyıcı kiriş düşey sehim sınırı',
                  ),
                ]) ...[
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        _limitCtrl.text = item.$2;
                      });

                      _limitGuncelle();
                    },

                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 120),

                      margin: const EdgeInsets.only(bottom: 5),

                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,

                        vertical: 7,
                      ),

                      decoration: BoxDecoration(
                        color: _limitCtrl.text == item.$2
                            ? _kTeal
                            : Colors.white,

                        borderRadius: BorderRadius.circular(8),

                        border: Border.all(
                          color: _limitCtrl.text == item.$2
                              ? _kTeal
                              : const Color(0xFFD1FAE5),

                          width: _limitCtrl.text == item.$2 ? 2 : 1,
                        ),
                      ),

                      child: Row(
                        children: [
                          Text(
                            item.$1,

                            style: TextStyle(
                              fontSize: 13,

                              fontWeight: FontWeight.w800,

                              fontFamily: 'monospace',

                              color: _limitCtrl.text == item.$2
                                  ? Colors.white
                                  : _kTeal,
                            ),
                          ),

                          const SizedBox(width: 10),

                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,

                              children: [
                                Text(
                                  item.$3,

                                  style: TextStyle(
                                    fontSize: 10.5,

                                    fontWeight: FontWeight.w700,

                                    color: _limitCtrl.text == item.$2
                                        ? Colors.white
                                        : const Color(0xFF374151),
                                  ),
                                ),

                                Text(
                                  item.$4,

                                  style: TextStyle(
                                    fontSize: 10,

                                    height: 1.3,

                                    color: _limitCtrl.text == item.$2
                                        ? Colors.white.withOpacity(0.85)
                                        : const Color(0xFF64748B),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          Icon(
                            _limitCtrl.text == item.$2
                                ? Icons.check_circle_rounded
                                : Icons.touch_app_rounded,

                            size: 16,

                            color: _limitCtrl.text == item.$2
                                ? Colors.white
                                : _kTeal.withOpacity(0.4),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],

                const SizedBox(height: 4),

                // Manuel giriÅŸ alanÄ±
                TextFormField(
                  controller: _limitCtrl,

                  keyboardType: TextInputType.number,

                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],

                  onChanged: (_) => setState(() {}),

                  decoration: InputDecoration(
                    labelText: 'Özel değer gir',

                    prefixText: 'L / ',

                    hintText: 'örn. 500',

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),

                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12,

                      vertical: 10,
                    ),

                    helperText: 'Boş bırakılırsa limit kontrolü yapılmaz',

                    helperStyle: const TextStyle(
                      fontSize: 10,

                      color: Color(0xFF64748B),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Hesapla butonu
          SizedBox(
            width: double.infinity,

            child: FilledButton.icon(
              icon: const Icon(Icons.calculate_rounded),

              label: const Text('Sehim Hesapla'),

              style: FilledButton.styleFrom(
                backgroundColor: _kTeal,

                padding: const EdgeInsets.symmetric(vertical: 14),

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),

              onPressed: _hesapla,
            ),
          ),

          // SonuÃ§lar
          if (_sehim != null) ...[
            const SizedBox(height: 16),

            Container(
              width: double.infinity,

              padding: const EdgeInsets.all(16),

              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [_kTeal, const Color(0xFF14B8A6)],
                ),

                borderRadius: BorderRadius.circular(12),
              ),

              child: Column(
                children: [
                  const Text(
                    'SEHİM SONUCU',

                    style: TextStyle(
                      color: Colors.white70,

                      fontSize: 11,

                      fontWeight: FontWeight.w600,

                      letterSpacing: 1.2,
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Î´_k her zaman gÃ¶ster
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,

                    children: [
                      Column(
                        children: [
                          Text(
                            '${_sehim!.toStringAsFixed(2)} mm',

                            style: const TextStyle(
                              color: Colors.white,

                              fontSize: 22,

                              fontWeight: FontWeight.w800,
                            ),
                          ),

                          const Text(
                            'Karakteristik Sehim  δₖ',

                            style: TextStyle(
                              color: Colors.white70,

                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),

                      if (_limitMm != null) ...[
                        Container(width: 1, height: 40, color: Colors.white30),

                        Column(
                          children: [
                            Text(
                              '${_limitMm!.toStringAsFixed(2)} mm',

                              style: const TextStyle(
                                color: Colors.white,

                                fontSize: 22,

                                fontWeight: FontWeight.w800,
                              ),
                            ),

                            Text(
                              'İzin Verilen  L/${_limitCtrl.text}',

                              style: const TextStyle(
                                color: Colors.white70,

                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),

                  // Ïˆ uygulanmÄ±ÅŸsa Î´_eff satÄ±rÄ±
                  if (_yukKombinasyonu != 'Karakteristik' &&
                      _sehimEfektif != null) ...[
                    const SizedBox(height: 8),

                    Divider(color: Colors.white.withOpacity(0.2)),

                    const SizedBox(height: 4),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,

                      children: [
                        Column(
                          children: [
                            Text(
                              '${_sehimEfektif!.toStringAsFixed(2)} mm',

                              style: const TextStyle(
                                color: Colors.white,

                                fontSize: 20,

                                fontWeight: FontWeight.w800,
                              ),
                            ),

                            Text(
                              '$_yukKombinasyonu Sehim  δ·ψ  (ψ = ${_psiCtrl.text})',

                              style: const TextStyle(
                                color: Colors.white70,

                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],

                  if (_durum != null) ...[
                    const SizedBox(height: 12),

                    Divider(color: Colors.white.withOpacity(0.3)),

                    const SizedBox(height: 8),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,

                        vertical: 8,
                      ),

                      decoration: BoxDecoration(
                        color: _durum == 'UYGUN'
                            ? const Color(0xFF16A34A)
                            : const Color(0xFFDC2626),

                        borderRadius: BorderRadius.circular(8),
                      ),

                      child: Row(
                        mainAxisSize: MainAxisSize.min,

                        children: [
                          Icon(
                            _durum == 'UYGUN'
                                ? Icons.check_circle_rounded
                                : Icons.cancel_rounded,

                            size: 16,

                            color: Colors.white,
                          ),

                          const SizedBox(width: 6),

                          Text(
                            _durum!,

                            style: const TextStyle(
                              color: Colors.white,

                              fontSize: 14,

                              fontWeight: FontWeight.w800,

                              letterSpacing: 0.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),

            const SizedBox(height: 10),

            Container(
              width: double.infinity,

              padding: const EdgeInsets.all(12),

              decoration: BoxDecoration(
                color: const Color(0xFFFFFBEB),

                borderRadius: BorderRadius.circular(10),

                border: Border.all(
                  color: const Color(0xFFF59E0B).withOpacity(0.5),
                ),
              ),

              child: RichText(
                text: TextSpan(
                  style: const TextStyle(
                    fontSize: 12,

                    color: Color(0xFF78350F),

                    height: 1.5,
                  ),

                  children: [
                    const TextSpan(
                      text: 'Kullanılan değerler\n',

                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),

                    TextSpan(
                      text:
                          '• Kiriş Tipi: $_mesnetTipi  →  '
                          '${_mesnetTipi == 'Tek Kiriş'
                              ? 'δ=PL³/48EI  (EN 1993-1-1 / FEM 1.001 §4.1.1.2)'
                              : _mesnetTipi == 'Çift Kiriş'
                              ? 'δ=PL³/96EI  (EN 1993-1-1 / FEM 1.001 §4.1.1.2)'
                              : 'δ=PL³/3EI  (EN 1993-1-1 Ek A — konsol)'}\n'
                          '• L = ${_lCtrl.text} m  |  P = ${_pCtrl.text} t  |  '
                          'I = ${_iCtrl.text} cm⁴  |  E = 210 000 N/mm²\n'
                          '• Yük Kombinasyonu: $_yukKombinasyonu'
                          '${_yukKombinasyonu != 'Karakteristik' ? '  (ψ = ${_psiCtrl.text})' : ''}\n',
                    ),

                    TextSpan(
                      text: _limitCtrl.text.trim().isEmpty
                          ? '• Sehim limiti seçilmedi'
                          : '• Seçilen limit: L / ${_limitCtrl.text.trim()}  '
                                '(izin verilen: ${_limitMm != null ? '${_limitMm!.toStringAsFixed(2)} mm' : '—'})',

                      style: const TextStyle(fontStyle: FontStyle.italic),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// â”€â”€â”€ Profil kesit ÅŸekli tÃ¼rleri â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

enum _ProfilSekliTip { ipe, kutu, kutuDetay }

class _ProfilSekliPainter extends CustomPainter {
  final _ProfilSekliTip tip;

  final Color color;

  const _ProfilSekliPainter({required this.tip, required this.color});

  @override
  void paint(Canvas canvas, Size s) {
    final p = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..strokeWidth = 2.0;

    final pFill = Paint()
      ..color = color.withOpacity(0.15)
      ..style = PaintingStyle.fill;

    switch (tip) {
      case _ProfilSekliTip.ipe:
        _drawIPE(canvas, s, p, pFill);

      case _ProfilSekliTip.kutu:
        _drawKutu(canvas, s, p, pFill);

      case _ProfilSekliTip.kutuDetay:
        _drawKutuDetay(canvas, s, p, pFill);
    }
  }

  /// I-profil (IPE / HEA / HEB) Ã§izimi

  void _drawIPE(Canvas canvas, Size s, Paint p, Paint fill) {
    final cx = s.width / 2;

    final cy = s.height / 2;

    final h = s.height * 0.72;

    final fw = s.width * 0.56; // flanÅŸ geniÅŸliÄŸi

    const ft = 5.0; // flanÅŸ kalÄ±nlÄ±ÄŸÄ±

    const wt = 3.0; // gÃ¶vde kalÄ±nlÄ±ÄŸÄ±

    final halfH = h / 2;

    // Ãœst flanÅŸ

    final topPath = Path()
      ..addRect(Rect.fromLTWH(cx - fw / 2, cy - halfH, fw, ft));

    // Alt flanÅŸ

    final botPath = Path()
      ..addRect(Rect.fromLTWH(cx - fw / 2, cy + halfH - ft, fw, ft));

    // GÃ¶vde

    final webPath = Path()
      ..addRect(Rect.fromLTWH(cx - wt / 2, cy - halfH + ft, wt, h - 2 * ft));

    canvas.drawPath(topPath, fill);

    canvas.drawPath(botPath, fill);

    canvas.drawPath(webPath, fill);

    canvas.drawPath(topPath, p);

    canvas.drawPath(botPath, p);

    canvas.drawPath(webPath, p);
  }

  /// Kutu profil dÄ±ÅŸ gÃ¶rÃ¼nÃ¼mÃ¼ (seÃ§im kartÄ± iÃ§in)

  void _drawKutu(Canvas canvas, Size s, Paint p, Paint fill) {
    final cx = s.width / 2;

    final cy = s.height / 2;

    final w = s.width * 0.56;

    final h = s.height * 0.66;

    const t = 5.0;

    final outer = RRect.fromRectAndRadius(
      Rect.fromCenter(center: Offset(cx, cy), width: w, height: h),

      const Radius.circular(3),
    );

    final inner = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: Offset(cx, cy),

        width: w - 2 * t,

        height: h - 2 * t,
      ),

      const Radius.circular(2),
    );

    canvas.drawRRect(outer, fill);

    canvas.drawRRect(outer, p);

    // Ä°Ã§ boÅŸluk â€” beyaz / arka plan rengiyle doldur

    canvas.drawRRect(
      inner,

      Paint()
        ..color = Colors.white.withOpacity(0.6)
        ..style = PaintingStyle.fill,
    );

    canvas.drawRRect(inner, p..strokeWidth = 1.0);

    p.strokeWidth = 2.0;
  }

  /// Kutu profil boyutlu kesit ÅŸemasÄ± (100Ã—100 alanda)

  void _drawKutuDetay(Canvas canvas, Size s, Paint p, Paint fill) {
    final cx = s.width / 2;

    final cy = s.height / 2;

    final W = s.width * 0.75;

    final H = s.height * 0.75;

    const tf = 8.0;

    const tw = 6.0;

    final outer = Rect.fromCenter(center: Offset(cx, cy), width: W, height: H);

    final inner = Rect.fromCenter(
      center: Offset(cx, cy),

      width: W - 2 * tw,

      height: H - 2 * tf,
    );

    canvas.drawRect(outer, fill);

    canvas.drawRect(outer, p..strokeWidth = 1.8);

    canvas.drawRect(
      inner,

      Paint()
        ..color = Colors.white.withOpacity(0.8)
        ..style = PaintingStyle.fill,
    );

    canvas.drawRect(inner, p..strokeWidth = 1.0);

    // Boyut etiketleri

    final tp = p..strokeWidth = 1.0;

    _dim(canvas, 'B', Offset(cx, outer.top - 6), color, 9);

    _dim(canvas, 'H', Offset(outer.right + 5, cy), color, 9);

    _dim(canvas, 'tf', Offset(cx + 4, outer.top + tf / 2), color, 7.5);

    _dim(canvas, 'tw', Offset(outer.left + tw / 2 - 2, cy - 8), color, 7.5);

    tp.strokeWidth = 2.0;
  }

  void _dim(Canvas canvas, String t, Offset o, Color c, double sz) {
    (TextPainter(
      text: TextSpan(
        text: t,

        style: TextStyle(
          color: c,

          fontSize: sz,

          fontWeight: FontWeight.w700,

          fontStyle: FontStyle.italic,
        ),
      ),

      textDirection: TextDirection.ltr,
    )..layout()).paint(canvas, o);
  }

  @override
  bool shouldRepaint(_ProfilSekliPainter o) => o.tip != tip || o.color != color;
}

// â”€â”€â”€ Sehim ÅŸema boyucularÄ± â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

class _SehimMesnetPainter extends CustomPainter {
  final String kiristipi; // 'tek' | 'cift' | 'pergel'

  final Color color;

  const _SehimMesnetPainter({required this.kiristipi, required this.color});

  @override
  void paint(Canvas canvas, Size s) {
    final p = Paint()
      ..color = color
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    if (kiristipi == 'tek') {
      // â”€â”€ Tek KiriÅŸ â€” basit mesnetli â”€â”€

      final beamY = s.height * 0.52;

      final lx = s.width * 0.10;

      final rx = s.width * 0.90;

      final midX = s.width / 2;

      const ts = 9.0;

      // KiriÅŸ

      canvas.drawLine(
        Offset(lx, beamY),

        Offset(rx, beamY),

        p..strokeWidth = 2.8,
      );

      // Sol makaralÄ± mesnet (Ã¼Ã§gen + daireler)

      canvas.drawPath(
        Path()
          ..moveTo(lx, beamY)
          ..lineTo(lx - ts, beamY + ts * 1.6)
          ..lineTo(lx + ts, beamY + ts * 1.6)
          ..close(),

        p..strokeWidth = 1.5,
      );

      canvas.drawCircle(
        Offset(lx - ts * 0.5, beamY + ts * 1.6 + 5),

        3,

        p..strokeWidth = 1.5,
      );

      canvas.drawCircle(
        Offset(lx + ts * 0.5, beamY + ts * 1.6 + 5),

        3,

        p..strokeWidth = 1.5,
      );

      // SaÄŸ makaralÄ± mesnet (Ã¼Ã§gen + daireler)

      canvas.drawPath(
        Path()
          ..moveTo(rx, beamY)
          ..lineTo(rx - ts, beamY + ts * 1.6)
          ..lineTo(rx + ts, beamY + ts * 1.6)
          ..close(),

        p..strokeWidth = 1.5,
      );

      canvas.drawCircle(
        Offset(rx - ts * 0.5, beamY + ts * 1.6 + 5),

        3,

        p..strokeWidth = 1.5,
      );

      canvas.drawCircle(
        Offset(rx + ts * 0.5, beamY + ts * 1.6 + 5),

        3,

        p..strokeWidth = 1.5,
      );

      // Merkezi yÃ¼k oku (P)

      final top = s.height * 0.06;

      canvas.drawLine(
        Offset(midX, top),

        Offset(midX, beamY - 2),

        p..strokeWidth = 2.0,
      );

      canvas.drawLine(
        Offset(midX - 5, beamY - 9),

        Offset(midX, beamY - 2),

        p..strokeWidth = 1.8,
      );

      canvas.drawLine(
        Offset(midX + 5, beamY - 9),

        Offset(midX, beamY - 2),

        p..strokeWidth = 1.8,
      );

      _txt(canvas, 'P', Offset(midX + 5, top - 3), color, 10, italic: true);
    } else if (kiristipi == 'cift') {
      // â”€â”€ Ã‡ift KiriÅŸ â€” iki paralel basit mesnetli kiriÅŸ â”€â”€

      final beam1Y = s.height * 0.38;

      final beam2Y = s.height * 0.62;

      final lx = s.width * 0.10;

      final rx = s.width * 0.90;

      final midX = s.width / 2;

      const ts = 7.0;

      for (final beamY in [beam1Y, beam2Y]) {
        canvas.drawLine(
          Offset(lx, beamY),

          Offset(rx, beamY),

          p..strokeWidth = 2.2,
        );

        // Sol makaralÄ± mesnet

        canvas.drawPath(
          Path()
            ..moveTo(lx, beamY)
            ..lineTo(lx - ts, beamY + ts * 1.5)
            ..lineTo(lx + ts, beamY + ts * 1.5)
            ..close(),

          p..strokeWidth = 1.2,
        );

        canvas.drawCircle(
          Offset(lx - ts * 0.4, beamY + ts * 1.5 + 4),

          2.5,

          p..strokeWidth = 1.2,
        );

        canvas.drawCircle(
          Offset(lx + ts * 0.4, beamY + ts * 1.5 + 4),

          2.5,

          p..strokeWidth = 1.2,
        );

        // SaÄŸ makaralÄ± mesnet

        canvas.drawPath(
          Path()
            ..moveTo(rx, beamY)
            ..lineTo(rx - ts, beamY + ts * 1.5)
            ..lineTo(rx + ts, beamY + ts * 1.5)
            ..close(),

          p..strokeWidth = 1.2,
        );

        canvas.drawCircle(
          Offset(rx - ts * 0.4, beamY + ts * 1.5 + 4),

          2.5,

          p..strokeWidth = 1.2,
        );

        canvas.drawCircle(
          Offset(rx + ts * 0.4, beamY + ts * 1.5 + 4),

          2.5,

          p..strokeWidth = 1.2,
        );
      }

      // YÃ¼k oku

      final top = s.height * 0.04;

      canvas.drawLine(
        Offset(midX, top),

        Offset(midX, beam1Y - 2),

        p..strokeWidth = 1.8,
      );

      canvas.drawLine(
        Offset(midX - 4, beam1Y - 8),

        Offset(midX, beam1Y - 2),

        p..strokeWidth = 1.6,
      );

      canvas.drawLine(
        Offset(midX + 4, beam1Y - 8),

        Offset(midX, beam1Y - 2),

        p..strokeWidth = 1.6,
      );

      _txt(canvas, 'P', Offset(midX + 4, top - 2), color, 9, italic: true);
    } else {
      // â”€â”€ Pergel â€” ankastre (sol) + serbest uÃ§ (saÄŸ), uÃ§ yÃ¼k â”€â”€

      final beamY = s.height * 0.50;

      const wallW = 12.0;

      final lx = wallW + 6.0;

      final rx = s.width * 0.90;

      // Ankastre duvar (dolu dikdÃ¶rtgen gÃ¶rÃ¼nÃ¼mÃ¼ iÃ§in Ã§ift Ã§izgi)

      canvas.drawRect(
        Rect.fromLTWH(1, beamY - 14, wallW, 28),

        p..strokeWidth = 1.5,
      );

      // Hatch Ã§izgileri (ankastre sembolÃ¼)

      for (int i = 0; i < 5; i++) {
        final y = beamY - 10 + i * 6.0;

        canvas.drawLine(Offset(1, y), Offset(-6, y + 5), p..strokeWidth = 1.0);
      }

      // KiriÅŸ

      canvas.drawLine(
        Offset(lx, beamY),

        Offset(rx, beamY),

        p..strokeWidth = 2.8,
      );

      // YÃ¼k oku â€” serbest uÃ§ (pergel uÃ§ yÃ¼kÃ¼)

      final top = s.height * 0.08;

      canvas.drawLine(
        Offset(rx, top),

        Offset(rx, beamY - 2),

        p..strokeWidth = 2.0,
      );

      canvas.drawLine(
        Offset(rx - 5, beamY - 9),

        Offset(rx, beamY - 2),

        p..strokeWidth = 1.8,
      );

      canvas.drawLine(
        Offset(rx + 5, beamY - 9),

        Offset(rx, beamY - 2),

        p..strokeWidth = 1.8,
      );

      _txt(canvas, 'P', Offset(rx + 4, top - 3), color, 10, italic: true);
    }
  }

  void _txt(
    Canvas canvas,

    String text,

    Offset o,

    Color c,

    double sz, {

    bool italic = false,
  }) {
    (TextPainter(
      text: TextSpan(
        text: text,

        style: TextStyle(
          color: c,

          fontSize: sz,

          fontWeight: FontWeight.w700,

          fontStyle: italic ? FontStyle.italic : FontStyle.normal,
        ),
      ),

      textDirection: TextDirection.ltr,
    )..layout()).paint(canvas, o);
  }

  @override
  bool shouldRepaint(_SehimMesnetPainter o) =>
      o.kiristipi != kiristipi || o.color != color;
}

class _SehimYukPainter extends CustomPainter {
  final bool noktaYuk;

  final Color color;

  const _SehimYukPainter({required this.noktaYuk, required this.color});

  @override
  void paint(Canvas canvas, Size s) {
    final p = Paint()
      ..color = color
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final beamY = s.height * 0.58;

    final lx = s.width * 0.10;

    final rx = s.width * 0.90;

    const ts = 8.0;

    // KiriÅŸ

    canvas.drawLine(Offset(lx, beamY), Offset(rx, beamY), p..strokeWidth = 2.8);

    // Sol sabit mesnet

    canvas.drawPath(
      Path()
        ..moveTo(lx, beamY)
        ..lineTo(lx - ts, beamY + ts * 1.6)
        ..lineTo(lx + ts, beamY + ts * 1.6)
        ..close(),

      p..strokeWidth = 1.5,
    );

    canvas.drawLine(
      Offset(lx - ts - 2, beamY + ts * 1.6 + 2),

      Offset(lx + ts + 2, beamY + ts * 1.6 + 2),

      p..strokeWidth = 1.5,
    );

    // SaÄŸ makaralÄ± mesnet

    canvas.drawPath(
      Path()
        ..moveTo(rx, beamY)
        ..lineTo(rx - ts, beamY + ts * 1.6)
        ..lineTo(rx + ts, beamY + ts * 1.6)
        ..close(),

      p..strokeWidth = 1.5,
    );

    canvas.drawCircle(
      Offset(rx - ts * 0.5, beamY + ts * 1.6 + 4),

      2.5,

      p..strokeWidth = 1.5,
    );

    canvas.drawCircle(
      Offset(rx + ts * 0.5, beamY + ts * 1.6 + 4),

      2.5,

      p..strokeWidth = 1.5,
    );

    if (noktaYuk) {
      // Tek merkezi ok

      final midX = s.width / 2;

      final top = s.height * 0.06;

      canvas.drawLine(
        Offset(midX, top),

        Offset(midX, beamY - 2),

        p..strokeWidth = 2.0,
      );

      canvas.drawLine(
        Offset(midX - 5, beamY - 8),

        Offset(midX, beamY - 2),

        p..strokeWidth = 1.8,
      );

      canvas.drawLine(
        Offset(midX + 5, beamY - 8),

        Offset(midX, beamY - 2),

        p..strokeWidth = 1.8,
      );

      _txt(canvas, 'P', Offset(midX + 5, top - 2), color, 10);
    } else {
      // DaÄŸÄ±lÄ± yÃ¼k (UDL) â€” Ã¼st Ã§izgi + oklar

      final top = s.height * 0.14;

      canvas.drawLine(Offset(lx, top), Offset(rx, top), p..strokeWidth = 1.5);

      const count = 6;

      for (int i = 0; i <= count; i++) {
        final x = lx + (rx - lx) * i / count;

        canvas.drawLine(
          Offset(x, top),

          Offset(x, beamY - 2),

          p..strokeWidth = 1.5,
        );

        canvas.drawLine(
          Offset(x - 4, beamY - 7),

          Offset(x, beamY - 2),

          p..strokeWidth = 1.5,
        );

        canvas.drawLine(
          Offset(x + 4, beamY - 7),

          Offset(x, beamY - 2),

          p..strokeWidth = 1.5,
        );
      }

      _txt(canvas, 'w', Offset(s.width / 2 - 4, top - 14), color, 10);
    }
  }

  void _txt(Canvas canvas, String text, Offset o, Color c, double sz) {
    (TextPainter(
      text: TextSpan(
        text: text,

        style: TextStyle(
          color: c,

          fontSize: sz,

          fontWeight: FontWeight.w700,

          fontStyle: FontStyle.italic,
        ),
      ),

      textDirection: TextDirection.ltr,
    )..layout()).paint(canvas, o);
  }

  @override
  bool shouldRepaint(_SehimYukPainter o) =>
      o.noktaYuk != noktaYuk || o.color != color;
}

// â”€â”€â”€ Hesaplama uyarÄ± bandÄ± â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

class _HesapUyariBandi extends StatelessWidget {
  const _HesapUyariBandi();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),

      margin: const EdgeInsets.only(bottom: 14),

      decoration: BoxDecoration(
        color: const Color(0xFFFFFBEB),

        borderRadius: BorderRadius.circular(8),

        border: Border.all(color: const Color(0xFFF59E0B)),
      ),

      child: Row(
        children: [
          const Icon(
            Icons.info_outline_rounded,

            size: 15,

            color: Color(0xFFB45309),
          ),

          const SizedBox(width: 8),

          const Expanded(
            child: Text(
              'Bu hesaplama tavsiye niteliğindedir; son karar yetkisi ve '
              'mühendislik sorumluluğu kullanıcıya aittir.',

              style: TextStyle(
                fontSize: 11,

                color: Color(0xFF92400E),

                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

class _GirisAlani extends StatelessWidget {
  const _GirisAlani({
    required this.ctrl,

    required this.etiket,

    required this.birim,

    required this.ipucu,

    this.dogrula,

    this.onChanged,
  });

  final TextEditingController ctrl;

  final String etiket;

  final String birim;

  final String ipucu;

  final String? Function(String?)? dogrula;

  final void Function(String)? onChanged;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: ctrl,

      keyboardType: const TextInputType.numberWithOptions(decimal: true),

      inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]'))],

      validator: dogrula,

      decoration: InputDecoration(
        labelText: etiket,

        hintText: ipucu,

        suffixText: birim,

        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),

        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,

          vertical: 12,
        ),
      ),

      onChanged: (v) {
        if (v.contains(',')) {
          ctrl.value = ctrl.value.copyWith(text: v.replaceAll(',', '.'));
        }

        onChanged?.call(ctrl.text);
      },
    );
  }
}

class _SonucKutusu extends StatelessWidget {
  const _SonucKutusu({required this.etiket, required this.deger});

  final String etiket;

  final String deger;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          deger,

          style: const TextStyle(
            color: Colors.white,

            fontSize: 22,

            fontWeight: FontWeight.w800,
          ),
        ),

        const SizedBox(height: 4),

        Text(
          etiket,

          style: const TextStyle(color: Colors.white70, fontSize: 11),
        ),
      ],
    );
  }
}

// Mesaj Giris Alani

class _MesajGiris extends StatelessWidget {
  const _MesajGiris({
    required this.controller,

    required this.yukleniyor,

    required this.onGonder,
  });

  final TextEditingController controller;

  final bool yukleniyor;

  final ValueChanged<String> onGonder;

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.of(context).padding.bottom;

    return Container(
      padding: EdgeInsets.fromLTRB(12, 8, 12, 8 + bottomPadding),

      decoration: BoxDecoration(
        color: Colors.white,

        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(15),

            blurRadius: 8,

            offset: const Offset(0, -2),
          ),
        ],
      ),

      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: controller,

              textInputAction: TextInputAction.send,

              maxLines: 4,

              minLines: 1,

              enabled: !yukleniyor,

              decoration: InputDecoration(
                hintText: 'Sorunuzu yazin...',

                filled: true,

                fillColor: kSurface,

                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 14,

                  vertical: 10,
                ),

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(22),

                  borderSide: BorderSide.none,
                ),

                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(22),

                  borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
                ),

                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(22),

                  borderSide: const BorderSide(color: kAi, width: 1.5),
                ),
              ),

              onSubmitted: yukleniyor ? null : onGonder,
            ),
          ),

          const SizedBox(width: 8),

          AnimatedContainer(
            duration: const Duration(milliseconds: 200),

            decoration: BoxDecoration(
              color: yukleniyor ? Colors.grey : kAi,

              shape: BoxShape.circle,
            ),

            child: IconButton(
              icon: const Icon(Icons.send_rounded, color: Colors.white),

              onPressed: yukleniyor ? null : () => onGonder(controller.text),
            ),
          ),
        ],
      ),
    );
  }
}

// Standart: IEC 61439 / TS EN 60439, IEC 60898-1, IEC 61008-1

// â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•

class _ElektrikPanoKontrolKarti extends StatefulWidget {
  const _ElektrikPanoKontrolKarti();

  @override
  State<_ElektrikPanoKontrolKarti> createState() =>
      _ElektrikPanoKontrolKartiState();
}

class _ElektrikPanoKontrolKartiState extends State<_ElektrikPanoKontrolKarti> {
  // Aktif sekme: 0=KaÃ§ak AkÄ±m, 1=Sigorta/MCB, 2=Ana Kesici, 3=Kablo Kesiti

  int _sekme = 0;

  // â”€â”€ KaÃ§ak AkÄ±m (RCD/RCCB) â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

  String _rcdTip = 'Tip A';

  String _rcdAkim = '30 mA';

  final _rcdYukCtrl = TextEditingController(); // YÃ¼k akÄ±mÄ± (A)

  String? _rcdSonuc;

  bool _rcdUygun = false;

  // â”€â”€ Sigorta / MCB â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

  final _sigortaYukCtrl = TextEditingController(); // YÃ¼k akÄ±mÄ± (A)

  String _sigortaKarakter = 'C';

  String _sigortaIn = '16 A';

  String? _sigortaSonuc;

  bool _sigortaUygun = false;

  // â”€â”€ Ana Kesici â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

  final _kesiciToplamCtrl = TextEditingController(); // Toplam yÃ¼k akÄ±mÄ± (A)

  final _kesiciKscCtrl = TextEditingController(); // K.D. akÄ±mÄ± (kA)

  String _kesiciIn = '63 A';

  String _kesiciIcu = '10 kA';

  String? _kesiciSonuc;

  bool _kesiciUygun = false;

  // â”€â”€ Kablo Kesiti â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

  final _kabloYukCtrl = TextEditingController(); // AkÄ±m (A)

  final _kabloUzunCtrl = TextEditingController(); // Uzunluk (m)

  String _kabloMalzeme = 'Bakır';

  String _kabloTip = 'YVV (PVC)';

  String _gerilim = '400 V (3F)';

  double? _gerilimDusum; // %

  double? _onerilen; // mmÂ²

  String? _kabloSonuc;

  bool _kabloUygun = false;

  // Tablolar â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

  static const List<String> _rcdTipler = ['Tip AC', 'Tip A', 'Tip B', 'Tip F'];

  static const Map<String, String> _rcdTipAcikla = {
    'Tip AC':
        'Yalnızca sinüzoidal artık AC akımları algılar. Genel kullanım (IEC 61008).',

    'Tip A':
        'Sinüzoidal + darbeli DC artık akımları algılar. VFD, UPS, ev elektroniği.',

    'Tip B':
        'AC + darbeli DC + düzgün DC artık akımları algılar. Frekans invertörleri, EV şarj.',

    'Tip F':
        'Tip A + yüksek frekanslı artık akımlar. Çamaşır makinesi, klima invertörleri.',
  };

  static const List<String> _rcdAkimlar = [
    '10 mA',

    '30 mA',

    '100 mA',

    '300 mA',

    '500 mA',
  ];

  static const Map<String, String> _rcdAkimKullanim = {
    '10 mA': 'Kişisel koruma — Banyo, islak zemin, tıbbi alan.',

    '30 mA': 'Kişisel koruma — Konut, ofis genel kullanım (zorunlu eşik).',

    '100 mA': 'Yangın koruma — Gruplar arası ayrım (seçicilik).',

    '300 mA': 'Yangın koruma — Tablo başı, ana dağıtım.',

    '500 mA': 'Ekipman koruma — Büyük güç tesisatları.',
  };

  static const List<String> _sigortaKarakterler = ['B', 'C', 'D', 'K'];

  static const Map<String, String> _sigortaKarAcikla = {
    'B':
        'Manyetik tetikleme: 3–5× In. Evsel, aydınlatma, küçük güç devreleri. Uzun kablo sistemleri.',

    'C':
        'Manyetik tetikleme: 5–10× In. Endüstriyel genel kullanım, motor, transformatör.',

    'D':
        'Manyetik tetikleme: 10–20× In. Yüksek başlatma akımlı motorlar, solenoidler.',

    'K':
        'Manyetik tetikleme: 8–12× In. Motor koruma, endüktif yükler. Yüksek kısa devre dayanımı.',
  };

  static const List<String> _sigortaInler = [
    '6 A',

    '10 A',

    '16 A',

    '20 A',

    '25 A',

    '32 A',

    '40 A',

    '50 A',

    '63 A',
  ];

  static const List<String> _kesiciInler = [
    '40 A',

    '63 A',

    '80 A',

    '100 A',

    '125 A',

    '160 A',

    '200 A',

    '250 A',

    '315 A',

    '400 A',

    '500 A',

    '630 A',
  ];

  static const List<String> _kesiciIcular = [
    '6 kA',

    '10 kA',

    '16 kA',

    '25 kA',

    '36 kA',

    '50 kA',
  ];

  // Kablo akÄ±m taÅŸÄ±ma kapasitesi (A) â€” bakÄ±r, toprak altÄ± YVV, 3 iletken

  // IEC 60364-5-52 Tablo B.52.3 (basitleÅŸtirilmiÅŸ)

  static final Map<double, double> _kabloKapasiteBakir = {
    1.5: 17.5,

    2.5: 24.0,

    4.0: 32.0,

    6.0: 41.0,

    10.0: 57.0,

    16.0: 76.0,

    25.0: 101.0,

    35.0: 125.0,

    50.0: 151.0,

    70.0: 192.0,

    95.0: 232.0,

    120.0: 269.0,

    150.0: 306.0,

    185.0: 351.0,

    240.0: 412.0,
  };

  static final Map<double, double> _kabloKapasiteAluminyum = {
    2.5: 18.5,

    4.0: 24.5,

    6.0: 31.5,

    10.0: 43.5,

    16.0: 59.0,

    25.0: 78.0,

    35.0: 96.0,

    50.0: 117.0,

    70.0: 150.0,

    95.0: 183.0,

    120.0: 212.0,

    150.0: 245.0,

    185.0: 280.0,

    240.0: 330.0,
  };

  @override
  void dispose() {
    _rcdYukCtrl.dispose();

    _sigortaYukCtrl.dispose();

    _kesiciToplamCtrl.dispose();

    _kesiciKscCtrl.dispose();

    _kabloYukCtrl.dispose();

    _kabloUzunCtrl.dispose();

    super.dispose();
  }

  // â”€â”€ KaÃ§ak AkÄ±m HesabÄ± â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

  void _rcdHesapla() {
    final yukA = double.tryParse(_rcdYukCtrl.text);

    if (yukA == null || yukA <= 0) {
      setState(() {
        _rcdSonuc = 'Lütfen geçerli bir yük akımı giriniz.';

        _rcdUygun = false;
      });

      return;
    }

    final iDnMa = double.parse(_rcdAkim.replaceAll(' mA', ''));

    final iDnA = iDnMa / 1000.0;

    // IEC 61008 â€” RCD anma akÄ±mÄ± â‰¥ devre yÃ¼k akÄ±mÄ±nÄ±n %30'u deÄŸil,

    // ama yÃ¼k akÄ±mÄ± RCD'nin anma akÄ±mÄ±nÄ± (In) geÃ§memeli.

    // Burada kullanÄ±cÄ±nÄ±n girdiÄŸi yÃ¼k akÄ±mÄ±nÄ± kontrol ediyoruz.

    // Ä°nsan gÃ¼venliÄŸi: Î”In â‰¤ 30 mA zorunlu (IEC 60364-4-41)

    // SeÃ§icilik: alt RCD â‰¤ Ã¼st RCD / 3

    final insan = iDnMa <= 30.0;

    final yangin = iDnMa <= 300.0;

    // Tetikleme sÃ¼resi â€” IEC 61008-1 Tablo II

    String sure;

    if (iDnMa <= 30) {
      sure = '≤ 40 ms (In), ≤ 150 ms (0.5×In)';
    } else if (iDnMa <= 100) {
      sure = '≤ 200 ms (In), ≤ 500 ms (0.5×In)';
    } else {
      sure = '≤ 500 ms (In)';
    }

    setState(() {
      _rcdUygun = true;

      _rcdSonuc = [
        'RCD Tip: $_rcdTip',

        'Artık Akım (ΔIn): $_rcdAkim',

        'Yük Akımı: ${yukA.toStringAsFixed(1)} A',

        '',

        '── Koruma Değerlendirmesi ──',

        '● İnsan Güvenliği (≤30 mA): ${insan ? "✓ UYGUN" : "✗ YETERSİZ (≥30 mA RCD seçin)"}',

        '● Yangın Koruması (≤300 mA): ${yangin ? "✓ UYGUN" : "✗ YETERSİZ"}',

        '',

        '── Tetikleme Süresi (IEC 61008-1) ──',

        sure,

        '',

        '── Seçicilik Önerisi ──',

        'Üst RCD ΔIn ≥ ${(iDnMa * 3).round()} mA olmalıdır.',

        'Alt RCD ΔIn ≤ ${(iDnMa / 3).round()} mA olabilir.',

        '',

        '── Kullanım Alanı ──',

        _rcdAkimKullanim[_rcdAkim] ?? '',

        _rcdTipAcikla[_rcdTip] ?? '',
      ].join('\n');
    });
  }

  // â”€â”€ Sigorta / MCB HesabÄ± â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

  void _sigortaHesapla() {
    final yukA = double.tryParse(_sigortaYukCtrl.text);

    if (yukA == null || yukA <= 0) {
      setState(() {
        _sigortaSonuc = 'Lütfen geçerli bir yük akımı giriniz.';

        _sigortaUygun = false;
      });

      return;
    }

    final inA = double.parse(_sigortaIn.replaceAll(' A', ''));

    // IEC 60898-1: Iz â‰¤ In â‰¤ Iz_kablo

    // Karakteristik eÄŸri manyetik tetikleme katlarÄ±

    final Map<String, List<double>> katlar = {
      'B': [3, 5],

      'C': [5, 10],

      'D': [10, 20],

      'K': [8, 12],
    };

    final aralik = katlar[_sigortaKarakter]!;

    final anlikMin = inA * aralik[0];

    final anlikMax = inA * aralik[1];

    final yukUygun = yukA <= inA;

    // IEC 60898: konvansiyonel aÃ§ma akÄ±mÄ± â†’ 1.45Ã—In altÄ±nda aÃ§maz, Ã¼stÃ¼nde aÃ§ar

    final konvAc = inA * 1.45;

    setState(() {
      _sigortaUygun = yukUygun;

      _sigortaSonuc = [
        'Sigorta: Tip $_sigortaKarakter — $_sigortaIn',

        'Yük Akımı: ${yukA.toStringAsFixed(1)} A',

        '',

        '── Uygunluk (IEC 60898-1) ──',

        '● Yük ≤ In (${inA.toStringAsFixed(0)} A): ${yukUygun ? "✓ UYGUN" : "✗ AŞIM — daha büyük In seçin"}',

        '● Konv. açma sınırı (1,45×In): ${konvAc.toStringAsFixed(1)} A',

        '',

        '── Manyetik Tetikleme Aralığı ──',

        'Karakteristik $_sigortaKarakter: ${anlikMin.toStringAsFixed(0)} A – ${anlikMax.toStringAsFixed(0)} A',

        '(${aralik[0]}×In – ${aralik[1]}×In)',

        '',

        '── Kullanım ──',

        _sigortaKarAcikla[_sigortaKarakter] ?? '',

        '',

        '─ Not: Kablo akım taşıma kapasitesi (Iz) In\'den büyük olmalıdır.',

        '  Kablo kesit kontrolü için "Kablo Kesiti" sekmesini kullanın.',
      ].join('\n');
    });
  }

  // â”€â”€ Ana Kesici HesabÄ± â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

  void _kesiciHesapla() {
    final toplamA = double.tryParse(_kesiciToplamCtrl.text);

    final kscA = double.tryParse(_kesiciKscCtrl.text);

    if (toplamA == null || toplamA <= 0) {
      setState(() {
        _kesiciSonuc = 'Lütfen toplam yük akımı giriniz.';

        _kesiciUygun = false;
      });

      return;
    }

    final inA = double.parse(_kesiciIn.replaceAll(' A', ''));

    final icuKa = double.parse(_kesiciIcu.replaceAll(' kA', ''));

    final kscKa = kscA != null ? kscA : 0.0;

    final akimUygun = toplamA <= inA;

    final kscUygun = kscA == null || kscKa <= icuKa;

    // Gerilim: 400 V (3F) â†’ Ä°sc hesabÄ± iÃ§in S = âˆš3Ã—UÃ—Isc

    final isc = kscA != null
        ? '${(kscKa).toStringAsFixed(1)} kA'
        : 'Bilinmiyor';

    setState(() {
      _kesiciUygun = akimUygun && kscUygun;

      _kesiciSonuc = [
        'Ana Kesici: $_kesiciIn / $_kesiciIcu',

        'Toplam Yük Akımı: ${toplamA.toStringAsFixed(1)} A',

        'Hesaplanan K.D. Akımı: $isc',

        '',

        '── Uygunluk (IEC 61439-1) ──',

        '● Yük ≤ In (${inA.toStringAsFixed(0)} A): ${akimUygun ? "✓ UYGUN" : "✗ AŞIM — daha büyük kesici seçin"}',

        if (kscA != null)
          '● K.D. akımı ≤ Icu (${icuKa.toStringAsFixed(0)} kA): ${kscUygun ? "✓ UYGUN" : "✗ AŞIM — daha yüksek Icu'lu kesici gerekli"}',

        '',

        '── Kesici Özellikleri ──',

        'Anma Akımı (In): $_kesiciIn',

        'İzin verilen K.D. Kapasitesi (Icu): $_kesiciIcu',

        'Hizmet K.D. Kapasitesi (Ics): Genellikle 0,75×Icu = ${(icuKa * 0.75).toStringAsFixed(1)} kA',

        '',

        '── Gerilim Koruma Seviyesi ──',

        'Pano giriş gerilimi: 400 V (3F+N) — IEC 61439-1 §8.2',

        'İzolasyon dayanım gerilimi (Ui): ≥ 440 V',

        'Darbe dayanım gerilimi (Uimp): ≥ 4 kV (kategori III)',

        '',

        '── Değerlendirme ──',

        (_kesiciUygun)
            ? '✓ Ana kesici seçimi UYGUNDUR.'
            : '✗ Ana kesici seçimi UYGUN DEĞİL — yukarıdaki kriterleri gözden geçirin.',
      ].join('\n');
    });
  }

  // â”€â”€ Kablo Kesiti HesabÄ± â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

  void _kabloHesapla() {
    final yukA = double.tryParse(_kabloYukCtrl.text);

    final uzunM = double.tryParse(_kabloUzunCtrl.text);

    if (yukA == null || yukA <= 0 || uzunM == null || uzunM <= 0) {
      setState(() {
        _kabloSonuc = 'Lütfen geçerli akım ve uzunluk giriniz.';

        _kabloUygun = false;

        _gerilimDusum = null;

        _onerilen = null;
      });

      return;
    }

    final bakir = _kabloMalzeme == 'Bakır';

    final kapasite = bakir ? _kabloKapasiteBakir : _kabloKapasiteAluminyum;

    // Ã–zdirenÃ§ (Î©Â·mmÂ²/m) @ 20Â°C

    final ro = bakir ? 0.0178 : 0.0282;

    // Gerilim ve faz katsayÄ±sÄ±

    double u0; // faz gerilimi V

    double kFaz; // tek/Ã¼Ã§ faz katsayÄ±sÄ± voltaj dÃ¼ÅŸÃ¼mÃ¼ iÃ§in

    if (_gerilim.contains('3F')) {
      u0 = 400.0;

      kFaz = 1.732; // âˆš3
    } else {
      u0 = 230.0;

      kFaz = 2.0; // gidiÅŸ + dÃ¶nÃ¼ÅŸ
    }

    // Maksimum izin verilen gerilim dÃ¼ÅŸÃ¼mÃ¼: %5 (IEC 60364-5-52)

    final maxDusumV = u0 * 0.05;

    // Gerilim dÃ¼ÅŸÃ¼mÃ¼ formÃ¼lÃ¼: Î”U = Ï Ã— L Ã— I Ã— kFaz / S

    // S_min = Ï Ã— L Ã— I Ã— kFaz / Î”U_max

    final sMin = ro * uzunM * yukA * kFaz / maxDusumV;

    // AkÄ±m kapasitesinden minimum kesit

    double sKapasite = 0;

    for (final entry in kapasite.entries) {
      if (entry.value >= yukA) {
        sKapasite = entry.key;

        break;
      }
    }

    // Ã–nerilen kesit: her iki kriterin maksimumu, standardize et

    final sGerekli = sMin > sKapasite ? sMin : sKapasite;

    double sStandart = 0;

    for (final s in kapasite.keys) {
      if (s >= sGerekli) {
        sStandart = s;

        break;
      }
    }

    if (sStandart == 0) {
      sStandart = kapasite.keys.last;
    }

    // SeÃ§ilen kesit iÃ§in gerÃ§ek gerilim dÃ¼ÅŸÃ¼mÃ¼

    final dusum = ro * uzunM * yukA * kFaz / sStandart;

    final dusumYuzde = (dusum / u0) * 100;

    _onerilen = sStandart;

    _gerilimDusum = dusumYuzde;

    final uygun = dusumYuzde <= 5.0;

    setState(() {
      _kabloUygun = uygun;

      _kabloSonuc = [
        'Yük Akımı: ${yukA.toStringAsFixed(1)} A',

        'Kablo Uzunluğu: ${uzunM.toStringAsFixed(0)} m',

        'Sistem: $_gerilim — Malzeme: $_kabloMalzeme',

        'Tip: $_kabloTip',

        '',

        '── Hesap Sonucu ──',

        '● Akım kapasitesi için min. kesit: ${sKapasite.toStringAsFixed(1)} mm²',

        '● Gerilim düşümü için min. kesit: ${sMin.toStringAsFixed(2)} mm²',

        '● Önerilen standart kesit: ${sStandart.toStringAsFixed(0)} mm²',

        '',

        '── Gerilim Düşümü (IEC 60364-5-52) ──',

        'ΔU = ${dusum.toStringAsFixed(2)} V   →   %${dusumYuzde.toStringAsFixed(2)}',

        'İzin verilen maksimum: %5,0 (${maxDusumV.toStringAsFixed(1)} V)',

        uygun
            ? '✓ Gerilim düşümü SINIR İÇİNDE'
            : '✗ Gerilim düşümü LIMITÜ AŞIYOR — kesit artırın',

        '',

        '── Akım Taşıma Kapasitesi ──',

        'Seçilen ${sStandart.toStringAsFixed(0)} mm² $_kabloMalzeme: ${kapasite[sStandart]?.toStringAsFixed(0) ?? "—"} A',

        '(IEC 60364-5-52, toprak döşeme, 3 iletken)',
      ].join('\n');
    });
  }

  // â”€â”€ UI â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

  @override
  Widget build(BuildContext context) {
    const kElektrik = Color(0xFFD97706);

    const kElektrikDk = Color(0xFFB45309);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          const _HesapUyariBandi(),

          // Bilgi kutusu
          _bilgiKutusu(kElektrik),

          const SizedBox(height: 16),

          // Sekme seÃ§imi
          _SekmeBar(
            sekmeler: const [
              'Kaçak Akım',

              'Sigorta / MCB',

              'Ana Kesici',

              'Kablo Kesiti',
            ],

            secili: _sekme,

            renk: kElektrik,

            onSecildi: (i) => setState(() {
              _sekme = i;

              _rcdSonuc = null;

              _sigortaSonuc = null;

              _kesiciSonuc = null;

              _kabloSonuc = null;
            }),
          ),

          const SizedBox(height: 16),

          // Sekme iÃ§erikleri
          if (_sekme == 0) _rcdSekme(kElektrik, kElektrikDk),

          if (_sekme == 1) _sigortaSekme(kElektrik, kElektrikDk),

          if (_sekme == 2) _kesiciSekme(kElektrik, kElektrikDk),

          if (_sekme == 3) _kabloSekme(kElektrik, kElektrikDk),
        ],
      ),
    );
  }

  Widget _bilgiKutusu(Color renk) {
    return Container(
      padding: const EdgeInsets.all(14),

      decoration: BoxDecoration(
        color: renk.withOpacity(0.08),

        borderRadius: BorderRadius.circular(12),

        border: Border.all(color: renk.withOpacity(0.3)),
      ),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Icon(Icons.electrical_services_rounded, color: renk, size: 20),

          const SizedBox(width: 10),

          Expanded(
            child: RichText(
              text: TextSpan(
                style: const TextStyle(fontSize: 12.5, color: Colors.black87),

                children: [
                  TextSpan(
                    text: 'IEC 61439-1 / TS EN 60439  ',

                    style: TextStyle(fontWeight: FontWeight.w800, color: renk),
                  ),

                  const TextSpan(
                    text:
                        'Alçak gerilim pano kontrol aracı. '
                        'Kaçak akım rölesi seçimi (IEC 61008), '
                        'sigorta / MCB uygunluğu (IEC 60898-1), '
                        'ana kesici kontrolü ve kablo kesit hesabı '
                        '(IEC 60364-5-52) içermektedir.',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // â”€â”€ KaÃ§ak AkÄ±m Sekmesi â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

  Widget _rcdSekme(Color renk, Color dk) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        _baslikCubuk(
          icon: Icons.shield_rounded,

          baslik: 'Kaçak Akım Rölesi (RCD/RCCB)',

          alt: 'IEC 61008-1 / IEC 60364-4-41',

          renk: renk,
        ),

        const SizedBox(height: 12),

        // RCD Tip
        _dropdown(
          etiket: 'RCD Tipi',

          deger: _rcdTip,

          secenekler: _rcdTipler,

          aciklama: _rcdTipAcikla[_rcdTip] ?? '',

          renk: renk,

          onDegisti: (v) => setState(() => _rcdTip = v!),
        ),

        const SizedBox(height: 10),

        // ArtÄ±k akÄ±m
        _dropdown(
          etiket: 'Artık Akım (ΔIn)',

          deger: _rcdAkim,

          secenekler: _rcdAkimlar,

          aciklama: _rcdAkimKullanim[_rcdAkim] ?? '',

          renk: renk,

          onDegisti: (v) => setState(() => _rcdAkim = v!),
        ),

        const SizedBox(height: 10),

        // YÃ¼k akÄ±mÄ±
        _inputAlani(
          ctrl: _rcdYukCtrl,

          etiket: 'Devre Yük Akımı (A)',

          renk: renk,
        ),

        const SizedBox(height: 14),

        _hesaplaButonu(
          renk: renk,

          onTap: _rcdHesapla,

          etiket: 'RCD Kontrolü Yap',
        ),

        if (_rcdSonuc != null) ...[
          const SizedBox(height: 14),

          _sonucKutusu(sonuc: _rcdSonuc!, uygun: _rcdUygun, renk: renk),
        ],
      ],
    );
  }

  // â”€â”€ Sigorta Sekmesi â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

  Widget _sigortaSekme(Color renk, Color dk) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        _baslikCubuk(
          icon: Icons.power_off_rounded,

          baslik: 'Sigorta / MCB Seçimi',

          alt: 'IEC 60898-1',

          renk: renk,
        ),

        const SizedBox(height: 12),

        _dropdown(
          etiket: 'Karakteristik Eğri',

          deger: _sigortaKarakter,

          secenekler: _sigortaKarakterler,

          aciklama: _sigortaKarAcikla[_sigortaKarakter] ?? '',

          renk: renk,

          onDegisti: (v) => setState(() => _sigortaKarakter = v!),
        ),

        const SizedBox(height: 10),

        _dropdown(
          etiket: 'Anma Akımı (In)',

          deger: _sigortaIn,

          secenekler: _sigortaInler,

          aciklama: '',

          renk: renk,

          onDegisti: (v) => setState(() => _sigortaIn = v!),
        ),

        const SizedBox(height: 10),

        _inputAlani(
          ctrl: _sigortaYukCtrl,

          etiket: 'Devre Yük Akımı (A)',

          renk: renk,
        ),

        const SizedBox(height: 14),

        _hesaplaButonu(
          renk: renk,

          onTap: _sigortaHesapla,

          etiket: 'Sigorta Uygunluğu Kontrol Et',
        ),

        if (_sigortaSonuc != null) ...[
          const SizedBox(height: 14),

          _sonucKutusu(sonuc: _sigortaSonuc!, uygun: _sigortaUygun, renk: renk),
        ],
      ],
    );
  }

  // â”€â”€ Ana Kesici Sekmesi â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

  Widget _kesiciSekme(Color renk, Color dk) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        _baslikCubuk(
          icon: Icons.toggle_off_rounded,

          baslik: 'Ana Kesici (MCCB / ACB)',

          alt: 'IEC 61439-1 / IEC 60947-2',

          renk: renk,
        ),

        const SizedBox(height: 12),

        _dropdown(
          etiket: 'Kesici Anma Akımı (In)',

          deger: _kesiciIn,

          secenekler: _kesiciInler,

          aciklama: '',

          renk: renk,

          onDegisti: (v) => setState(() => _kesiciIn = v!),
        ),

        const SizedBox(height: 10),

        _dropdown(
          etiket: 'Kesme Kapasitesi (Icu)',

          deger: _kesiciIcu,

          secenekler: _kesiciIcular,

          aciklama: 'IEC 60947-2 — Ultimate short-circuit breaking capacity.',

          renk: renk,

          onDegisti: (v) => setState(() => _kesiciIcu = v!),
        ),

        const SizedBox(height: 10),

        _inputAlani(
          ctrl: _kesiciToplamCtrl,

          etiket: 'Toplam Yük Akımı (A)',

          renk: renk,
        ),

        const SizedBox(height: 10),

        _inputAlani(
          ctrl: _kesiciKscCtrl,

          etiket: 'Beklenen K.D. Akımı (kA) — isteğe bağlı',

          renk: renk,
        ),

        const SizedBox(height: 14),

        _hesaplaButonu(
          renk: renk,

          onTap: _kesiciHesapla,

          etiket: 'Ana Kesici Kontrolü Yap',
        ),

        if (_kesiciSonuc != null) ...[
          const SizedBox(height: 14),

          _sonucKutusu(sonuc: _kesiciSonuc!, uygun: _kesiciUygun, renk: renk),
        ],
      ],
    );
  }

  // â”€â”€ Kablo Kesiti Sekmesi â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

  Widget _kabloSekme(Color renk, Color dk) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        _baslikCubuk(
          icon: Icons.cable_rounded,

          baslik: 'Kablo Kesiti Hesabı',

          alt: 'IEC 60364-5-52 — Gerilim düşümü ve akım kapasitesi',

          renk: renk,
        ),

        const SizedBox(height: 12),

        _dropdown(
          etiket: 'Sistem Gerilimi',

          deger: _gerilim,

          secenekler: const ['400 V (3F)', '230 V (1F)'],

          aciklama: '',

          renk: renk,

          onDegisti: (v) => setState(() => _gerilim = v!),
        ),

        const SizedBox(height: 10),

        _dropdown(
          etiket: 'İletken Malzeme',

          deger: _kabloMalzeme,

          secenekler: const ['Bakır', 'Alüminyum'],

          aciklama:
              'Bakır: ρ = 0,0178 Ω·mm²/m  |  Alüminyum: ρ = 0,0282 Ω·mm²/m',

          renk: renk,

          onDegisti: (v) => setState(() => _kabloMalzeme = v!),
        ),

        const SizedBox(height: 10),

        _dropdown(
          etiket: 'Kablo Tipi',

          deger: _kabloTip,

          secenekler: const [
            'YVV (PVC)',

            'YXCV (XLPE)',

            'NYY (PVC)',

            'N2XY (XLPE)',
          ],

          aciklama:
              'Kapasite değerleri toprak döşeme, 3 iletken, 20°C referanstır.',

          renk: renk,

          onDegisti: (v) => setState(() => _kabloTip = v!),
        ),

        const SizedBox(height: 10),

        _inputAlani(ctrl: _kabloYukCtrl, etiket: 'Yük Akımı (A)', renk: renk),

        const SizedBox(height: 10),

        _inputAlani(
          ctrl: _kabloUzunCtrl,

          etiket: 'Kablo Uzunluğu (m)',

          renk: renk,
        ),

        const SizedBox(height: 14),

        _hesaplaButonu(
          renk: renk,

          onTap: _kabloHesapla,

          etiket: 'Kesit Hesapla',
        ),

        if (_kabloSonuc != null) ...[
          const SizedBox(height: 14),

          // Gerilim dÃ¼ÅŸÃ¼mÃ¼ gÃ¶stergesi
          if (_gerilimDusum != null)
            _gerilimDusumBar(_gerilimDusum!, _onerilen!, renk),

          const SizedBox(height: 10),

          _sonucKutusu(sonuc: _kabloSonuc!, uygun: _kabloUygun, renk: renk),
        ],
      ],
    );
  }

  Widget _gerilimDusumBar(double yuzde, double kesit, Color renk) {
    final oran = (yuzde / 5.0).clamp(0.0, 1.0);

    final rengi = yuzde <= 3.0
        ? kGreen
        : yuzde <= 5.0
        ? kAmber
        : kRed;

    return Container(
      padding: const EdgeInsets.all(12),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(10),

        border: Border.all(color: Colors.grey.shade200),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),

            blurRadius: 6,

            offset: const Offset(0, 2),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,

            children: [
              Text(
                'Önerilen Kesit: ${kesit.toStringAsFixed(0)} mm²',

                style: TextStyle(
                  fontWeight: FontWeight.w800,

                  fontSize: 14,

                  color: renk,
                ),
              ),

              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),

                decoration: BoxDecoration(
                  color: rengi.withOpacity(0.12),

                  borderRadius: BorderRadius.circular(8),

                  border: Border.all(color: rengi.withOpacity(0.4)),
                ),

                child: Text(
                  'ΔU = %${yuzde.toStringAsFixed(2)}',

                  style: TextStyle(
                    color: rengi,

                    fontSize: 12,

                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          ClipRRect(
            borderRadius: BorderRadius.circular(4),

            child: LinearProgressIndicator(
              value: oran,

              minHeight: 8,

              backgroundColor: Colors.grey.shade200,

              valueColor: AlwaysStoppedAnimation<Color>(rengi),
            ),
          ),

          const SizedBox(height: 4),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,

            children: [
              const Text(
                '%0',

                style: TextStyle(fontSize: 10, color: Colors.black38),
              ),

              Text(
                'Maks. %5,0 (IEC 60364-5-52)',

                style: const TextStyle(fontSize: 10, color: Colors.black38),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // â”€â”€ Ortak UI bileÅŸenleri â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

  Widget _baslikCubuk({
    required IconData icon,

    required String baslik,

    required String alt,

    required Color renk,
  }) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),

          decoration: BoxDecoration(
            color: renk.withOpacity(0.12),

            borderRadius: BorderRadius.circular(8),
          ),

          child: Icon(icon, color: renk, size: 18),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Text(
                baslik,

                style: const TextStyle(
                  fontSize: 14,

                  fontWeight: FontWeight.w800,
                ),
              ),

              Text(
                alt,

                style: const TextStyle(fontSize: 11, color: Colors.black45),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _dropdown({
    required String etiket,

    required String deger,

    required List<String> secenekler,

    required String aciklama,

    required Color renk,

    required ValueChanged<String?> onDegisti,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Text(
          etiket,

          style: const TextStyle(
            fontSize: 13,

            fontWeight: FontWeight.w600,

            color: Colors.black87,
          ),
        ),

        const SizedBox(height: 6),

        Container(
          decoration: BoxDecoration(
            color: Colors.white,

            border: Border.all(color: Colors.grey.shade300),

            borderRadius: BorderRadius.circular(10),
          ),

          padding: const EdgeInsets.symmetric(horizontal: 12),

          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: deger,

              isExpanded: true,

              items: secenekler
                  .map(
                    (s) => DropdownMenuItem(
                      value: s,

                      child: Text(s, style: const TextStyle(fontSize: 13)),
                    ),
                  )
                  .toList(),

              onChanged: onDegisti,
            ),
          ),
        ),

        if (aciklama.isNotEmpty) ...[
          const SizedBox(height: 4),

          Text(
            aciklama,

            style: const TextStyle(fontSize: 11, color: Colors.black45),
          ),
        ],
      ],
    );
  }

  Widget _inputAlani({
    required TextEditingController ctrl,

    required String etiket,

    required Color renk,
  }) {
    return TextFormField(
      controller: ctrl,

      keyboardType: const TextInputType.numberWithOptions(decimal: true),

      decoration: InputDecoration(
        labelText: etiket,

        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),

          borderSide: BorderSide(color: renk, width: 1.5),
        ),

        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,

          vertical: 12,
        ),

        isDense: true,
      ),

      style: const TextStyle(fontSize: 13),
    );
  }

  Widget _hesaplaButonu({
    required Color renk,

    required VoidCallback onTap,

    required String etiket,
  }) {
    return SizedBox(
      width: double.infinity,

      child: FilledButton.icon(
        onPressed: onTap,

        icon: const Icon(Icons.calculate_rounded, size: 18),

        label: Text(
          etiket,

          style: const TextStyle(fontWeight: FontWeight.w700),
        ),

        style: FilledButton.styleFrom(
          backgroundColor: renk,

          padding: const EdgeInsets.symmetric(vertical: 14),

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    );
  }

  Widget _sonucKutusu({
    required String sonuc,

    required bool uygun,

    required Color renk,
  }) {
    final satirlar = sonuc.split('\n');

    return Container(
      width: double.infinity,

      decoration: BoxDecoration(
        color: Colors.grey.shade50,

        borderRadius: BorderRadius.circular(12),

        border: Border.all(
          color: uygun ? kGreen.withOpacity(0.4) : kRed.withOpacity(0.4),

          width: 1,
        ),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),

            blurRadius: 6,

            offset: const Offset(0, 2),
          ),
        ],
      ),

      padding: const EdgeInsets.all(14),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Row(
            children: [
              Icon(
                uygun ? Icons.check_circle_rounded : Icons.warning_rounded,

                color: uygun ? kGreen : kRed,

                size: 16,
              ),

              const SizedBox(width: 6),

              Text(
                'Değerlendirme Sonucu',

                style: TextStyle(
                  fontWeight: FontWeight.w800,

                  fontSize: 13,

                  color: uygun ? kGreen : kRed,
                ),
              ),
            ],
          ),

          const Divider(height: 16),

          ...satirlar.map(
            (s) => s.isEmpty
                ? const SizedBox(height: 4)
                : Padding(
                    padding: const EdgeInsets.only(bottom: 3),

                    child: Text(
                      s,

                      style: TextStyle(
                        fontSize: 12.5,

                        color: s.startsWith('✓')
                            ? kGreen
                            : s.startsWith('✗')
                            ? kRed
                            : s.startsWith('──')
                            ? Colors.black54
                            : Colors.black87,

                        fontWeight:
                            (s.startsWith('──') ||
                                s.startsWith('●') ||
                                s.startsWith('✓') ||
                                s.startsWith('✗'))
                            ? FontWeight.w600
                            : FontWeight.normal,

                        fontFamily: 'monospace',
                      ),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

// Sekme Ã‡ubuÄŸu â€” Elektrik panoda kullanÄ±lÄ±r

class _SekmeBar extends StatelessWidget {
  const _SekmeBar({
    required this.sekmeler,

    required this.secili,

    required this.renk,

    required this.onSecildi,
  });

  final List<String> sekmeler;

  final int secili;

  final Color renk;

  final ValueChanged<int> onSecildi;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade100,

        borderRadius: BorderRadius.circular(12),
      ),

      padding: const EdgeInsets.all(4),

      child: Row(
        children: sekmeler.asMap().entries.map((e) {
          final secildi = e.key == secili;

          return Expanded(
            child: GestureDetector(
              onTap: () => onSecildi(e.key),

              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),

                padding: const EdgeInsets.symmetric(vertical: 8),

                decoration: BoxDecoration(
                  color: secildi ? renk : Colors.transparent,

                  borderRadius: BorderRadius.circular(8),
                ),

                child: Text(
                  e.value,

                  textAlign: TextAlign.center,

                  style: TextStyle(
                    fontSize: 11,

                    fontWeight: FontWeight.w700,

                    color: secildi ? Colors.white : Colors.black54,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

// â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•

// EndÃ¼striyel Raf Tolerans KontrolÃ¼ (TS EN 15620)

// â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•

class _RafKontrolKarti extends StatefulWidget {
  const _RafKontrolKarti();

  @override
  State<_RafKontrolKarti> createState() => _RafKontrolKartiState();
}

class _RafKontrolKartiState extends State<_RafKontrolKarti> {
  static const Color _kMavi = Color(0xFF0369A1);

  // Raf tipi secimi

  String _rafTipi = 'APR'; // APR | DriveIn | Konsol | Mobil

  // Kolon Duseylik

  final _hCtrl = TextEditingController();

  final _dOlcCtrl = TextEditingController();

  // Yerel Egrilik

  final _lCtrl = TextEditingController();

  final _dYerelCtrl = TextEditingController();

  // Kiris Seviye Farki

  final _kirisCtrl = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  // Sonuclar - Duseylik

  double? _limitDuzseylik;

  double? _olcuDuzseylik;

  double? _aciDerece;

  double? _aciMrad;

  double? _limitAciDerece;

  double? _limitAciMrad;

  String? _durumDuzseylik;

  // Sonuclar - Yerel

  double? _limitYerel;

  double? _olcuYerel;

  String? _durumYerel;

  // Sonuclar - Kiris

  static const double _limitKiris = 5.0;

  double? _olcuKiris;

  String? _durumKiris;

  @override
  void dispose() {
    _hCtrl.dispose();

    _dOlcCtrl.dispose();

    _lCtrl.dispose();

    _dYerelCtrl.dispose();

    _kirisCtrl.dispose();

    super.dispose();
  }

  String? _sayiDogrula(String? v) {
    if (v == null || v.trim().isEmpty) return 'Zorunlu alan';

    if (double.tryParse(v.replaceAll(',', '.')) == null)
      return 'Geçerli sayı girin';

    return null;
  }

  String? _sayiDogrulaOps(String? v) {
    if (v == null || v.trim().isEmpty) return null;

    if (double.tryParse(v.replaceAll(',', '.')) == null)
      return 'Geçerli sayı girin';

    return null;
  }

  // â”€â”€ Raf Tipi SeÃ§ici: 2Ã—2 satÄ±r yapÄ±sÄ±, her kart sabit yÃ¼kseklik â”€â”€â”€â”€â”€â”€â”€â”€â”€

  Widget _buildRafTipiSecici() {
    final tipleri = [
      ('APR', 'Ayarlanabilir\nPalet Rafı', 'TS EN 15620', _RafTipiSekil.apr),

      (
        'DriveIn',

        'Drive-in /\nDrive-through',

        'FEM 10.2.07',

        _RafTipiSekil.driveIn,
      ),

      (
        'Konsol',

        'Konsol Raf\n(Cantilever)',

        'FEM 10.2.09',

        _RafTipiSekil.konsol,
      ),

      ('Mobil', 'Hareketli\nRaf (Mobile)', 'FEM 10.2.08', _RafTipiSekil.mobil),
    ];

    return Column(
      children: [
        Row(
          children: [
            Expanded(child: _rafKarti(tipleri[0])),

            const SizedBox(width: 8),

            Expanded(child: _rafKarti(tipleri[1])),
          ],
        ),

        const SizedBox(height: 8),

        Row(
          children: [
            Expanded(child: _rafKarti(tipleri[2])),

            const SizedBox(width: 8),

            Expanded(child: _rafKarti(tipleri[3])),
          ],
        ),
      ],
    );
  }

  Widget _rafKarti((String, String, String, _RafTipiSekil) tip) {
    final secili = _rafTipi == tip.$1;

    return GestureDetector(
      onTap: () => setState(() {
        _rafTipi = tip.$1;

        _limitDuzseylik = null;

        _olcuDuzseylik = null;

        _durumDuzseylik = null;

        _limitYerel = null;

        _olcuYerel = null;

        _durumYerel = null;

        _olcuKiris = null;

        _durumKiris = null;
      }),

      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),

        height: 130,

        decoration: BoxDecoration(
          color: secili ? _kMavi : Colors.white,

          borderRadius: BorderRadius.circular(10),

          border: Border.all(
            color: secili ? _kMavi : const Color(0xFFCBD5E1),

            width: secili ? 2 : 1,
          ),

          boxShadow: secili
              ? [
                  BoxShadow(
                    color: _kMavi.withAlpha(60),

                    blurRadius: 6,

                    offset: const Offset(0, 2),
                  ),
                ]
              : [],
        ),

        padding: const EdgeInsets.fromLTRB(8, 8, 8, 6),

        child: Column(
          children: [
            Expanded(
              child: CustomPaint(
                size: Size.infinite,

                painter: _RafTipiResimPainter(
                  tip: tip.$4,

                  color: secili ? Colors.white : _kMavi,
                ),
              ),
            ),

            const SizedBox(height: 4),

            Text(
              tip.$2,

              textAlign: TextAlign.center,

              style: TextStyle(
                fontSize: 10.5,

                fontWeight: FontWeight.w700,

                height: 1.3,

                color: secili ? Colors.white : const Color(0xFF1E3A5F),
              ),
            ),

            Text(
              tip.$3,

              textAlign: TextAlign.center,

              style: TextStyle(
                fontSize: 9,

                color: secili ? Colors.white70 : const Color(0xFF64748B),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _hesapla() {
    if (!_formKey.currentState!.validate()) return;

    // Tipe gore limitler

    final duseylikBolen = _rafTipi == 'APR'
        ? 350.0
        : _rafTipi == 'DriveIn'
        ? 200.0
        : _rafTipi == 'Konsol'
        ? 250.0
        : 350.0; // Mobil = 350

    final yerelBolen = _rafTipi == 'APR'
        ? 750.0
        : _rafTipi == 'Konsol'
        ? 750.0
        : null; // DriveIn & Mobil yerel eÄŸrilik yok

    final H = double.parse(_hCtrl.text.replaceAll(',', '.')) * 1000;

    final dOlc = double.parse(_dOlcCtrl.text.replaceAll(',', '.'));

    final limitDuzseylik = H / duseylikBolen;

    final aciRad = math.atan(dOlc / H);

    final limitAciRad = math.atan(1.0 / duseylikBolen);

    final lTxt = _lCtrl.text.trim();

    final dYerelTxt = _dYerelCtrl.text.trim();

    double? limitYerel;

    double? olcuYerel;

    String? durumYerel;

    if (yerelBolen != null && lTxt.isNotEmpty && dYerelTxt.isNotEmpty) {
      final L = double.tryParse(lTxt.replaceAll(',', '.'));

      final dy = double.tryParse(dYerelTxt.replaceAll(',', '.'));

      if (L != null && dy != null && L > 0) {
        limitYerel = (L * 1000) / yerelBolen;

        olcuYerel = dy;

        durumYerel = dy <= limitYerel ? 'UYGUN' : 'SINIR AŞILDI';
      }
    }

    final kirisTxt = _kirisCtrl.text.trim();

    double? olcuKiris;

    String? durumKiris;

    if (kirisTxt.isNotEmpty) {
      final k = double.tryParse(kirisTxt.replaceAll(',', '.'));

      if (k != null) {
        olcuKiris = k;

        durumKiris = k <= _limitKiris ? 'UYGUN' : 'SINIR AŞILDI';
      }
    }

    setState(() {
      _limitDuzseylik = limitDuzseylik;

      _olcuDuzseylik = dOlc;

      _aciDerece = aciRad * (180.0 / math.pi);

      _aciMrad = aciRad * 1000.0;

      _limitAciDerece = limitAciRad * (180.0 / math.pi);

      _limitAciMrad = limitAciRad * 1000.0;

      _durumDuzseylik = dOlc <= limitDuzseylik ? 'UYGUN' : 'SINIR AŞILDI';

      _limitYerel = limitYerel;

      _olcuYerel = olcuYerel;

      _durumYerel = durumYerel;

      _olcuKiris = olcuKiris;

      _durumKiris = durumKiris;
    });
  }

  Widget _durumBadge(String durum) {
    final uygun = durum == 'UYGUN';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),

      decoration: BoxDecoration(
        color: uygun ? const Color(0xFF16A34A) : const Color(0xFFDC2626),

        borderRadius: BorderRadius.circular(6),
      ),

      child: Row(
        mainAxisSize: MainAxisSize.min,

        children: [
          Icon(
            uygun ? Icons.check_circle_rounded : Icons.cancel_rounded,

            size: 14,

            color: Colors.white,
          ),

          const SizedBox(width: 5),

          Text(
            durum,

            style: const TextStyle(
              color: Colors.white,

              fontSize: 12,

              fontWeight: FontWeight.w800,

              letterSpacing: 0.4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _sonucSatiri(
    String etiket,

    String olcu,

    String limit,

    String? durum, {

    String? madde,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),

      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  etiket,

                  style: const TextStyle(
                    fontSize: 11,

                    fontWeight: FontWeight.w700,

                    color: Colors.white70,
                  ),
                ),

                const SizedBox(height: 2),

                Text(
                  'Olculen: $olcu   |   Izin: $limit',

                  style: const TextStyle(
                    fontSize: 12,

                    color: Colors.white,

                    fontFamily: 'monospace',
                  ),
                ),

                if (madde != null) ...[
                  const SizedBox(height: 2),

                  Text(
                    madde,

                    style: const TextStyle(
                      fontSize: 9.5,

                      color: Colors.white54,

                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ],
            ),
          ),

          if (durum != null) _durumBadge(durum),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          // â”€â”€ Raf Tipi SeÃ§imi â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
          const Text(
            'Raf Sistemi Tipi',

            style: TextStyle(
              fontSize: 13,

              fontWeight: FontWeight.w800,

              color: Color(0xFF1E3A5F),
            ),
          ),

          const SizedBox(height: 10),

          _buildRafTipiSecici(),

          const SizedBox(height: 16),

          Container(
            width: double.infinity,

            padding: const EdgeInsets.all(12),

            decoration: BoxDecoration(
              color: _kMavi.withOpacity(0.07),

              borderRadius: BorderRadius.circular(10),

              border: Border.all(color: _kMavi.withOpacity(0.25)),
            ),

            child: Text(
              _rafTipi == 'APR'
                  ? 'TS EN 15620 — Ayarlanabilir Paletli Raf (APR)\n'
                        'Düşeylik: d ≤ H/350  |  Yerel eğrilik: d ≤ L/750  |  Kiriş farkı ≤ 5 mm'
                  : _rafTipi == 'DriveIn'
                  ? 'FEM 10.2.07 — Drive-in / Drive-through Raf\n'
                        'Düşeylik: d ≤ H/200  |  Yerel eğrilik kontrolü uygulanmaz  |  Kiriş farkı ≤ 5 mm'
                  : _rafTipi == 'Konsol'
                  ? 'FEM 10.2.09 — Konsol Raf (Cantilever)\n'
                        'Düşeylik: d ≤ H/250  |  Kol seviye farkı ≤ 5 mm  |  Kol açısı ≤ 1°'
                  : 'FEM 10.2.08 — Hareketli Raf (Mobile)\n'
                        'Düşeylik: d ≤ H/350  |  Ray paralellik ≤ 3 mm  |  Kiriş farkı ≤ 5 mm',

              style: TextStyle(
                fontFamily: 'monospace',

                fontSize: 10,

                color: _kMavi,

                height: 1.65,
              ),
            ),
          ),

          const SizedBox(height: 20),

          // BOLUM 1: Kolon dÃ¼ÅŸeylik
          Container(
            padding: const EdgeInsets.all(10),

            decoration: BoxDecoration(
              color: _kMavi.withOpacity(0.05),

              borderRadius: BorderRadius.circular(10),

              border: Border.all(color: _kMavi.withOpacity(0.2)),
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.straighten_rounded,

                      size: 16,

                      color: Color(0xFF0369A1),
                    ),

                    const SizedBox(width: 6),

                    const Expanded(
                      child: Text(
                        'Kolon Düşeylik Sapması',

                        style: TextStyle(
                          fontSize: 13,

                          fontWeight: FontWeight.w800,

                          color: Color(0xFF0369A1),
                        ),
                      ),
                    ),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,

                        vertical: 2,
                      ),

                      decoration: BoxDecoration(
                        color: const Color(0xFF0369A1).withOpacity(0.12),

                        borderRadius: BorderRadius.circular(4),
                      ),

                      child: const Text(
                        'EN 15620 - H / 350',

                        style: TextStyle(
                          fontSize: 9,

                          color: Color(0xFF0369A1),

                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                SizedBox(
                  height: 68,

                  width: double.infinity,

                  child: CustomPaint(
                    painter: _RafDuseylikPainter(
                      color: const Color(0xFF0369A1),
                    ),
                  ),
                ),

                const SizedBox(height: 8),

                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _hCtrl,

                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),

                        inputFormatters: [
                          FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                        ],

                        validator: _sayiDogrula,

                        decoration: InputDecoration(
                          labelText: 'Kolon yüksekliği H',

                          suffixText: 'm',

                          hintText: 'örn: 6',

                          isDense: true,

                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),

                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 10,

                            vertical: 8,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 8),

                    Expanded(
                      child: TextFormField(
                        controller: _dOlcCtrl,

                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),

                        inputFormatters: [
                          FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                        ],

                        validator: _sayiDogrula,

                        decoration: InputDecoration(
                          labelText: 'Yatay Sapma δ',

                          suffixText: 'mm',

                          hintText: 'örn: 15',

                          isDense: true,

                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),

                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 10,

                            vertical: 8,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 8),

          // BOLUM 2: Yerel EÄŸrilik
          Container(
            padding: const EdgeInsets.all(10),

            decoration: BoxDecoration(
              color: const Color(0xFF0284C7).withOpacity(0.05),

              borderRadius: BorderRadius.circular(10),

              border: Border.all(
                color: const Color(0xFF0284C7).withOpacity(0.2),
              ),
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.show_chart_rounded,

                      size: 16,

                      color: Color(0xFF0284C7),
                    ),

                    const SizedBox(width: 6),

                    const Expanded(
                      child: Text(
                        'Çerçeve Yerel Eğrilik',

                        style: TextStyle(
                          fontSize: 13,

                          fontWeight: FontWeight.w800,

                          color: Color(0xFF0284C7),
                        ),
                      ),
                    ),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,

                        vertical: 2,
                      ),

                      decoration: BoxDecoration(
                        color: const Color(0xFF0284C7).withOpacity(0.12),

                        borderRadius: BorderRadius.circular(4),
                      ),

                      child: const Text(
                        'EN 15620 - L / 750  (opsiyonel)',

                        style: TextStyle(
                          fontSize: 9,

                          color: Color(0xFF0284C7),

                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                SizedBox(
                  height: 62,

                  width: double.infinity,

                  child: CustomPaint(
                    painter: _RafYerelEgrilikPainter(
                      color: const Color(0xFF0284C7),
                    ),
                  ),
                ),

                const SizedBox(height: 8),

                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _lCtrl,

                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),

                        inputFormatters: [
                          FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                        ],

                        validator: _sayiDogrulaOps,

                        decoration: InputDecoration(
                          labelText: 'L (ankraj arası)',

                          suffixText: 'm',

                          hintText: 'örn: 2.4',

                          isDense: true,

                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),

                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 10,

                            vertical: 8,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 8),

                    Expanded(
                      child: TextFormField(
                        controller: _dYerelCtrl,

                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),

                        inputFormatters: [
                          FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                        ],

                        validator: _sayiDogrulaOps,

                        decoration: InputDecoration(
                          labelText: 'δ (yerel eğrilik)',

                          suffixText: 'mm',

                          hintText: 'örn: 3',

                          isDense: true,

                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),

                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 10,

                            vertical: 8,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 8),

          // BOLUM 3: Kiris Seviye Farki
          Container(
            padding: const EdgeInsets.all(10),

            decoration: BoxDecoration(
              color: const Color(0xFF059669).withOpacity(0.05),

              borderRadius: BorderRadius.circular(10),

              border: Border.all(
                color: const Color(0xFF059669).withOpacity(0.2),
              ),
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.height_rounded,

                      size: 16,

                      color: Color(0xFF059669),
                    ),

                    const SizedBox(width: 6),

                    const Expanded(
                      child: Text(
                        'Kiriş Kolu Yükseklik Farkı',

                        style: TextStyle(
                          fontSize: 13,

                          fontWeight: FontWeight.w800,

                          color: Color(0xFF059669),
                        ),
                      ),
                    ),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,

                        vertical: 2,
                      ),

                      decoration: BoxDecoration(
                        color: const Color(0xFF059669).withOpacity(0.12),

                        borderRadius: BorderRadius.circular(4),
                      ),

                      child: const Text(
                        'EN 15620 - max 5 mm  (opsiyonel)',

                        style: TextStyle(
                          fontSize: 9,

                          color: Color(0xFF059669),

                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                SizedBox(
                  height: 68,

                  width: double.infinity,

                  child: CustomPaint(
                    painter: _RafKirisFarkiPainter(
                      color: const Color(0xFF059669),
                    ),
                  ),
                ),

                const SizedBox(height: 8),

                TextFormField(
                  controller: _kirisCtrl,

                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),

                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                  ],

                  validator: _sayiDogrulaOps,

                  decoration: InputDecoration(
                    labelText: 'Ölçülen Yükseklik Farkı',

                    suffixText: 'mm',

                    hintText: 'örn: 4',

                    isDense: true,

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),

                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 10,

                      vertical: 8,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          SizedBox(
            width: double.infinity,

            child: FilledButton.icon(
              icon: const Icon(Icons.rule_rounded),

              label: const Text('Tolerans Kontrolu Yap'),

              style: FilledButton.styleFrom(
                backgroundColor: _kMavi,

                padding: const EdgeInsets.symmetric(vertical: 11),

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),

              onPressed: _hesapla,
            ),
          ),

          if (_olcuDuzseylik != null) ...[
            const SizedBox(height: 16),

            Container(
              width: double.infinity,

              padding: const EdgeInsets.all(16),

              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,

                  end: Alignment.bottomRight,

                  colors: [Color(0xFF0369A1), Color(0xFF0284C7)],
                ),

                borderRadius: BorderRadius.circular(12),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  const Text(
                    'TOLERANS KONTROL SONUÇLARI',

                    style: TextStyle(
                      color: Colors.white70,

                      fontSize: 11,

                      fontWeight: FontWeight.w600,

                      letterSpacing: 1.2,
                    ),
                  ),

                  const SizedBox(height: 14),

                  _sonucSatiri(
                    'Kolon Düşeylik Sapması  (H / ${_rafTipi == 'APR'
                        ? 350
                        : _rafTipi == 'DriveIn'
                        ? 200
                        : _rafTipi == 'Konsol'
                        ? 250
                        : 350})',

                    '${_olcuDuzseylik!.toStringAsFixed(1)} mm',

                    '${_limitDuzseylik!.toStringAsFixed(1)} mm',

                    _durumDuzseylik,

                    madde: _rafTipi == 'APR'
                        ? 'TS EN 15620:2008 Md. 4.2 — kolon global düşeylik sapması'
                        : _rafTipi == 'DriveIn'
                        ? 'FEM 10.2.07 — drive-in kolon düşeylik sapması'
                        : _rafTipi == 'Konsol'
                        ? 'FEM 10.2.09 — konsol raf kolon düşeylik sapması'
                        : 'FEM 10.2.08 — hareketli raf kolon düşeylik sapması',
                  ),

                  const SizedBox(height: 8),

                  Container(
                    padding: const EdgeInsets.all(10),

                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.10),

                      borderRadius: BorderRadius.circular(8),
                    ),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        const Text(
                          'Eğim Açısı  q = arctan(d / H)',

                          style: TextStyle(
                            fontSize: 11,

                            fontWeight: FontWeight.w700,

                            color: Colors.white70,
                          ),
                        ),

                        const SizedBox(height: 8),

                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Text(
                                    '${_aciDerece!.toStringAsFixed(3)}\u00b0',

                                    style: const TextStyle(
                                      fontSize: 20,

                                      fontWeight: FontWeight.w800,

                                      color: Colors.white,
                                    ),
                                  ),

                                  Text(
                                    '\u2264 ${_limitAciDerece!.toStringAsFixed(3)}\u00b0 izin',

                                    style: TextStyle(
                                      fontSize: 10,

                                      color: Colors.white.withOpacity(0.7),
                                    ),
                                  ),

                                  const Text(
                                    'Derece (\u00b0)',

                                    style: TextStyle(
                                      fontSize: 10,

                                      color: Colors.white54,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            Container(
                              width: 1,

                              height: 44,

                              color: Colors.white30,
                            ),

                            const SizedBox(width: 12),

                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Text(
                                    '${_aciMrad!.toStringAsFixed(2)} mrad',

                                    style: const TextStyle(
                                      fontSize: 20,

                                      fontWeight: FontWeight.w800,

                                      color: Colors.white,
                                    ),
                                  ),

                                  Text(
                                    '\u2264 ${_limitAciMrad!.toStringAsFixed(2)} mrad izin',

                                    style: TextStyle(
                                      fontSize: 10,

                                      color: Colors.white.withOpacity(0.7),
                                    ),
                                  ),

                                  const Text(
                                    'Miliradian (mrad)',

                                    style: TextStyle(
                                      fontSize: 10,

                                      color: Colors.white54,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  if (_durumYerel != null) ...[
                    const SizedBox(height: 8),

                    Divider(color: Colors.white.withOpacity(0.2)),

                    const SizedBox(height: 4),

                    _sonucSatiri(
                      'Yerel Eğrilik  (L / ${_rafTipi == 'Konsol' ? 750 : 750})',

                      '${_olcuYerel!.toStringAsFixed(1)} mm',

                      '${_limitYerel!.toStringAsFixed(1)} mm',

                      _durumYerel,

                      madde: _rafTipi == 'Konsol'
                          ? 'FEM 10.2.09 — konsol kolon yerel eğriliği'
                          : 'TS EN 15620:2008 Md. 4.3.2 — iki ankraj arası kolon eğriliği',
                    ),
                  ],

                  if (_durumKiris != null) ...[
                    const SizedBox(height: 8),

                    Divider(color: Colors.white.withOpacity(0.2)),

                    const SizedBox(height: 4),

                    _sonucSatiri(
                      'Kiriş Kolu Yükseklik Farkı  (≤ 5 mm)',

                      '${_olcuKiris!.toStringAsFixed(1)} mm',

                      '${_limitKiris.toStringAsFixed(0)} mm',

                      _durumKiris,

                      madde:
                          'TS EN 15620:2008 Md. 4.4 — aynı seviyedeki kiriş kolları arası fark',
                    ),
                  ],
                ],
              ),
            ),

            const SizedBox(height: 10),

            Container(
              width: double.infinity,

              padding: const EdgeInsets.all(12),

              decoration: BoxDecoration(
                color: const Color(0xFFEFF6FF),

                borderRadius: BorderRadius.circular(10),

                border: Border.all(
                  color: const Color(0xFF0369A1).withOpacity(0.3),
                ),
              ),

              child: RichText(
                text: TextSpan(
                  style: const TextStyle(
                    fontSize: 12,

                    color: Color(0xFF1E3A5F),

                    height: 1.55,
                  ),

                  children: [
                    const TextSpan(
                      text: 'Kullanılan değerler\n',

                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),

                    TextSpan(
                      text:
                          '- H = ${_hCtrl.text} m  ->  Limit: ${_limitDuzseylik!.toStringAsFixed(1)} mm  (H/350)\n'
                          '- Ölçülen d = ${_olcuDuzseylik!.toStringAsFixed(1)} mm'
                          '  |  Eğim: ${_aciDerece!.toStringAsFixed(3)} deg  (${_aciMrad!.toStringAsFixed(2)} mrad)\n'
                          '- Limit açı: max ${_limitAciDerece!.toStringAsFixed(3)} deg  (${_limitAciMrad!.toStringAsFixed(2)} mrad)\n',
                    ),

                    if (_durumYerel != null)
                      TextSpan(
                        text:
                            '- Yerel L = ${_lCtrl.text} m  ->  Limit: ${_limitYerel!.toStringAsFixed(1)} mm (L/750)'
                            '  |  Ölçülen: ${_olcuYerel!.toStringAsFixed(1)} mm\n',
                      ),

                    if (_durumKiris != null)
                      TextSpan(
                        text:
                            '- Kiris seviye farki: ${_olcuKiris!.toStringAsFixed(1)} mm  |  Limit: 5 mm\n',
                      ),

                    const TextSpan(
                      text: 'Kaynak: TS EN 15620:2008',

                      style: TextStyle(fontStyle: FontStyle.italic),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// â”€â”€â”€ Raf Tolerans Åema BoyucularÄ± â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

// Kolon DÃ¼ÅŸeylik SapmasÄ± ÅŸemasÄ±:

// Sol: dÃ¼zgÃ¼n dikey kolon (ideal)  â€”  SaÄŸ: eÄŸik kolon, H ve Î´ Ã¶lÃ§Ã¼leri

class _RafDuseylikPainter extends CustomPainter {
  final Color color;

  const _RafDuseylikPainter({required this.color});

  @override
  void paint(Canvas canvas, Size s) {
    final p = Paint()
      ..color = color
      ..strokeWidth = 1.8
      ..style = PaintingStyle.stroke;

    final pFill = Paint()
      ..color = color.withAlpha(30)
      ..style = PaintingStyle.fill;

    final pDash = Paint()
      ..color = color.withAlpha(90)
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    final cx = s.width / 2;

    final top = 6.0;

    final bot = s.height - 8.0;

    final colW = 8.0;

    final half = cx * 0.5;

    // â”€â”€ Sol: ideyal dik kolon â”€â”€

    final x0 = s.width * 0.18;

    final idealPath = Path()
      ..addRect(Rect.fromLTWH(x0 - colW / 2, top, colW, bot - top));

    canvas.drawPath(idealPath, pFill);

    canvas.drawPath(idealPath, p);

    // zemin Ã§izgisi

    canvas.drawLine(Offset(x0 - 18, bot), Offset(x0 + 18, bot), p);

    // tarama (zemin)

    for (var i = 0; i < 5; i++) {
      canvas.drawLine(
        Offset(x0 - 14 + i * 7.0, bot),

        Offset(x0 - 14 + i * 7.0 - 6, bot + 6),

        pDash,
      );
    }

    _lbl(canvas, 'IDEAL', Offset(x0, top - 2), color, 8.5, center: true);

    // â”€â”€ SaÄŸ: eÄŸik kolon â”€â”€

    final x1 = s.width * 0.62;

    final dxTop = 22.0; // Ã¼stte sapma

    final egilPath = Path()
      ..moveTo(x1 - colW / 2, bot)
      ..lineTo(x1 + colW / 2, bot)
      ..lineTo(x1 + colW / 2 + dxTop, top)
      ..lineTo(x1 - colW / 2 + dxTop, top)
      ..close();

    canvas.drawPath(egilPath, pFill);

    canvas.drawPath(egilPath, p);

    // zemin Ã§izgisi

    canvas.drawLine(Offset(x1 - 18, bot), Offset(x1 + 18, bot), p);

    for (var i = 0; i < 5; i++) {
      canvas.drawLine(
        Offset(x1 - 14 + i * 7.0, bot),

        Offset(x1 - 14 + i * 7.0 - 6, bot + 6),

        pDash,
      );
    }

    // kesikli ideal Ã§izgi (referans)

    _dashLine(canvas, Offset(x1, bot), Offset(x1, top), pDash);

    // H oku (sol kenar)

    final arH = Paint()
      ..color = color
      ..strokeWidth = 1.3;

    canvas.drawLine(Offset(x1 - 22, bot), Offset(x1 - 22, top), arH);

    canvas.drawLine(Offset(x1 - 22, bot), Offset(x1 - 18, bot + 5), arH);

    canvas.drawLine(Offset(x1 - 22, top), Offset(x1 - 18, top - 5), arH);

    _lbl(canvas, 'H', Offset(x1 - 32, (top + bot) / 2), color, 9, center: true);

    // Î´ oku (Ã¼st yatay)

    final arD = Paint()
      ..color = color
      ..strokeWidth = 1.3;

    final dyY = top + 10;

    canvas.drawLine(Offset(x1, dyY), Offset(x1 + dxTop, dyY), arD);

    canvas.drawLine(Offset(x1, dyY), Offset(x1 + 5, dyY - 4), arD);

    canvas.drawLine(
      Offset(x1 + dxTop, dyY),

      Offset(x1 + dxTop - 5, dyY - 4),

      arD,
    );

    _lbl(canvas, 'δ', Offset(x1 + dxTop / 2, dyY - 12), color, 9, center: true);

    _lbl(canvas, 'ÖLÇÜLEN', Offset(x1 + dxTop + 6, top + 8), color, 8.5);
  }

  void _dashLine(Canvas canvas, Offset a, Offset b, Paint p) {
    const seg = 5.0;

    final dx = b.dx - a.dx;

    final dy = b.dy - a.dy;

    final len = math.sqrt(dx * dx + dy * dy);

    final steps = (len / (seg * 2)).floor();

    for (var i = 0; i < steps; i++) {
      final t0 = (i * 2 * seg) / len;

      final t1 = ((i * 2 + 1) * seg) / len;

      canvas.drawLine(
        Offset(a.dx + dx * t0, a.dy + dy * t0),

        Offset(a.dx + dx * t1, a.dy + dy * t1),

        p,
      );
    }
  }

  void _lbl(
    Canvas canvas,

    String t,

    Offset o,

    Color c,

    double sz, {

    bool center = false,
  }) {
    final tp = TextPainter(
      text: TextSpan(
        text: t,

        style: TextStyle(
          fontSize: sz,

          color: c,

          fontWeight: FontWeight.w700,

          fontFamily: 'monospace',
        ),
      ),

      textDirection: TextDirection.ltr,
    )..layout();

    tp.paint(canvas, center ? o.translate(-tp.width / 2, -tp.height / 2) : o);
  }

  @override
  bool shouldRepaint(_RafDuseylikPainter o) => o.color != color;
}

// Yerel EÄŸrilik ÅŸemasÄ±:

// Kolon iki ankraj noktasÄ± arasÄ±nda yayla/bow ÅŸeklinde eÄŸilmiÅŸ

class _RafYerelEgrilikPainter extends CustomPainter {
  final Color color;

  const _RafYerelEgrilikPainter({required this.color});

  @override
  void paint(Canvas canvas, Size s) {
    final p = Paint()
      ..color = color
      ..strokeWidth = 1.8
      ..style = PaintingStyle.stroke;

    final pDash = Paint()
      ..color = color.withAlpha(100)
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    final top = 10.0;

    final bot = s.height - 10.0;

    final x0 = s.width * 0.20;

    final x1 = s.width * 0.80;

    final midY = (top + bot) / 2;

    final bow = 18.0; // sapma miktarÄ± (px)

    final colW = 7.0;

    // DÃ¼z referans Ã§izgisi (ideal)

    _dashLine(canvas, Offset(x0, midY), Offset(x1, midY), pDash);

    // EÄŸri kolon (Bezier)

    final bowPath = Path()
      ..moveTo(x0, top)
      ..quadraticBezierTo(x0 + bow, midY, x0, bot)
      ..lineTo(x0 + colW, bot)
      ..quadraticBezierTo(x0 + bow + colW, midY, x0 + colW, top)
      ..close();

    final pFill = Paint()
      ..color = color.withAlpha(30)
      ..style = PaintingStyle.fill;

    canvas.drawPath(bowPath, pFill);

    canvas.drawPath(bowPath, p);

    // Ankraj noktalarÄ± (daire)

    final pCirc = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    canvas.drawCircle(Offset(x0 + colW / 2, top), 4.0, pCirc);

    canvas.drawCircle(Offset(x0 + colW / 2, bot), 4.0, pCirc);

    // L oku (dikey sol)

    final arL = Paint()
      ..color = color
      ..strokeWidth = 1.3;

    canvas.drawLine(Offset(x0 - 16, top), Offset(x0 - 16, bot), arL);

    canvas.drawLine(Offset(x0 - 16, top), Offset(x0 - 11, top + 5), arL);

    canvas.drawLine(Offset(x0 - 16, bot), Offset(x0 - 11, bot - 5), arL);

    _lbl(canvas, 'L', Offset(x0 - 26, midY - 5), color, 9);

    // Î´ oku (yatay, ortada)

    final dxRight = x0 + bow + colW;

    canvas.drawLine(Offset(x0 + colW / 2, midY), Offset(dxRight, midY), arL);

    canvas.drawLine(Offset(dxRight, midY), Offset(dxRight - 5, midY - 3), arL);

    canvas.drawLine(Offset(dxRight, midY), Offset(dxRight - 5, midY + 3), arL);

    _lbl(canvas, 'δ', Offset(dxRight + 3, midY - 5), color, 9);

    // Ankraj etiketleri

    _lbl(canvas, '●', Offset(x0 + colW + 8, top - 5), color, 8);

    _lbl(canvas, 'Ankraj', Offset(x0 + colW + 14, top - 5), color, 8);

    _lbl(canvas, '●', Offset(x0 + colW + 8, bot - 3), color, 8);

    _lbl(canvas, 'Ankraj', Offset(x0 + colW + 14, bot - 3), color, 8);
  }

  void _dashLine(Canvas canvas, Offset a, Offset b, Paint p) {
    const seg = 5.0;

    final dx = b.dx - a.dx;

    final dy = b.dy - a.dy;

    final len = math.sqrt(dx * dx + dy * dy);

    final steps = (len / (seg * 2)).floor();

    for (var i = 0; i < steps; i++) {
      final t0 = (i * 2 * seg) / len;

      final t1 = ((i * 2 + 1) * seg) / len;

      canvas.drawLine(
        Offset(a.dx + dx * t0, a.dy + dy * t0),

        Offset(a.dx + dx * t1, a.dy + dy * t1),

        p,
      );
    }
  }

  void _lbl(Canvas canvas, String t, Offset o, Color c, double sz) {
    final tp = TextPainter(
      text: TextSpan(
        text: t,

        style: TextStyle(
          fontSize: sz,

          color: c,

          fontWeight: FontWeight.w700,

          fontFamily: 'monospace',
        ),
      ),

      textDirection: TextDirection.ltr,
    )..layout();

    tp.paint(canvas, o);
  }

  @override
  bool shouldRepaint(_RafYerelEgrilikPainter o) => o.color != color;
}

// KiriÅŸ Kolu YÃ¼kseklik FarkÄ± ÅŸemasÄ±:

// Ä°ki raf Ã§erÃ§evesi yan yana, kiriÅŸ kollarÄ± farklÄ± yÃ¼ksekliklerde â€” Î”h oku

class _RafKirisFarkiPainter extends CustomPainter {
  final Color color;

  const _RafKirisFarkiPainter({required this.color});

  @override
  void paint(Canvas canvas, Size s) {
    final p = Paint()
      ..color = color
      ..strokeWidth = 1.8
      ..style = PaintingStyle.stroke;

    final pFill = Paint()
      ..color = color.withAlpha(30)
      ..style = PaintingStyle.fill;

    final pDash = Paint()
      ..color = color.withAlpha(100)
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    final top = 6.0;

    final bot = s.height - 8.0;

    final colW = 7.0;

    const beamL = 32.0;

    const beamH = 7.0;

    final spaceX = s.width * 0.42;

    // â”€â”€ Ã‡erÃ§eve 1 (sol) â”€â”€

    final c1x = s.width * 0.22;

    final colRect1 = Rect.fromLTWH(c1x - colW / 2, top, colW, bot - top);

    canvas.drawRect(colRect1, pFill);

    canvas.drawRect(colRect1, p);

    // zemin

    canvas.drawLine(Offset(c1x - 14, bot), Offset(c1x + 14, bot), p);

    // KiriÅŸ (nominal = mid)

    final beamY1 = (top + bot) * 0.45;

    final beam1 = Rect.fromLTWH(
      c1x + colW / 2,

      beamY1 - beamH / 2,

      beamL,

      beamH,
    );

    canvas.drawRect(beam1, pFill);

    canvas.drawRect(beam1, p);

    // â”€â”€ Ã‡erÃ§eve 2 (saÄŸ) â”€â”€

    final c2x = c1x + spaceX;

    final colRect2 = Rect.fromLTWH(c2x - colW / 2, top, colW, bot - top);

    canvas.drawRect(colRect2, pFill);

    canvas.drawRect(colRect2, p);

    canvas.drawLine(Offset(c2x - 14, bot), Offset(c2x + 14, bot), p);

    // KiriÅŸ (biraz yukarÄ±da = Î”h farkÄ±)

    final dh = 14.0;

    final beamY2 = beamY1 - dh;

    final beam2 = Rect.fromLTWH(
      c2x - beamL - colW / 2,

      beamY2 - beamH / 2,

      beamL,

      beamH,
    );

    canvas.drawRect(beam2, pFill);

    canvas.drawRect(beam2, p);

    // Referans kesikli Ã§izgi (kiriÅŸ 1 seviyesi)

    _dashLine(
      canvas,

      Offset(c1x + colW / 2, beamY1),

      Offset(c2x + 10, beamY1),

      pDash,
    );

    // Î”h oku (saÄŸ tarafta dikey)

    final arX = c2x + 14;

    final arPt = Paint()
      ..color = color
      ..strokeWidth = 1.3;

    canvas.drawLine(Offset(arX, beamY1), Offset(arX, beamY2), arPt);

    canvas.drawLine(Offset(arX, beamY1), Offset(arX - 4, beamY1 + 5), arPt);

    canvas.drawLine(Offset(arX, beamY2), Offset(arX - 4, beamY2 - 5), arPt);

    _lbl(canvas, 'Δh', Offset(arX + 3, (beamY1 + beamY2) / 2 - 5), color, 9);

    // Etiket

    _lbl(canvas, 'Cerceve 1', Offset(c1x - 14, top - 1), color, 7.5);

    _lbl(canvas, 'Cerceve 2', Offset(c2x - 14, top - 1), color, 7.5);
  }

  void _dashLine(Canvas canvas, Offset a, Offset b, Paint p) {
    const seg = 5.0;

    final dx = b.dx - a.dx;

    final dy = b.dy - a.dy;

    final len = math.sqrt(dx * dx + dy * dy);

    final steps = (len / (seg * 2)).floor();

    for (var i = 0; i < steps; i++) {
      final t0 = (i * 2 * seg) / len;

      final t1 = ((i * 2 + 1) * seg) / len;

      canvas.drawLine(
        Offset(a.dx + dx * t0, a.dy + dy * t0),

        Offset(a.dx + dx * t1, a.dy + dy * t1),

        p,
      );
    }
  }

  void _lbl(Canvas canvas, String t, Offset o, Color c, double sz) {
    final tp = TextPainter(
      text: TextSpan(
        text: t,

        style: TextStyle(
          fontSize: sz,

          color: c,

          fontWeight: FontWeight.w700,

          fontFamily: 'monospace',
        ),
      ),

      textDirection: TextDirection.ltr,
    )..layout();

    tp.paint(canvas, o);
  }

  @override
  bool shouldRepaint(_RafKirisFarkiPainter o) => o.color != color;
}

// â”€â”€â”€ Raf Tipi SeÃ§im ÅemalarÄ± â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

enum _RafTipiSekil { apr, driveIn, konsol, mobil }

/// Her raf tipinin yapÄ±sal gÃ¶rÃ¼nÃ¼mÃ¼nÃ¼ Ã§izen CustomPainter.

class _RafTipiResimPainter extends CustomPainter {
  final _RafTipiSekil tip;

  final Color color;

  const _RafTipiResimPainter({required this.tip, required this.color});

  @override
  void paint(Canvas canvas, Size s) {
    if (s.width < 10 || s.height < 10) return;

    switch (tip) {
      case _RafTipiSekil.apr:
        _drawAPR(canvas, s);

      case _RafTipiSekil.driveIn:
        _drawDriveIn(canvas, s);

      case _RafTipiSekil.konsol:
        _drawKonsol(canvas, s);

      case _RafTipiSekil.mobil:
        _drawMobil(canvas, s);
    }
  }

  // â”€â”€â”€ APR: iki dÄ±ÅŸ kolon + aralarÄ±nda kiriÅŸ kollarÄ± â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

  void _drawAPR(Canvas canvas, Size s) {
    final cw = s.width * 0.07;

    final top = s.height * 0.05;

    final bot = s.height * 0.92;

    final bl = s.width * 0.28; // kiriÅŸ kolu uzunluÄŸu

    _drawZemin(canvas, s, bot);

    final cx1 = s.width * 0.18;

    final cx2 = s.width * 0.82;

    _drawKolon(canvas, cx1, top, bot, cw);

    _drawKolon(canvas, cx2, top, bot, cw);

    for (var i = 0; i < 4; i++) {
      final y = top + (bot - top) * (0.12 + i * 0.24);

      _drawKiris(canvas, cx1 + cw / 2, y, bl);

      _drawKiris(canvas, cx2 - cw / 2 - bl, y, bl);
    }
  }

  // â”€â”€â”€ Drive-in: U ÅŸeklinde 3 kolon, iÃ§ raylar â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

  void _drawDriveIn(Canvas canvas, Size s) {
    final cw = s.width * 0.07;

    final top = s.height * 0.05;

    final bot = s.height * 0.88;

    final bl = s.width * 0.28;

    _drawZemin(canvas, s, bot);

    // Sol arka â€“ merkez arka â€“ saÄŸ arka  (U-ÅŸekli gÃ¶rÃ¼nÃ¼m: arka+iki yan)

    final cx1 = s.width * 0.18; // sol dÄ±ÅŸ

    final cx2 = s.width * 0.50; // arka orta

    final cx3 = s.width * 0.82; // saÄŸ dÄ±ÅŸ

    _drawKolon(canvas, cx1, top, bot, cw);

    _drawKolon(canvas, cx2, top, bot, cw);

    _drawKolon(canvas, cx3, top, bot, cw);

    // Sadece baÅŸ ve arka arasÄ±nda ray kiriÅŸi (araÃ§ giriyor, Ã¶n aÃ§Ä±k)

    for (var i = 0; i < 3; i++) {
      final y = top + (bot - top) * (0.15 + i * 0.28);

      // Ã–n kiriÅŸ yok â€” sadece arka (cx1-cx2 arasÄ± gÃ¶sterim)

      _drawKiris(canvas, cx1 + cw / 2, y, cx2 - cx1 - cw);

      _drawKiris(canvas, cx2 + cw / 2, y, cx3 - cx2 - cw);
    }

    // AraÃ§ giriÅŸ oku (alt)

    final arrowY = bot + (s.height - bot) * 0.5;

    final ap = Paint()
      ..color = color
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final ax0 = cx3;

    final ax1 = cx1;

    canvas.drawLine(Offset(ax0, arrowY), Offset(ax1 + 8, arrowY), ap);

    canvas.drawLine(Offset(ax1 + 8, arrowY), Offset(ax1 + 14, arrowY - 5), ap);

    canvas.drawLine(Offset(ax1 + 8, arrowY), Offset(ax1 + 14, arrowY + 5), ap);
  }

  // â”€â”€â”€ Konsol: tek merkez direk + iki yanda kÄ±sa kollar â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

  void _drawKonsol(Canvas canvas, Size s) {
    final cw = s.width * 0.09;

    final top = s.height * 0.05;

    final bot = s.height * 0.92;

    final cx = s.width * 0.50;

    final armL = s.width * 0.34;

    final armH = s.height * 0.04;

    _drawZemin(canvas, s, bot);

    _drawKolon(canvas, cx, top, bot, cw);

    for (var i = 0; i < 5; i++) {
      final y = top + (bot - top) * (0.10 + i * 0.19);

      // Sol kol

      final rL = Rect.fromLTWH(cx - cw / 2 - armL, y, armL, armH);

      canvas.drawRect(rL, _makeFill());

      canvas.drawRect(rL, _makeStroke());

      // SaÄŸ kol

      final rR = Rect.fromLTWH(cx + cw / 2, y, armL, armH);

      canvas.drawRect(rR, _makeFill());

      canvas.drawRect(rR, _makeStroke());
    }
  }

  // â”€â”€â”€ Mobil: APR + altta platform/teker â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

  void _drawMobil(Canvas canvas, Size s) {
    final cw = s.width * 0.07;

    final platH = s.height * 0.12;

    final top = s.height * 0.05;

    final bot = s.height * 0.82;

    final bl = s.width * 0.27;

    // Platform bandÄ±

    final platY = bot + s.height * 0.02;

    final platRect = Rect.fromLTWH(
      s.width * 0.04,

      platY,

      s.width * 0.92,

      platH,
    );

    canvas.drawRect(platRect, _makeFill());

    canvas.drawRect(platRect, _makeStroke());

    // Tekerlekler (daire)

    for (final tx in [s.width * 0.2, s.width * 0.5, s.width * 0.8]) {
      final wY = platY + platH;

      final r = platH * 0.55;

      canvas.drawCircle(Offset(tx, wY), r, _makeFill());

      canvas.drawCircle(Offset(tx, wY), r, _makeStroke());
    }

    _drawZemin(canvas, s, bot);

    final cx1 = s.width * 0.18;

    final cx2 = s.width * 0.82;

    _drawKolon(canvas, cx1, top, bot, cw);

    _drawKolon(canvas, cx2, top, bot, cw);

    for (var i = 0; i < 4; i++) {
      final y = top + (bot - top) * (0.12 + i * 0.24);

      _drawKiris(canvas, cx1 + cw / 2, y, bl);

      _drawKiris(canvas, cx2 - cw / 2 - bl, y, bl);
    }
  }

  // â”€â”€â”€ YardÄ±mcÄ±lar â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

  Paint _makeStroke() => Paint()
    ..color = color
    ..strokeWidth = 2.0
    ..style = PaintingStyle.stroke
    ..strokeCap = StrokeCap.round
    ..strokeJoin = StrokeJoin.round;

  Paint _makeFill() => Paint()
    ..color = color.withAlpha(55)
    ..style = PaintingStyle.fill;

  void _drawZemin(Canvas canvas, Size s, double y) {
    final p = Paint()
      ..color = color.withAlpha(130)
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    canvas.drawLine(Offset(0, y), Offset(s.width, y), p);
  }

  void _drawKolon(Canvas canvas, double cx, double top, double bot, double cw) {
    final r = Rect.fromLTWH(cx - cw / 2, top, cw, bot - top);

    canvas.drawRect(r, _makeFill());

    canvas.drawRect(r, _makeStroke());
  }

  void _drawKiris(Canvas canvas, double x, double y, double len) {
    final bh = math.max(4.0, (len * 0.13).clamp(4.0, 10.0));

    final r = Rect.fromLTWH(x, y - bh / 2, len, bh);

    canvas.drawRect(r, _makeFill());

    canvas.drawRect(r, _makeStroke());
  }

  @override
  bool shouldRepaint(_RafTipiResimPainter o) =>
      o.tip != tip || o.color != color;
}

// â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•

// Forklift Denge & YÃ¼k Merkezi KontrolÃ¼

// ISO 22915-2:2008 / ISO 3691-1:2011 / FEM 4.004

// â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•

class _ForkliftDengeKarti extends StatefulWidget {
  const _ForkliftDengeKarti();

  @override
  State<_ForkliftDengeKarti> createState() => _ForkliftDengeKartiState();
}

class _ForkliftDengeKartiState extends State<_ForkliftDengeKarti> {
  static const Color _kT = Color(0xFFEA580C);

  final _formKey = GlobalKey<FormState>();

  // Plaka bilgileri

  final _q0Ctrl = TextEditingController();

  final _d0Ctrl = TextEditingController(text: '500');

  // AraÃ§ geometrisi (opsiyonel)

  final _wCtrl = TextEditingController();

  final _cCtrl = TextEditingController();

  final _lCtrl = TextEditingController();

  final _loCtrl = TextEditingController(); // Mast serbest yÃ¼kseklik LO (mm)

  final _deltaCtrl =
      TextEditingController(); // Ã–lÃ§Ã¼len mast sehimi (mm, opsiyonel)

  // GerÃ§ek yÃ¼k bilgileri

  final _qCtrl = TextEditingController();

  final _dCtrl = TextEditingController();

  final _hCtrl = TextEditingController();

  // SonuÃ§lar

  double? _qIzin;

  double? _kullanimOrani;

  String? _durumYuk;

  double? _mDevrilme;

  double? _mDenge;

  double? _guvenlikKatsayi;

  double? _arkaAksReaksiyon;

  double? _dengeMarji; // % â€” R>=0 olduÄŸunda (gÃ¼venli)

  double? _dengeAcigi; // tonÂ·m â€” R<0 olduÄŸunda moment aÃ§Ä±ÄŸÄ±

  String? _durumDevrilme;

  String? _durumArka;

  double? _mastSehimIzin;

  double? _mastSehimGercek;

  String? _durumMast;

  bool _muayeneModu = false;

  @override
  void dispose() {
    _q0Ctrl.dispose();

    _d0Ctrl.dispose();

    _wCtrl.dispose();

    _cCtrl.dispose();

    _lCtrl.dispose();

    _loCtrl.dispose();

    _deltaCtrl.dispose();

    _qCtrl.dispose();

    _dCtrl.dispose();

    _hCtrl.dispose();

    super.dispose();
  }

  void _yenile(String _) => setState(() {});

  void _q0Degisti(String val) {
    setState(() {});

    final q = double.tryParse(val.replaceAll(',', '.'));

    if (q == null) return;

    final d0 = q <= 1.0
        ? '400'
        : q <= 5.0
        ? '500'
        : q <= 10.0
        ? '600'
        : '900';

    if (_d0Ctrl.text != d0) _d0Ctrl.text = d0;
  }

  String? _zorunlu(String? v) {
    if (v == null || v.trim().isEmpty) return 'Zorunlu alan';

    if (double.tryParse(v.replaceAll(',', '.')) == null) return 'Geçerli sayı';

    return null;
  }

  String? _opsiyonel(String? v) {
    if (v == null || v.trim().isEmpty) return null;

    if (double.tryParse(v.replaceAll(',', '.')) == null) return 'Geçerli sayı';

    return null;
  }

  void _hesapla() {
    if (!_formKey.currentState!.validate()) return;

    final q0 = double.parse(_q0Ctrl.text.replaceAll(',', '.'));

    final d0 = double.parse(_d0Ctrl.text.replaceAll(',', '.'));

    final q = double.parse(_qCtrl.text.replaceAll(',', '.'));

    // D girilmemiÅŸse standart Dâ‚€ kullanÄ±lÄ±r â†’ kapasite dÃ¼ÅŸÃ¼mÃ¼ uygulanmaz

    final dTxt = _dCtrl.text.trim();

    final d = dTxt.isNotEmpty ? double.parse(dTxt.replaceAll(',', '.')) : d0;

    // 1. YÃ¼k merkezi sapma kontrolÃ¼ â€” ISO 22915-2 Md.4

    // Muayene modunda efektif kapasite sÄ±nÄ±rÄ± 1.25Ã—Q_izin olur

    final qIzin = (d > 0) ? q0 * d0 / d : q0;

    final qSinir = _muayeneModu ? qIzin * 1.25 : qIzin;

    final kullanimOrani = (q / qSinir) * 100.0;

    final String durumYuk;

    if (_muayeneModu) {
      durumYuk = q <= qSinir ? 'MUAYENE YÜKÜ' : 'SINIR AŞILDI';
    } else {
      durumYuk = q <= qIzin ? 'UYGUN' : 'SINIR AŞILDI';
    }

    // 2. Devrilme momenti (araÃ§ geometrisi varsa)

    double? mDevrilme, mDenge, guvenlikKatsayi, arkaAksReaksiyon;

    String? durumDevrilme, durumArka;

    final wTxt = _wCtrl.text.trim();

    final cTxt = _cCtrl.text.trim();

    final lTxt = _lCtrl.text.trim();

    if (wTxt.isNotEmpty && cTxt.isNotEmpty && lTxt.isNotEmpty) {
      final w = double.parse(wTxt.replaceAll(',', '.'));

      final cM = double.parse(cTxt.replaceAll(',', '.')) / 1000.0;

      final lM = double.parse(lTxt.replaceAll(',', '.')) / 1000.0;

      final dM = d / 1000.0;

      // M_tip = Q Ã— (D + c)  [tonÂ·m] â€” devrilme momenti (g her iki taraf da iptal)

      mDevrilme = q * (dM + cM);

      // AraÃ§ CG â‰ˆ Ã¶n akstan 0.45 Ã— L geride (standart karÅŸÄ± aÄŸÄ±rlÄ±klÄ± FK)

      final eM = lM * 0.45;

      // M_stab = W Ã— e  [tonÂ·m]

      mDenge = w * eM;

      guvenlikKatsayi = mDenge / mDevrilme;

      // Arka aks reaksiyon: R Ã— L = M_stab âˆ’ M_tip  â†’ R [ton]

      arkaAksReaksiyon = (mDenge - mDevrilme) / lM;

      durumDevrilme = guvenlikKatsayi >= 1.0 ? 'UYGUN' : 'SINIR AŞILDI';

      durumArka = arkaAksReaksiyon >= 0 ? 'UYGUN' : 'ARKA AKS KALKAR';
    }

    final dengeMarji =
        (arkaAksReaksiyon != null &&
            arkaAksReaksiyon >= 0 &&
            mDevrilme != null &&
            mDenge != null)
        ? ((mDenge - mDevrilme) / mDenge * 100.0)
        : null;

    final dengeAcigi =
        (arkaAksReaksiyon != null &&
            arkaAksReaksiyon < 0 &&
            mDevrilme != null &&
            mDenge != null)
        ? (mDevrilme - mDenge)
        : null;

    setState(() {
      _qIzin = qIzin;

      _kullanimOrani = kullanimOrani;

      _durumYuk = durumYuk;

      _mDevrilme = mDevrilme;

      _mDenge = mDenge;

      _guvenlikKatsayi = guvenlikKatsayi;

      _arkaAksReaksiyon = arkaAksReaksiyon;

      _dengeMarji = dengeMarji;

      _dengeAcigi = dengeAcigi;

      _durumDevrilme = durumDevrilme;

      _durumArka = durumArka;

      // Mast sehim â€” ISO 6292:1994

      final loTxt = _loCtrl.text.trim();

      if (loTxt.isNotEmpty) {
        final lo = double.parse(loTxt.replaceAll(',', '.'));

        _mastSehimIzin = lo / 100.0;

        final deltaTxt = _deltaCtrl.text.trim();

        if (deltaTxt.isNotEmpty) {
          _mastSehimGercek = double.parse(deltaTxt.replaceAll(',', '.'));

          _durumMast = _mastSehimGercek! <= _mastSehimIzin!
              ? 'UYGUN'
              : 'SINIR AŞILDI';
        } else {
          _mastSehimGercek = null;

          _durumMast = null;
        }
      } else {
        _mastSehimIzin = null;

        _mastSehimGercek = null;

        _durumMast = null;
      }
    });
  }

  Widget _badge(String durum) {
    final uygun = durum == 'UYGUN';

    final muayene = durum == 'MUAYENE YÜKÜ';

    final Color bg = muayene
        ? const Color(0xFF0369A1)
        : uygun
        ? const Color(0xFF16A34A)
        : const Color(0xFFDC2626);

    final IconData icon = muayene
        ? Icons.science_rounded
        : uygun
        ? Icons.check_circle_rounded
        : Icons.cancel_rounded;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),

      decoration: BoxDecoration(
        color: bg,

        borderRadius: BorderRadius.circular(6),
      ),

      child: Row(
        mainAxisSize: MainAxisSize.min,

        children: [
          Icon(icon, size: 13, color: Colors.white),

          const SizedBox(width: 4),

          Text(
            durum,

            style: const TextStyle(
              color: Colors.white,

              fontSize: 11,

              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }

  Widget _satir(String etiket, String deger, String? durum, {String? alt}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Text(
            etiket,

            style: const TextStyle(
              fontSize: 10.5,

              fontWeight: FontWeight.w700,

              color: Colors.white70,
            ),
          ),

          Text(
            deger,

            style: const TextStyle(
              fontSize: 12.5,

              color: Colors.white,

              fontFamily: 'monospace',
            ),
          ),

          if (alt != null)
            Text(
              alt,

              style: const TextStyle(
                fontSize: 9,

                color: Colors.white54,

                fontStyle: FontStyle.italic,
              ),
            ),

          if (durum != null) ...[const SizedBox(height: 5), _badge(durum)],
        ],
      ),
    );
  }

  Widget _baslik(String txt, IconData icon, Color renk, String badge) {
    return Row(
      children: [
        Icon(icon, size: 15, color: renk),

        const SizedBox(width: 6),

        Expanded(
          child: Text(
            txt,

            style: TextStyle(
              fontSize: 12.5,

              fontWeight: FontWeight.w800,

              color: renk,
            ),
          ),
        ),

        Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),

          decoration: BoxDecoration(
            color: renk.withAlpha(22),

            borderRadius: BorderRadius.circular(4),
          ),

          child: Text(
            badge,

            style: TextStyle(
              fontSize: 8.5,

              color: renk,

              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  Widget _lejant(Color c, String label) => Row(
    mainAxisSize: MainAxisSize.min,

    children: [
      Container(
        width: 10,

        height: 10,

        decoration: BoxDecoration(color: c, shape: BoxShape.circle),
      ),

      const SizedBox(width: 4),

      Text(
        label,

        style: TextStyle(fontSize: 8.5, color: c, fontWeight: FontWeight.w600),
      ),
    ],
  );

  InputDecoration _input(String label, String suffix, String hint) =>
      InputDecoration(
        labelText: label,

        suffixText: suffix,

        hintText: hint,

        isDense: true,

        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),

        contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      );

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Container(
            height: 165,

            width: double.infinity,

            decoration: BoxDecoration(
              color: _kT.withAlpha(8),

              borderRadius: BorderRadius.circular(10),

              border: Border.all(color: _kT.withAlpha(35)),
            ),

            padding: const EdgeInsets.fromLTRB(6, 6, 6, 2),

            child: CustomPaint(
              size: Size.infinite,

              painter: _ForkliftDiyagramPainter(
                kullanimOrani: _kullanimOrani,

                color: _kT,

                q0: double.tryParse(_q0Ctrl.text.replaceAll(',', '.')),

                q: double.tryParse(_qCtrl.text.replaceAll(',', '.')),

                d: double.tryParse(_dCtrl.text.replaceAll(',', '.')),

                d0: double.tryParse(_d0Ctrl.text.replaceAll(',', '.')),

                l: double.tryParse(_lCtrl.text.replaceAll(',', '.')),

                w: double.tryParse(_wCtrl.text.replaceAll(',', '.')),

                c: double.tryParse(_cCtrl.text.replaceAll(',', '.')),

                lo: double.tryParse(_loCtrl.text.replaceAll(',', '.')),
              ),
            ),
          ),

          const SizedBox(height: 6),

          // Lejant
          Row(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              _lejant(const Color(0xFFF59E0B), 'Q·AG — Yük ağırlık merkezi'),

              const SizedBox(width: 14),

              _lejant(const Color(0xFF7C3AED), 'W·AG — Araç ağırlık merkezi'),

              const SizedBox(width: 14),

              _lejant(const Color(0xFFDC2626), 'Devrilme ekseni (ön aks)'),
            ],
          ),

          const SizedBox(height: 10),

          // â”€â”€ AraÃ§ Bilgileri â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
          _baslik(
            'Araç Bilgileri',

            Icons.credit_card_rounded,

            _kT,

            'ISO 22915-2',
          ),

          const SizedBox(height: 8),

          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: _q0Ctrl,

                  onChanged: _q0Degisti,

                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),

                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                  ],

                  validator: _zorunlu,

                  decoration: _input('Araç Kapasitesi Q₀', 'ton', '1 – 100'),
                ),
              ),

              const SizedBox(width: 8),

              Expanded(
                child: TextFormField(
                  controller: _d0Ctrl,

                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),

                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                  ],

                  validator: _zorunlu,

                  decoration: InputDecoration(
                    labelText: 'Standart Yük Merkezi D₀',

                    suffixText: 'mm',

                    hintText: '500',

                    isDense: true,

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),

                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 10,

                      vertical: 8,
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 6),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),

            decoration: BoxDecoration(
              color: _kT.withAlpha(14),

              borderRadius: BorderRadius.circular(6),
            ),

            child: const Text(
              'Kapasite → Standart D₀ (ISO 22915-2 Ek A):  ≤1 t → 400 mm  |  ≤5 t → 500 mm  |  ≤10 t → 600 mm  |  >10 t → 900 mm  — Otomatik seçilir.',

              style: TextStyle(
                fontSize: 9.5,

                color: Color(0xFF92400E),

                fontStyle: FontStyle.italic,
              ),
            ),
          ),

          const SizedBox(height: 14),

          // â”€â”€ GerÃ§ek YÃ¼k Bilgileri â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
          _baslik(
            'Kaldırılan Yük Bilgileri',

            Icons.inventory_2_rounded,

            _kT,

            'ISO 22915-2 Md.4',
          ),

          const SizedBox(height: 8),

          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: _qCtrl,

                  onChanged: _yenile,

                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),

                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                  ],

                  validator: _zorunlu,

                  decoration: _input('Kaldırılan Yük Q', 'ton', 'örn: 2.5'),
                ),
              ),

              const SizedBox(width: 8),

              Expanded(
                child: TextFormField(
                  controller: _dCtrl,

                  onChanged: _yenile,

                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),

                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                  ],

                  validator: _opsiyonel,

                  decoration: InputDecoration(
                    labelText: 'Yük Merkezi D (opsiyonel)',

                    suffixText: 'mm',

                    hintText: 'örn: 600',

                    isDense: true,

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),

                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 10,

                      vertical: 8,
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          TextFormField(
            controller: _hCtrl,

            keyboardType: const TextInputType.numberWithOptions(decimal: true),

            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
            ],

            validator: _opsiyonel,

            decoration: _input(
              'Kaldırma yüksekliği h  (opsiyonel)',

              'mm',

              'örn: 3000',
            ),
          ),

          const SizedBox(height: 14),

          // â”€â”€ AraÃ§ Geometrisi (Opsiyonel) â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
          _baslik(
            'Araç Geometrisi  (opsiyonel)',

            Icons.settings_outlined,

            const Color(0xFF7C3AED),

            'Arka Aks Kalkma Kontrolü',
          ),

          const SizedBox(height: 4),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),

            decoration: BoxDecoration(
              color: const Color(0xFF7C3AED).withAlpha(10),

              borderRadius: BorderRadius.circular(6),
            ),

            child: const Text(
              'Aracın boş ağırlığı (W), dingil mesafesi (L) ve çatal→aks mesafesi (c) girilirse devrilme güvenlik katsayısı ve arka aks kalkma kuvveti hesaplanır (FEM 4.004). Bu değerler genellikle araç plakasında yazar.',

              style: TextStyle(
                fontSize: 9.5,

                color: Color(0xFF5B21B6),

                fontStyle: FontStyle.italic,
              ),
            ),
          ),

          const SizedBox(height: 8),

          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: _wCtrl,

                  onChanged: _yenile,

                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),

                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                  ],

                  validator: _opsiyonel,

                  decoration: _input(
                    'Araç Ağırlığı W (plakadan)',

                    'ton',

                    'örn: 4.2',
                  ),
                ),
              ),

              const SizedBox(width: 8),

              Expanded(
                child: TextFormField(
                  controller: _lCtrl,

                  onChanged: _yenile,

                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),

                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                  ],

                  validator: _opsiyonel,

                  decoration: _input('Dingil mesafesi L', 'mm', 'örn: 1500'),
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          TextFormField(
            controller: _cCtrl,

            onChanged: _yenile,

            keyboardType: const TextInputType.numberWithOptions(decimal: true),

            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
            ],

            validator: _opsiyonel,

            decoration: _input(
              'Çatal yüzeyi → Ön aks mesafesi c',

              'mm',

              'örn: 400',
            ),
          ),

          const SizedBox(height: 8),

          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: _loCtrl,

                  onChanged: _yenile,

                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),

                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                  ],

                  validator: _opsiyonel,

                  decoration: _input(
                    'Mast serbest yüksekliği LO',

                    'mm',

                    'örn: 3000',
                  ),
                ),
              ),

              const SizedBox(width: 8),

              Expanded(
                child: TextFormField(
                  controller: _deltaCtrl,

                  onChanged: _yenile,

                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),

                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                  ],

                  validator: _opsiyonel,

                  decoration: _input(
                    'Ölçülen fark düşmesi δ (salma)',

                    'mm',

                    'örn: 28',
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          // â”€â”€ Muayene Modu Toggle â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),

            decoration: BoxDecoration(
              color: _muayeneModu
                  ? const Color(0xFF0C4A6E).withAlpha(80)
                  : const Color(0xFF1E293B).withAlpha(40),

              borderRadius: BorderRadius.circular(8),

              border: Border.all(
                color: _muayeneModu
                    ? const Color(0xFF0EA5E9)
                    : Colors.grey.withAlpha(60),
              ),
            ),

            child: Row(
              children: [
                const Icon(
                  Icons.science_outlined,

                  size: 16,

                  color: Color(0xFF0EA5E9),
                ),

                const SizedBox(width: 8),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      const Text(
                        'Muayene Yükü Testi (1.25×Q₀)',

                        style: TextStyle(
                          fontSize: 11.5,

                          fontWeight: FontWeight.w700,
                        ),
                      ),

                      const Text(
                        'ISO 3691-1:2011 Md. 5.6.2 — yapısal doğrulama testi',

                        style: TextStyle(fontSize: 9, color: Color(0xFF64748B)),
                      ),
                    ],
                  ),
                ),

                Switch(
                  value: _muayeneModu,

                  activeColor: const Color(0xFF0EA5E9),

                  onChanged: (v) => setState(() => _muayeneModu = v),
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),

          // â”€â”€ Hesapla â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
          SizedBox(
            width: double.infinity,

            child: FilledButton.icon(
              icon: const Icon(Icons.calculate_rounded),

              label: const Text('Denge Kontrolü Yap'),

              style: FilledButton.styleFrom(
                backgroundColor: _kT,

                padding: const EdgeInsets.symmetric(vertical: 11),

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),

              onPressed: _hesapla,
            ),
          ),

          // â”€â”€ SonuÃ§lar â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
          if (_qIzin != null) ...[
            const SizedBox(height: 14),

            Container(
              width: double.infinity,

              padding: const EdgeInsets.all(14),

              decoration: BoxDecoration(
                color: (_durumYuk == 'MUAYENE YÜKÜ')
                    ? const Color(0xFF0C4A6E)
                    : _kullanimOrani! > 100
                    ? const Color(0xFF7F1D1D)
                    : _kullanimOrani! > 85
                    ? const Color(0xFF1C1917)
                    : const Color(0xFF052E16),

                borderRadius: BorderRadius.circular(12),

                border: Border.all(
                  color: (_durumYuk == 'MUAYENE YÜKÜ')
                      ? const Color(0xFF0EA5E9)
                      : _kullanimOrani! > 100
                      ? const Color(0xFFDC2626)
                      : _kullanimOrani! > 85
                      ? const Color(0xFFF59E0B)
                      : const Color(0xFF16A34A),

                  width: 1.2,
                ),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  const Text(
                    'DENGE KONTROL SONUÇLARI',

                    style: TextStyle(
                      color: Colors.white70,

                      fontSize: 10,

                      fontWeight: FontWeight.w600,

                      letterSpacing: 1.2,
                    ),
                  ),

                  if (_durumYuk == 'MUAYENE YÜKÜ') ...[
                    const SizedBox(height: 6),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,

                        vertical: 5,
                      ),

                      decoration: BoxDecoration(
                        color: const Color(0xFF0EA5E9).withAlpha(30),

                        borderRadius: BorderRadius.circular(6),

                        border: Border.all(
                          color: const Color(0xFF0EA5E9).withAlpha(80),
                        ),
                      ),

                      child: const Text(
                        'ğŸ”¬  Muayene yükü testi modu — ISO 3691-1:2011 Md. 5.6.2 kapsamında yapısal doğrulama testi. Anma kapasitesinin 1.25×\'i ile uygulanan bu test, normal operasyon dışıdır; "MUAYENE YÜKÜ" sonucu beklenen durumdur.',

                        style: TextStyle(
                          fontSize: 9.5,

                          color: Color(0xFF7DD3FC),

                          fontStyle: FontStyle.italic,

                          height: 1.4,
                        ),
                      ),
                    ),
                  ],

                  const SizedBox(height: 10),

                  // KullanÄ±m oranÄ± bant gÃ¶stergesi
                  Container(
                    padding: const EdgeInsets.all(10),

                    decoration: BoxDecoration(
                      color: Colors.white.withAlpha(20),

                      borderRadius: BorderRadius.circular(8),
                    ),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,

                          children: [
                            const Text(
                              'Kapasite Kullanım Oranı',

                              style: TextStyle(
                                fontSize: 11,

                                color: Colors.white70,

                                fontWeight: FontWeight.w600,
                              ),
                            ),

                            Text(
                              '%${_kullanimOrani!.toStringAsFixed(1)}',

                              style: TextStyle(
                                fontSize: 20,

                                fontWeight: FontWeight.w900,

                                color: _kullanimOrani! > 100
                                    ? const Color(0xFFFF6B6B)
                                    : Colors.white,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 6),

                        ClipRRect(
                          borderRadius: BorderRadius.circular(4),

                          child: LinearProgressIndicator(
                            value: (_kullanimOrani! / 100).clamp(0.0, 1.5),

                            minHeight: 8,

                            backgroundColor: Colors.white24,

                            valueColor: AlwaysStoppedAnimation<Color>(
                              _kullanimOrani! > 100
                                  ? const Color(0xFFFF6B6B)
                                  : _kullanimOrani! > 85
                                  ? const Color(0xFFFBBF24)
                                  : const Color(0xFF4ADE80),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 8),

                  _satir(
                    _muayeneModu
                        ? 'Muayene Yük Sınırı  (1.25 × Q_izin = 1.25 × Q₀ × D₀ / D)'
                        : 'İzin Verilen Kapasite  (Q_izin = Q₀ × D₀ / D)',

                    _muayeneModu
                        ? 'Q_muayene = ${(_qIzin! * 1.25).toStringAsFixed(3)} ton   |   Gerçek: ${double.parse(_qCtrl.text.replaceAll(',', '.')).toStringAsFixed(2)} ton'
                        : 'Q_izin = ${_qIzin!.toStringAsFixed(3)} ton   |   Gerçek: ${double.parse(_qCtrl.text.replaceAll(',', '.')).toStringAsFixed(2)} ton',

                    _durumYuk,

                    alt: _muayeneModu
                        ? 'ISO 3691-1:2011 Md. 5.6.2 — yapısal doğrulama testi, anma kapasitesinin 1.25 katı'
                        : 'ISO 22915-2 — yük merkezi sapmasına göre kapasite düşümü',
                  ),

                  if (_hCtrl.text.trim().isNotEmpty) ...[
                    const SizedBox(height: 4),

                    Builder(
                      builder: (_) {
                        final h =
                            double.tryParse(_hCtrl.text.replaceAll(',', '.')) ??
                            0;

                        final uyari = h > 3000;

                        return Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,

                            vertical: 5,
                          ),

                          decoration: BoxDecoration(
                            color: uyari
                                ? Colors.red.withAlpha(55)
                                : Colors.white.withAlpha(18),

                            borderRadius: BorderRadius.circular(6),
                          ),

                          child: Text(
                            uyari
                                ? '⚠  h = ${h.toStringAsFixed(0)} mm — ek dinamik stabilite ve yük azaltımı kontrolü gerekir (ISO 22915-2 Md.6)'
                                : 'Kaldırma yüksekliği: ${h.toStringAsFixed(0)} mm — standart aralıkta',

                            style: const TextStyle(
                              fontSize: 10,

                              color: Colors.white,

                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        );
                      },
                    ),
                  ],

                  if (_mDevrilme != null) ...[
                    Divider(color: Colors.white.withAlpha(50), height: 18),

                    _satir(
                      'Devrilme Momenti  M_tip = Q × (D + c)',

                      '${_mDevrilme!.toStringAsFixed(2)} ton·m',

                      null,

                      alt:
                          'FEM 4.004 / ISO 22915-2 Md.4 — ön aks etrafında yük kaynaklı devrilme momenti',
                    ),

                    const SizedBox(height: 2),

                    _satir(
                      'Denge Momenti  M_stab = W × (0.45 × L)',

                      '${_mDenge!.toStringAsFixed(2)} ton·m',

                      null,

                      alt:
                          'FEM 4.004 / ISO 22915-2 Md.4 — araç CG ≈ dingil mesafesinin %45\u2019i varsayılmıştır',
                    ),

                    const SizedBox(height: 2),

                    _satir(
                      'Güvenlik Katsayısı  k = M_stab / M_tip   (≥ 1.00)  [ton·m]',

                      'k = ${_guvenlikKatsayi!.toStringAsFixed(3)}',

                      _durumDevrilme,

                      alt:
                          'ISO 22915-2 Md.4.2 — k < 1.00 devrilme riski anlamına gelir',
                    ),

                    Divider(color: Colors.white.withAlpha(50), height: 18),

                    _satir(
                      'Arka Aks Reaksiyon  R = (M_stab − M_tip) / L',

                      _arkaAksReaksiyon! >= 0
                          ? '${_arkaAksReaksiyon!.toStringAsFixed(3)} ton  (zemine basıyor ✓)'
                          : '${_arkaAksReaksiyon!.abs().toStringAsFixed(3)} ton  — AKS KALKMAKTA',

                      _durumArka,

                      alt: _arkaAksReaksiyon! >= 0
                          ? 'Denge marjı: %${_dengeMarji!.toStringAsFixed(1)}  |  ISO 22915-2: R_arka ≥ 0 ✓'
                          : 'Moment açığı: ΔM = ${_dengeAcigi!.toStringAsFixed(3)} ton·m  (M_tip − M_stab)'
                                '\nISO 22915-2: izin verilen kalkma = 0 mm — kalkma = devrilme riski',
                    ),
                  ],

                  if (_mastSehimIzin != null) ...[
                    Divider(color: Colors.white.withAlpha(50), height: 18),

                    _satir(
                      'Hidrolik Salma (Kaçırma) Limiti  δ_izin = LO / 100   (ISO 6292:1994)',

                      'δ_izin = ${_mastSehimIzin!.toStringAsFixed(1)} mm  (LO = ${_loCtrl.text} mm)',

                      _mastSehimGercek == null ? null : _durumMast,

                      alt: _mastSehimGercek != null
                          ? 'Ölçülen düşme: ${_mastSehimGercek!.toStringAsFixed(1)} mm  |  Limit: ${_mastSehimIzin!.toStringAsFixed(1)} mm'
                          : 'Ölçülen fork düşmesi (salma) girilmediğinde yalnızca limit gösterilir',
                    ),
                  ],
                ],
              ),
            ),

            const SizedBox(height: 8),

            Container(
              padding: const EdgeInsets.all(10),

              decoration: BoxDecoration(
                color: const Color(0xFFFFF7ED),

                borderRadius: BorderRadius.circular(8),

                border: Border.all(color: _kT.withAlpha(55)),
              ),

              child: RichText(
                text: TextSpan(
                  style: const TextStyle(
                    fontSize: 11,

                    color: Color(0xFF7C2D12),

                    height: 1.5,
                  ),

                  children: [
                    const TextSpan(
                      text: 'Kullanılan Değerler\n',

                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),

                    TextSpan(
                      text:
                          '· Araç Kapasitesi Q₀ = ${_q0Ctrl.text} ton  |  D₀ = ${_d0Ctrl.text} mm\n'
                          '· Kaldırılan Yük Q = ${_qCtrl.text} ton  |  D = ${_dCtrl.text.trim().isEmpty ? '${_d0Ctrl.text} mm (D₀ kullanıldı)' : '${_dCtrl.text} mm'}\n'
                          '· Q_izin = Q₀ × D₀/D = ${_qIzin!.toStringAsFixed(3)} ton\n'
                          '· Kullanım = %${_kullanimOrani!.toStringAsFixed(1)}\n',
                    ),

                    if (_mDevrilme != null)
                      TextSpan(
                        text:
                            '· W = ${_wCtrl.text} ton  |  c = ${_cCtrl.text} mm  |  L = ${_lCtrl.text} mm\n'
                            '· M_tip = ${_mDevrilme!.toStringAsFixed(3)} ton·m  |  M_stab = ${_mDenge!.toStringAsFixed(3)} ton·m\n'
                            '· k = ${_guvenlikKatsayi!.toStringAsFixed(3)}  |  R_arka = ${_arkaAksReaksiyon!.toStringAsFixed(3)} ton\n',
                      ),

                    const TextSpan(
                      text:
                          'Kaynak: ISO 22915-2:2008 / ISO 3691-1:2011 / FEM 4.004',

                      style: TextStyle(fontStyle: FontStyle.italic),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 8),

            // â”€â”€ Standart: Sehim ve SalÄ±nÄ±m Limitleri â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
            Container(
              padding: const EdgeInsets.all(10),

              decoration: BoxDecoration(
                color: const Color(0xFFEFF6FF),

                borderRadius: BorderRadius.circular(8),

                border: Border.all(
                  color: const Color(0xFF3B82F6).withAlpha(80),
                ),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  const Row(
                    children: [
                      Icon(
                        Icons.info_outline_rounded,

                        size: 14,

                        color: Color(0xFF1D4ED8),
                      ),

                      SizedBox(width: 6),

                      Text(
                        'Standartta Sehim ve Salınım Limitleri',

                        style: TextStyle(
                          fontSize: 11.5,

                          fontWeight: FontWeight.w700,

                          color: Color(0xFF1D4ED8),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 6),

                  const Text(
                    '• Arka aks kalkması — ISO 22915-2 Md.4.2: Arka aks reaksiyonu ≥ 0 olmalıdır. R < 0 → araç devrilme sınırındadır.\n'
                    '• Hidrolik salma (kaçırma) — ISO 6292:1994: Anma kapasitesinde yüklü çatal LO yüksekliğinde tutulur; izin verilen düşme miktarı LO/100 mm\'dir (LO = mast serbest yüksekliği). Bu ölçüm yapısal sehim değil, hidrolik sistem sızdırmazlığını test eder.\n'
                    '• Yük salınımı — ISO 22915-2 Ek B: Dinamik testlerde yükün serbest salınımı ölçülür; standartta mm sınırı belirtilmez, stabiliteyi bozmaması esastır.\n'
                    '• Karşı ağırlık sehimi — FEM 4.004 Md.3.8: Yapısal test yükü (1.25×Q₀) altında kalıcı deformasyon sıfır olmalıdır; elastik sehim için limit imalatçı spesifikasyonuna bırakılmıştır.',

                    style: TextStyle(
                      fontSize: 9.5,

                      color: Color(0xFF1E3A5F),

                      height: 1.55,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// â”€â”€â”€ Ã‡atal Kol HesabÄ± â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

class _CatalKolHesapKarti extends StatefulWidget {
  const _CatalKolHesapKarti();

  @override
  State<_CatalKolHesapKarti> createState() => _CatalKolHesapKartiState();
}

class _CatalKolHesapKartiState extends State<_CatalKolHesapKarti> {
  static const Color _kC = Color(0xFF0891B2);

  final _formKey = GlobalKey<FormState>();

  // Ã‡atal plaka bilgileri

  final _q0Ctrl = TextEditingController();

  final _d0Ctrl = TextEditingController(text: '500');

  // KaldÄ±rma yÃ¼kÃ¼

  final _qCtrl = TextEditingController();

  final _dCtrl = TextEditingController();

  // Kesit bilgileri (opsiyonel)

  final _bCtrl = TextEditingController();

  final _h0Ctrl = TextEditingController();

  final _hCtrl = TextEditingController();

  final _tCtrl =
      TextEditingController(); // Et kalÄ±nlÄ±ÄŸÄ± t (mm) â€” iÃ§i boÅŸ profil

  final _sigmaCtrl = TextEditingController(text: '380');

  // Yatay kol sehimi â€” ISO 2330 Â§9.3

  final _lBicakCtrl = TextEditingController();

  final _deltaBicakCtrl = TextEditingController();

  // Ã‡atal aÃ§Ä±sÄ± â€” ISO 2330 Â§9.3

  final _aciCtrl = TextEditingController();

  // Kanca aÄŸzÄ± geniÅŸlemesi â€” ISO 2330 Â§9.3

  final _a0Ctrl = TextEditingController();

  final _aCtrl = TextEditingController();

  // SonuÃ§lar

  double? _qIzin, _kullanimOrani;

  String? _durumKapasite;

  double? _moment, _wx, _sigma, _kGerilme;

  String? _durumGerilme;

  double? _asiMiktar, _asiYuzde, _hMin;

  String? _durumAsi;

  // Â§9.3 ek kontroller

  double? _sehimIzin, _sehimGercek, _aciSapma, _kancaGenisYuzde;

  double? _aciSehim; // geometrik sehim â€” aÃ§Ä± sapmasÄ±ndan

  String? _durumSehim, _durumAci, _durumKanca, _durumAciSehim;

  @override
  void dispose() {
    _q0Ctrl.dispose();

    _d0Ctrl.dispose();

    _qCtrl.dispose();

    _dCtrl.dispose();

    _bCtrl.dispose();

    _h0Ctrl.dispose();

    _hCtrl.dispose();

    _tCtrl.dispose();

    _sigmaCtrl.dispose();

    _lBicakCtrl.dispose();

    _deltaBicakCtrl.dispose();

    _aciCtrl.dispose();

    _a0Ctrl.dispose();

    _aCtrl.dispose();

    super.dispose();
  }

  void _hesapla() {
    if (!_formKey.currentState!.validate()) return;

    final q0 = double.parse(_q0Ctrl.text.replaceAll(',', '.'));

    final d0 = double.parse(_d0Ctrl.text.replaceAll(',', '.'));

    final q = double.parse(_qCtrl.text.replaceAll(',', '.'));

    final dTxt = _dCtrl.text.trim();

    final d = dTxt.isNotEmpty ? double.parse(dTxt.replaceAll(',', '.')) : d0;

    // 1. Kapasite kontrolÃ¼ â€” ISO 2330 Â§5.1

    final qIzin = q0 * d0 / d;

    final kullanimOrani = (q / qIzin) * 100.0;

    final durumKapasite = q <= qIzin ? 'UYGUN' : 'SINIR AŞILDI';

    // 2. Topuk eÄŸilme gerilmesi (kesit girilmiÅŸse)

    double? moment, wx, sigma, kGerilme;

    String? durumGerilme;

    final bTxt = _bCtrl.text.trim();

    final hTxt = _hCtrl.text.trim();

    final sigTxt = _sigmaCtrl.text.trim();

    if (bTxt.isNotEmpty && hTxt.isNotEmpty && sigTxt.isNotEmpty) {
      final b = double.parse(bTxt.replaceAll(',', '.'));

      final h = double.parse(hTxt.replaceAll(',', '.'));

      final sigmaIzin = double.parse(sigTxt.replaceAll(',', '.'));

      moment = q * 9810.0 * d; // NÂ·mm

      // Ä°Ã§i boÅŸ kutu profil: Wx = (BÂ·HÂ³ âˆ’ báµ¢Â·háµ¢Â³) / (6Â·H)

      final tTxt = _tCtrl.text.trim();

      final t = tTxt.isNotEmpty
          ? double.tryParse(tTxt.replaceAll(',', '.'))
          : null;

      if (t != null && t > 0 && (h - 2 * t) > 0 && (b - 2 * t) > 0) {
        final bi = b - 2 * t;

        final hi = h - 2 * t;

        final ix = (b * h * h * h - bi * hi * hi * hi) / 12.0; // mmâ´

        wx = ix / (h / 2.0); // mmÂ³
      } else {
        wx = b * h * h / 6.0; // mmÂ³ â€” dolu profil (t girilmemiÅŸse)
      }

      sigma = moment / wx;

      kGerilme = sigmaIzin / sigma;

      durumGerilme = sigma <= sigmaIzin ? 'UYGUN' : 'SINIR AŞILDI';
    }

    // 3. AÅŸÄ±nma kontrolÃ¼ â€” ISO 2330 Â§9.3

    double? asiMiktar, asiYuzde, hMin;

    String? durumAsi;

    final h0Txt = _h0Ctrl.text.trim();

    final hTxt2 = _hCtrl.text.trim();

    if (h0Txt.isNotEmpty && hTxt2.isNotEmpty) {
      final h0 = double.parse(h0Txt.replaceAll(',', '.'));

      final h = double.parse(hTxt2.replaceAll(',', '.'));

      hMin = h0 * 0.90;

      asiMiktar = h0 - h;

      asiYuzde = (asiMiktar / h0) * 100.0;

      durumAsi = h >= hMin ? 'UYGUN' : 'SINIR AŞILDI';
    }

    // 4. Yatay kol sehimi â€” ISO 2330 Â§9.3: Î´ â‰¤ L_bÄ±Ã§ak / 100

    double? sehimIzin, sehimGercek;

    String? durumSehim;

    final lBTxt = _lBicakCtrl.text.trim();

    final dBTxt = _deltaBicakCtrl.text.trim();

    if (lBTxt.isNotEmpty && dBTxt.isNotEmpty) {
      final lB = double.parse(lBTxt.replaceAll(',', '.'));

      sehimGercek = double.parse(dBTxt.replaceAll(',', '.'));

      sehimIzin = lB / 100.0;

      durumSehim = sehimGercek <= sehimIzin ? 'UYGUN' : 'SINIR AŞILDI';
    }

    // 5. Ã‡atal aÃ§Ä±sÄ± sapmasÄ± â€” ISO 2330 Â§9.3: sapma â‰¤ 3Â°

    double? aciSapma, aciSehim;

    String? durumAci, durumAciSehim;

    final aciTxt = _aciCtrl.text.trim();

    if (aciTxt.isNotEmpty) {
      final aci = double.parse(aciTxt.replaceAll(',', '.'));

      aciSapma = (aci - 90.0).abs();

      durumAci = aciSapma <= 3.0 ? 'UYGUN' : 'SINIR AŞILDI';

      // AÃ§Ä±dan kaynaklanan geometrik uÃ§ sehimi: Î´_aÃ§Ä± = L Ã— sin(Î”Î±)

      if (lBTxt.isNotEmpty) {
        final lB = double.parse(lBTxt.replaceAll(',', '.'));

        aciSehim = lB * math.sin(aciSapma * math.pi / 180.0);

        final sehimLimiti = lB / 100.0;

        durumAciSehim = aciSehim <= sehimLimiti ? 'UYGUN' : 'SINIR AŞILDI';
      }
    }

    // 6. Kanca aÄŸzÄ± geniÅŸlemesi â€” ISO 2330 Â§9.3: artÄ±ÅŸ â‰¤ %10

    double? kancaGenisYuzde;

    String? durumKanca;

    final a0Txt = _a0Ctrl.text.trim();

    final aTxt = _aCtrl.text.trim();

    if (a0Txt.isNotEmpty && aTxt.isNotEmpty) {
      final a0 = double.parse(a0Txt.replaceAll(',', '.'));

      final a = double.parse(aTxt.replaceAll(',', '.'));

      kancaGenisYuzde = ((a - a0) / a0) * 100.0;

      durumKanca = kancaGenisYuzde <= 10.0 ? 'UYGUN' : 'SINIR AŞILDI';
    }

    setState(() {
      _qIzin = qIzin;

      _kullanimOrani = kullanimOrani;

      _durumKapasite = durumKapasite;

      _moment = moment;

      _wx = wx;

      _sigma = sigma;

      _kGerilme = kGerilme;

      _durumGerilme = durumGerilme;

      _asiMiktar = asiMiktar;

      _asiYuzde = asiYuzde;

      _hMin = hMin;

      _durumAsi = durumAsi;

      _sehimIzin = sehimIzin;

      _sehimGercek = sehimGercek;

      _durumSehim = durumSehim;

      _aciSapma = aciSapma;

      _durumAci = durumAci;

      _aciSehim = aciSehim;

      _durumAciSehim = durumAciSehim;

      _kancaGenisYuzde = kancaGenisYuzde;

      _durumKanca = durumKanca;
    });
  }

  String? _zorunlu(String? v) {
    if (v == null || v.trim().isEmpty) return 'Zorunlu alan';

    if (double.tryParse(v.replaceAll(',', '.')) == null) return 'Geçerli sayı';

    return null;
  }

  String? _opsiyonel(String? v) {
    if (v == null || v.trim().isEmpty) return null;

    if (double.tryParse(v.replaceAll(',', '.')) == null) return 'Geçerli sayı';

    return null;
  }

  InputDecoration _inp(String label, String suffix, String hint) =>
      InputDecoration(
        labelText: label,

        suffixText: suffix,

        hintText: hint,

        isDense: true,

        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),

        contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      );

  Widget _badge(String durum) {
    final ok = durum == 'UYGUN';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),

      decoration: BoxDecoration(
        color: ok ? const Color(0xFF16A34A) : const Color(0xFFDC2626),

        borderRadius: BorderRadius.circular(20),
      ),

      child: Row(
        mainAxisSize: MainAxisSize.min,

        children: [
          Icon(
            ok ? Icons.check_circle_rounded : Icons.cancel_rounded,

            color: Colors.white,

            size: 12,
          ),

          const SizedBox(width: 4),

          Text(
            durum,

            style: const TextStyle(
              color: Colors.white,

              fontSize: 10,

              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  Widget _satir(String etiket, String deger, String? durum, {String? alt}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Text(
            etiket,

            style: const TextStyle(
              color: Colors.white70,

              fontSize: 10.5,

              fontWeight: FontWeight.w600,
            ),
          ),

          Text(
            deger,

            style: const TextStyle(
              color: Colors.white,

              fontSize: 12.5,

              fontFamily: 'monospace',

              fontWeight: FontWeight.w700,
            ),
          ),

          if (alt != null)
            Text(
              alt,

              style: const TextStyle(
                color: Colors.white54,

                fontSize: 9,

                fontStyle: FontStyle.italic,
              ),
            ),

          if (durum != null) ...[const SizedBox(height: 5), _badge(durum)],
        ],
      ),
    );
  }

  Widget _baslik(String metin) => Padding(
    padding: const EdgeInsets.only(bottom: 6, top: 2),

    child: Text(
      metin,

      style: TextStyle(
        fontSize: 11.5,

        fontWeight: FontWeight.w700,

        color: _kC,

        letterSpacing: 0.3,
      ),
    ),
  );

  @override
  void _yenile([String? _]) => setState(() {});

  Widget build(BuildContext context) {
    return Form(
      key: _formKey,

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          // â”€â”€ Diyagram â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
          Container(
            height: 180,

            width: double.infinity,

            decoration: BoxDecoration(
              color: _kC.withAlpha(8),

              borderRadius: BorderRadius.circular(10),

              border: Border.all(color: _kC.withAlpha(35)),
            ),

            padding: const EdgeInsets.fromLTRB(6, 6, 6, 2),

            child: CustomPaint(
              size: Size.infinite,

              painter: _CatalDiyagramPainter(
                color: _kC,

                asiYuzde: _asiYuzde,

                sehimIzin: _sehimIzin,

                sehimGercek: _sehimGercek,

                aciSapma: _aciSapma,

                kancaYuzde: _kancaGenisYuzde,

                durumAsi: _durumAsi,

                durumSehim: _durumSehim,

                durumAci: _durumAci,

                durumKanca: _durumKanca,

                h0: double.tryParse(_h0Ctrl.text.replaceAll(',', '.')),

                h: double.tryParse(_hCtrl.text.replaceAll(',', '.')),

                t: double.tryParse(_tCtrl.text.replaceAll(',', '.')),

                lBicak: double.tryParse(_lBicakCtrl.text.replaceAll(',', '.')),
              ),
            ),
          ),

          const SizedBox(height: 6),

          // â”€â”€ Ã‡atal Plaka Bilgileri â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
          _baslik('Çatal Plaka Bilgileri'),

          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: _q0Ctrl,

                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),

                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                  ],

                  validator: _zorunlu,

                  decoration: _inp('Çatal Kapasitesi Q₀', 'ton', 'örn: 2.5'),
                ),
              ),

              const SizedBox(width: 8),

              Expanded(
                child: TextFormField(
                  controller: _d0Ctrl,

                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),

                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                  ],

                  validator: _zorunlu,

                  decoration: _inp('Standart Yük Merkezi D₀', 'mm', '500'),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // â”€â”€ KaldÄ±rÄ±lan YÃ¼k â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
          _baslik('Kaldırılan Yük'),

          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: _qCtrl,

                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),

                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                  ],

                  validator: _zorunlu,

                  decoration: _inp('Yük Q', 'ton', 'örn: 2.0'),
                ),
              ),

              const SizedBox(width: 8),

              Expanded(
                child: TextFormField(
                  controller: _dCtrl,

                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),

                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                  ],

                  validator: _opsiyonel,

                  decoration: _inp(
                    'Yük Merkezi D',

                    'mm',

                    'boşsa D₀ kullanılır',
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // â”€â”€ Kesit Bilgileri â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
          _baslik(
            'Çatal Kesit Bilgileri  (opsiyonel — gerilme ve aşınma için)',
          ),

          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: _bCtrl,

                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),

                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                  ],

                  validator: _opsiyonel,

                  decoration: _inp('Çatal Genişliği b', 'mm', 'örn: 125'),
                ),
              ),

              const SizedBox(width: 8),

              Expanded(
                child: TextFormField(
                  controller: _sigmaCtrl,

                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),

                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                  ],

                  validator: _opsiyonel,

                  decoration: _inp('İzin verilen σ', 'N/mm²', '380'),
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: _h0Ctrl,

                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),

                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                  ],

                  validator: _opsiyonel,

                  decoration: _inp(
                    'Orijinal kalınlık h₀',

                    'mm',

                    'üretim değeri',
                  ),
                ),
              ),

              const SizedBox(width: 8),

              Expanded(
                child: TextFormField(
                  controller: _hCtrl,

                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),

                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                  ],

                  validator: _opsiyonel,

                  decoration: _inp('Mevcut kalınlık h', 'mm', 'ölçülen değer'),
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: _tCtrl,

                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),

                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                  ],

                  validator: _opsiyonel,

                  decoration: _inp(
                    'Et kalınlığı t (içi boş)',

                    'mm',

                    'boşsa dolu profil',
                  ),
                ),
              ),

              const SizedBox(width: 8),

              const Expanded(child: SizedBox()),
            ],
          ),

          const SizedBox(height: 12),

          // â”€â”€ Geometrik Kontroller â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
          _baslik('Geometrik Kontroller  (opsiyonel — ISO 2330 §9.3)'),

          // Yatay kol sehimi
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: _lBicakCtrl,

                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),

                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                  ],

                  validator: _opsiyonel,

                  decoration: _inp('Yatay kol uzunluğu L', 'mm', 'örn: 1200'),
                ),
              ),

              const SizedBox(width: 8),

              Expanded(
                child: TextFormField(
                  controller: _deltaBicakCtrl,

                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),

                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                  ],

                  validator: _opsiyonel,

                  decoration: _inp(
                    'Uç sehimi δ (ölçülen)',

                    'mm',

                    'aşağı/yukarı sapma',
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          // AÃ§Ä± + kanca aÄŸzÄ±
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: _aciCtrl,

                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),

                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                  ],

                  validator: _opsiyonel,

                  decoration: _inp('Yatay-dikey kol açısı', '°', 'normal: 90°'),
                ),
              ),

              const SizedBox(width: 8),

              Expanded(child: const SizedBox()),
            ],
          ),

          const SizedBox(height: 8),

          // Kanca aÄŸzÄ±
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: _a0Ctrl,

                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),

                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                  ],

                  validator: _opsiyonel,

                  decoration: _inp(
                    'Askı Kancası Orijinal Aralığı a₀',

                    'mm',

                    'üretim/plaka değeri',
                  ),
                ),
              ),

              const SizedBox(width: 8),

              Expanded(
                child: TextFormField(
                  controller: _aCtrl,

                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),

                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                  ],

                  validator: _opsiyonel,

                  decoration: _inp(
                    'Askı Kancası Mevcut Aralığı a',

                    'mm',

                    'ölçülen değer',
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          // â”€â”€ Hesapla â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
          SizedBox(
            width: double.infinity,

            child: FilledButton.icon(
              onPressed: _hesapla,

              icon: const Icon(Icons.calculate_rounded, size: 18),

              label: const Text('Hesapla'),

              style: FilledButton.styleFrom(backgroundColor: _kC),
            ),
          ),

          // â”€â”€ SonuÃ§lar â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
          if (_kullanimOrani != null) ...[
            const SizedBox(height: 16),

            Container(
              width: double.infinity,

              padding: const EdgeInsets.all(14),

              decoration: BoxDecoration(
                color: _kullanimOrani! > 100
                    ? const Color(0xFF7F1D1D)
                    : _kullanimOrani! > 85
                    ? const Color(0xFF1C1917)
                    : const Color(0xFF042F2E),

                borderRadius: BorderRadius.circular(10),

                border: Border.all(
                  color: _kullanimOrani! > 100
                      ? const Color(0xFFDC2626)
                      : _kullanimOrani! > 85
                      ? const Color(0xFFF59E0B)
                      : _kC,

                  width: 1.2,
                ),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  const Text(
                    'ÇATAL KOL KONTROL SONUÇLARI',

                    style: TextStyle(
                      color: Colors.white,

                      fontSize: 11,

                      fontWeight: FontWeight.w800,

                      letterSpacing: 0.5,
                    ),
                  ),

                  const Divider(color: Colors.white24, height: 16),

                  Text(
                    '%${_kullanimOrani!.toStringAsFixed(1)}',

                    style: TextStyle(
                      color: _kullanimOrani! > 100
                          ? const Color(0xFFFCA5A5)
                          : _kullanimOrani! > 85
                          ? const Color(0xFFFCD34D)
                          : const Color(0xFF6EE7B7),

                      fontSize: 34,

                      fontWeight: FontWeight.w900,

                      fontFamily: 'monospace',
                    ),
                  ),

                  const Text(
                    'Kapasite Kullanım Oranı',

                    style: TextStyle(color: Colors.white60, fontSize: 10),
                  ),

                  const SizedBox(height: 6),

                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),

                    child: LinearProgressIndicator(
                      value: (_kullanimOrani! / 100).clamp(0.0, 1.0),

                      minHeight: 7,

                      color: _kullanimOrani! > 100
                          ? const Color(0xFFDC2626)
                          : _kullanimOrani! > 85
                          ? const Color(0xFFF59E0B)
                          : _kC,

                      backgroundColor: Colors.white12,
                    ),
                  ),

                  const Divider(color: Colors.white24, height: 16),

                  _satir(
                    'İzin Verilen Kapasite  Q_izin = Q₀ × D₀ / D',

                    '${_qIzin!.toStringAsFixed(3)} ton',

                    _durumKapasite,

                    alt:
                        'ISO 2330:2002 §5.1 — yük merkezi sapmasına göre düşürülmüş kapasite',
                  ),

                  // Gerilme
                  if (_sigma != null) ...[
                    Divider(color: Colors.white.withAlpha(50), height: 18),

                    _satir(
                      'Topuk Eğilme Momenti  M = Q × g × D',

                      '${(_moment! / 1e6).toStringAsFixed(3)} kN·m',

                      null,

                      alt:
                          'ISO 2330:2002 §6.1 — M = ${_moment!.toStringAsFixed(0)} N·mm  |  kritik kesit: çatal topuk bölgesi',
                    ),

                    const SizedBox(height: 2),

                    _satir(
                      _tCtrl.text.trim().isNotEmpty
                          ? 'Kesit Modülü  W_x = (BH³−bᵢhᵢ³) / 6H  (içi boş kutu)'
                          : 'Kesit Modülü  W_x = b × h² / 6  (dolu dikdörtgen)',

                      '${_wx!.toStringAsFixed(0)} mm³',

                      null,

                      alt:
                          'ISO 2330:2002 §6.1 — b = ${_bCtrl.text} mm  |  h = ${_hCtrl.text} mm'
                          '${_tCtrl.text.trim().isNotEmpty ? '  |  t = ${_tCtrl.text} mm' : ''}',
                    ),

                    const SizedBox(height: 2),

                    _satir(
                      'Eğilme Gerilmesi  σ = M / W_x',

                      '${_sigma!.toStringAsFixed(1)} N/mm²  (σ_izin: ${_sigmaCtrl.text} N/mm²)',

                      _durumGerilme,

                      alt:
                          'Güvenlik katsayısı k = σ_izin / σ = ${_kGerilme!.toStringAsFixed(2)}  |  ISO 2330:2002 §6.2 — σ_izin ≈ 380 N/mm² (RE480/RE580 çeliği, Annex B)',
                    ),
                  ],

                  // AÅŸÄ±nma
                  if (_asiYuzde != null) ...[
                    Divider(color: Colors.white.withAlpha(50), height: 18),

                    _satir(
                      'Dikey Kol Aşınması  Δh = h₀ − h  (limit: %10)',

                      '${_asiMiktar!.toStringAsFixed(1)} mm düşmüş  →  %${_asiYuzde!.toStringAsFixed(1)} aşınma',

                      _durumAsi,

                      alt:
                          'h_min = 0.90 × h₀ = ${_hMin!.toStringAsFixed(1)} mm  |  ISO 2330:2002 §9.3',
                    ),
                  ],

                  // Yatay kol sehimi
                  if (_sehimIzin != null) ...[
                    Divider(color: Colors.white.withAlpha(50), height: 18),

                    _satir(
                      'Yatay Kol Uç Sehimi  δ_izin = L / 100',

                      'δ_izin = ${_sehimIzin!.toStringAsFixed(1)} mm  |  ölçülen = ${_sehimGercek!.toStringAsFixed(1)} mm',

                      _durumSehim,

                      alt:
                          'ISO 2330:2002 §9.3 — boş çatalın uç sehimi L/100\'ü geçmemeli',
                    ),
                  ],

                  // AÃ§Ä± sapmasÄ±
                  if (_aciSapma != null) ...[
                    Divider(color: Colors.white.withAlpha(50), height: 18),

                    _satir(
                      'Yatay-Dikey Kol Açısı Sapması  (limit: ≤ 3°)',

                      'Sapma = ${_aciSapma!.toStringAsFixed(1)}°  (ölçülen: ${_aciCtrl.text}°)',

                      _durumAci,

                      alt:
                          'ISO 2330:2002 §9.3 — 90°\'den sapma 3°\'yi geçmemeli',
                    ),
                  ],

                  // AÃ§Ä±dan kaynaklanan geometrik sehim
                  if (_aciSehim != null) ...[
                    Divider(color: Colors.white.withAlpha(50), height: 18),

                    _satir(
                      'Açıdan Kaynaklanan Geometrik Sehim  δ_α = L·sin(Δα)',

                      'δ_α = ${_aciSehim!.toStringAsFixed(1)} mm  |  limit = L/100 = ${(_sehimIzin ?? double.parse(_lBicakCtrl.text.replaceAll(',', '.')) / 100).toStringAsFixed(1)} mm',

                      _durumAciSehim,

                      alt:
                          'ISO 2330:2002 §9.3 — Açı sapması (${_aciSapma!.toStringAsFixed(1)}°) nedeniyle bıçak ucu geometrik olarak ${_aciSehim!.toStringAsFixed(1)} mm aşağı kayar',
                    ),
                  ],

                  // Kanca aÄŸzÄ±
                  if (_kancaGenisYuzde != null) ...[
                    Divider(color: Colors.white.withAlpha(50), height: 18),

                    _satir(
                      'Askı Kancası Aralık Artışı  Δa = a − a₀  (limit: %10)',

                      '%${_kancaGenisYuzde!.toStringAsFixed(1)} artış  (${_a0Ctrl.text} → ${_aCtrl.text} mm)',

                      _durumKanca,

                      alt:
                          'ISO 2330:2002 §9.3 — askı kancası aralığı orijinalin %10\'undan fazla açılmışsa çatal değiştirilmelidir',
                    ),
                  ],

                  const SizedBox(height: 10),

                  // Kullanılan değerler
                  Container(
                    padding: const EdgeInsets.all(10),

                    decoration: BoxDecoration(
                      color: const Color(0xFFECFEFF),

                      borderRadius: BorderRadius.circular(8),

                      border: Border.all(color: _kC.withAlpha(55)),
                    ),

                    child: RichText(
                      text: TextSpan(
                        style: const TextStyle(
                          fontSize: 11,

                          color: Color(0xFF164E63),

                          height: 1.5,
                        ),

                        children: [
                          const TextSpan(
                            text: 'Kullanılan Değerler\n',

                            style: TextStyle(fontWeight: FontWeight.w700),
                          ),

                          TextSpan(
                            text:
                                '· Q₀ = ${_q0Ctrl.text} ton  |  D₀ = ${_d0Ctrl.text} mm\n'
                                '· Q = ${_qCtrl.text} ton  |  D = ${_dCtrl.text.trim().isEmpty ? '${_d0Ctrl.text} mm (D₀)' : '${_dCtrl.text} mm'}\n'
                                '· Q_izin = ${_qIzin!.toStringAsFixed(3)} ton  |  Kullanım = %${_kullanimOrani!.toStringAsFixed(1)}\n',
                          ),

                          const TextSpan(
                            text:
                                'Kaynak: ISO 2330:2002 — Fork arms for fork-lift trucks',

                            style: TextStyle(fontStyle: FontStyle.italic),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 8),

                  // Standart bilgi kutusu
                  Container(
                    padding: const EdgeInsets.all(10),

                    decoration: BoxDecoration(
                      color: const Color(0xFFEFF6FF),

                      borderRadius: BorderRadius.circular(8),

                      border: Border.all(
                        color: const Color(0xFF93C5FD).withAlpha(120),
                      ),
                    ),

                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        Text(
                          'ISO 2330:2002 — Teknik Bilgi',

                          style: TextStyle(
                            fontSize: 10.5,

                            fontWeight: FontWeight.w700,

                            color: Color(0xFF1E3A5F),
                          ),
                        ),

                        SizedBox(height: 6),

                        Text(
                          '• Kapasite düşümü — §5.1: Q_izin = Q₀ × D₀ / D. Yük merkezi D₀\'ı geçince kapasite orantılı düşer.\n'
                          '• Topuk gerilmesi — Kritik kesit çatal topuğudur; σ_izin ≈ 380 N/mm² (RE480/RE580 çeliği). İmalatçı değeri varsa onu kullanın.\n'
                          '• Dikey kol aşınması — §9.3: h < 0.90×h₀ olursa çatal derhal kullanımdan kaldırılmalıdır.\n'
                          '• Yatay kol sehimi — §9.3: Boş çatalın yatay kolu serbest uçta δ ≤ L/100 mm doğrusal olmalıdır (L = kol uzunluğu).\n'
                          '• Açı sapması — §9.3: Yatay kol ile dikey kol arasındaki açı 90°\'den 3°\'den fazla sapmamalıdır.\n'
                          '• Askı kancası aralığı — §9.3: Çatalın taşıyıcı kirişe geçtiği üst kancanın aralığı orijinalin %10\'undan fazla açılmışsa (darbe, aşırı yük) çatal derhal değiştirilmelidir.\n'
                          '• NDT muayenesi — §9.4: Topuk, askı deliği ve yüzey çatlakları için GT (manyetik toz) veya PT (penetrant) yöntemiyle yıllık muayene zorunludur.',

                          style: TextStyle(
                            fontSize: 9.5,

                            color: Color(0xFF1E3A5F),

                            height: 1.55,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// â”€â”€â”€ Forklift Stabilite DiyagramÄ± â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

class _ForkliftDiyagramPainter extends CustomPainter {
  final double? kullanimOrani;

  final Color color;

  final double? q0; // AraÃ§ kapasitesi (ton)

  final double? q; // KaldÄ±rÄ±lan yÃ¼k (ton)

  final double? d; // YÃ¼k merkezi (mm)

  final double? d0; // Standart yÃ¼k merkezi (mm)

  final double? l; // Dingil mesafesi (mm)

  final double? w; // AraÃ§ aÄŸÄ±rlÄ±ÄŸÄ± (ton)

  final double? c; // Ã‡atal yÃ¼zeyi â†’ Ã¶n aks mesafesi (mm)

  final double? lo; // Mast serbest yÃ¼ksekliÄŸi (mm)

  const _ForkliftDiyagramPainter({
    this.kullanimOrani,

    required this.color,

    this.q0,

    this.q,

    this.d,

    this.d0,

    this.l,

    this.w,

    this.c,

    this.lo,
  });

  static const _kRed = Color(0xFFDC2626);

  static const _kGreen = Color(0xFF16A34A);

  static const _kAmber = Color(0xFFF59E0B);

  static const _kPurple = Color(0xFF7C3AED);

  @override
  void paint(Canvas canvas, Size s) {
    if (s.width < 60 || s.height < 60) return;

    // â”€â”€ Boyut sabitleri â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

    final bot = s.height * 0.83;

    final wr = s.height * 0.078;

    final chaTop = bot - wr * 2.0;

    final chaH = s.height * 0.26;

    final chaY = chaTop - chaH;

    final frontX = s.width * 0.37; // Ã¶n aks X

    final rearX = s.width * 0.77; // arka aks X

    final mastX = s.width * 0.24;

    final mastW = s.width * 0.05;

    final mastTop = s.height * 0.05;

    final forkY1 = chaTop - 2.0;

    final forkY2 = chaTop + 5.0;

    final forkEndX = mastX - s.width * 0.20;

    final loadW = s.width * 0.18;

    final loadH = s.height * 0.28;

    final loadX = forkEndX;

    final loadY = forkY1 - loadH;

    // â”€â”€ Paint tanÄ±mlarÄ± â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

    Paint stk(Color c, [double w = 1.8]) => Paint()
      ..color = c
      ..strokeWidth = w
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    Paint fl(Color c, [int a = 38]) => Paint()
      ..color = c.withAlpha(a)
      ..style = PaintingStyle.fill;

    // â”€â”€ Zemin â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

    canvas.drawLine(
      Offset(0, bot + wr),

      Offset(s.width, bot + wr),

      stk(color.withAlpha(90), 1.0),
    );

    // â”€â”€ Tekerlekler â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

    for (final cx in [frontX, rearX]) {
      canvas.drawCircle(Offset(cx, bot), wr, fl(color, 45));

      canvas.drawCircle(Offset(cx, bot), wr, stk(color));

      // Jant Ã§izgisi

      canvas.drawCircle(
        Offset(cx, bot),

        wr * 0.55,

        stk(color.withAlpha(80), 0.8),
      );
    }

    // â”€â”€ Åasi gÃ¶vdesi â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

    final chaRect = Rect.fromLTWH(s.width * 0.30, chaY, s.width * 0.50, chaH);

    canvas.drawRRect(
      RRect.fromRectAndRadius(chaRect, const Radius.circular(4)),

      fl(color, 35),
    );

    canvas.drawRRect(
      RRect.fromRectAndRadius(chaRect, const Radius.circular(4)),

      stk(color),
    );

    // â”€â”€ KarÅŸÄ± aÄŸÄ±rlÄ±k â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

    final cwX = s.width * 0.79;

    final cwW = s.width * 0.14;

    final cwH = s.height * 0.22;

    final cwY = chaTop - cwH;

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(cwX, cwY, cwW, cwH),

        const Radius.circular(3),
      ),

      fl(color, 55),
    );

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(cwX, cwY, cwW, cwH),

        const Radius.circular(3),
      ),

      stk(color),
    );

    _txt(
      canvas,

      'KA',

      Offset(cwX + 2, cwY + 3),

      color.withAlpha(160),

      7.5,

      bold: false,
    );

    // â”€â”€ Mast â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

    canvas.drawRect(
      Rect.fromLTWH(mastX, mastTop, mastW, chaTop - mastTop),

      fl(color, 40),
    );

    canvas.drawRect(
      Rect.fromLTWH(mastX, mastTop, mastW, chaTop - mastTop),

      stk(color),
    );

    // Mast takviye Ã§aprazÄ±

    canvas.drawLine(
      Offset(mastX, mastTop + 6),

      Offset(mastX + mastW, chaTop - 6),

      stk(color.withAlpha(80), 0.8),
    );

    // â”€â”€ Ã‡atallar â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

    canvas.drawLine(
      Offset(mastX, forkY1),

      Offset(forkEndX, forkY1),

      stk(color, 2.5),
    );

    canvas.drawLine(
      Offset(mastX, forkY2),

      Offset(forkEndX, forkY2),

      stk(color, 2.5),
    );

    // â”€â”€ YÃ¼k kutusu â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

    final orani = kullanimOrani;

    final loadColor = orani == null
        ? color
        : orani > 100
        ? _kRed
        : orani > 85
        ? _kAmber
        : _kGreen;

    canvas.drawRect(
      Rect.fromLTWH(loadX, loadY, loadW, loadH),

      fl(loadColor, 65),
    );

    canvas.drawRect(Rect.fromLTWH(loadX, loadY, loadW, loadH), stk(loadColor));

    // â”€â”€ YÃ¼k aÄŸÄ±rlÄ±k merkezi (QÂ·CG) â€” sarÄ± â—â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

    final qCgX = loadX + loadW / 2;

    final qCgY = loadY + loadH / 2;

    _drawCG(canvas, qCgX, qCgY, _kAmber, 'Q·AG');

    // â”€â”€ AraÃ§ aÄŸÄ±rlÄ±k merkezi (WÂ·CG) â€” mor â— â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

    // Standart karÅŸÄ± aÄŸÄ±rlÄ±klÄ± FK: araÃ§ CG â‰ˆ Ã¶n akstan â‰ˆ %38L geride

    final wCgX = frontX + (rearX - frontX) * 0.38;

    final wCgY = chaY + chaH * 0.45;

    _drawCG(canvas, wCgX, wCgY, _kPurple, 'W·AG');

    // â”€â”€ BileÅŸke moment ekseni (Ã¶n aks devrilme ekseni) â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

    const dashH = 5.0;

    var dy = mastTop;

    while (dy < bot + wr) {
      canvas.drawLine(
        Offset(frontX, dy),

        Offset(frontX, (dy + dashH).clamp(0, bot + wr)),

        stk(_kRed.withAlpha(180), 1.3),
      );

      dy += dashH * 2;
    }

    _txt(canvas, 'Devrilme\nexseni', Offset(frontX + 4, mastTop), _kRed, 7.0);

    // â”€â”€ YÃ¼k kutusu Ã¼zerinde Qâ‚€ ve Q deÄŸerleri â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

    final q0Lbl = q0 != null
        ? 'Q\u2080=${q0!.toStringAsFixed(1)}t'
        : 'Q\u2080 (ton)';

    final qLbl = q != null ? 'Q=${q!.toStringAsFixed(1)}t' : 'Q (ton)';

    _txtBg(
      canvas,

      q0Lbl,

      Offset(loadX + 3, loadY + 3),

      const Color(0xFF92400E),

      8.5,
    );

    _txtBg(
      canvas,

      qLbl,

      Offset(loadX + 3, loadY + 16),

      loadColor == color ? const Color(0xFF92400E) : loadColor,

      9.5,
    );

    // â”€â”€ D oku: Ã§atal yÃ¼zeyi â†’ yÃ¼k CG â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

    final arrowY = forkY1 + 9;

    final dLbl = d != null ? 'D=${d!.toStringAsFixed(0)}mm' : 'D (mm)';

    _drawArrow(canvas, mastX, qCgX, arrowY, color, dLbl);

    // â”€â”€ Dingil mesafesi oku L â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

    final lArrowY = bot + wr + 5;

    final lLbl = l != null ? 'L=${l!.toStringAsFixed(0)}mm' : 'L (mm)';

    _drawArrow(canvas, frontX, rearX, lArrowY, color.withAlpha(140), lLbl);

    // â”€â”€ c oku: Ã§atal yÃ¼zeyi (mast) â†’ Ã¶n aks â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

    final cArrowY = bot + wr + 14;

    final cLbl = c != null ? 'c=${c!.toStringAsFixed(0)}mm' : 'c (mm)';

    _drawArrow(canvas, mastX, frontX, cArrowY, const Color(0xFF0369A1), cLbl);

    // â”€â”€ Mast serbest yÃ¼ksekliÄŸi (LO) â€” sol kenar dikey ok â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

    {
      const kCyan = Color(0xFF0E7490);

      final loLbl = lo != null ? 'LO=${lo!.toStringAsFixed(0)}mm' : 'LO (mm)';

      final arrowX = mastX - 12.0;

      _drawVArrow(canvas, arrowX, mastTop, forkY1, kCyan, loLbl);
    }

    // â”€â”€ AraÃ§ aÄŸÄ±rlÄ±ÄŸÄ± etiketi â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

    if (w != null) {
      _txtBg(
        canvas,

        'W=${w!.toStringAsFixed(1)}t',

        Offset(wCgX + 11, wCgY - 6),

        _kPurple,

        8.5,
      );
    }
  }

  // â”€â”€ YardÄ±mcÄ±lar â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

  /// AÄŸÄ±rlÄ±k merkezi sembolÃ¼: dolgu daire + Ã§apraz + etiket

  void _drawCG(Canvas canvas, double cx, double cy, Color c, String label) {
    final r = 9.0;

    // Dolgu

    canvas.drawCircle(
      Offset(cx, cy),

      r,

      Paint()
        ..color = c.withAlpha(230)
        ..style = PaintingStyle.fill,
    );

    // kenarlÄ±k

    canvas.drawCircle(
      Offset(cx, cy),

      r,

      Paint()
        ..color = c
        ..strokeWidth = 1.8
        ..style = PaintingStyle.stroke,
    );

    // beyaz haÃ§

    final lp = Paint()
      ..color = Colors.white
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    canvas.drawLine(Offset(cx - r + 2, cy), Offset(cx + r - 2, cy), lp);

    canvas.drawLine(Offset(cx, cy - r + 2), Offset(cx, cy + r - 2), lp);

    // etiket â€” beyaz arka planlÄ±

    _txtBg(canvas, label, Offset(cx + r + 3, cy - 6), c, 8.5);
  }

  /// Dikey Ã§ift yÃ¶nlÃ¼ ok + etiket (LO gibi boyut gÃ¶stergesi)

  void _drawVArrow(
    Canvas canvas,

    double x,

    double y1,

    double y2,

    Color c,

    String label,
  ) {
    final ap = Paint()
      ..color = c
      ..strokeWidth = 1.3
      ..style = PaintingStyle.stroke;

    const hs = 4.0;

    canvas.drawLine(Offset(x, y1), Offset(x, y2), ap);

    // Ã¼st ok ucu

    canvas.drawLine(Offset(x, y1), Offset(x - hs + 1, y1 + hs), ap);

    canvas.drawLine(Offset(x, y1), Offset(x + hs - 1, y1 + hs), ap);

    // alt ok ucu

    canvas.drawLine(Offset(x, y2), Offset(x - hs + 1, y2 - hs), ap);

    canvas.drawLine(Offset(x, y2), Offset(x + hs - 1, y2 - hs), ap);

    // etiket â€” orta noktaya yerleÅŸtir, 90Â° dÃ¶ndÃ¼r

    final mid = (y1 + y2) / 2;

    final tp = TextPainter(
      text: TextSpan(
        text: label,

        style: TextStyle(color: c, fontSize: 8.0, fontWeight: FontWeight.w700),
      ),

      textDirection: TextDirection.ltr,
    )..layout();

    final pad = const EdgeInsets.symmetric(horizontal: 3, vertical: 1);

    canvas.save();

    canvas.translate(x - 4, mid);

    canvas.rotate(-3.14159 / 2);

    final bgRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(
        -tp.width / 2 - pad.left,

        -tp.height / 2 - pad.top,

        tp.width + pad.horizontal,

        tp.height + pad.vertical,
      ),

      const Radius.circular(3),
    );

    canvas.drawRRect(
      bgRect,

      Paint()
        ..color = Colors.white.withAlpha(220)
        ..style = PaintingStyle.fill,
    );

    canvas.drawRRect(
      bgRect,

      Paint()
        ..color = c.withAlpha(80)
        ..strokeWidth = 0.8
        ..style = PaintingStyle.stroke,
    );

    tp.paint(canvas, Offset(-tp.width / 2, -tp.height / 2));

    canvas.restore();
  }

  /// Ã‡ift yÃ¶nlÃ¼ ok

  void _drawArrow(
    Canvas canvas,

    double x1,

    double x2,

    double y,

    Color c,

    String label,
  ) {
    final ap = Paint()
      ..color = c
      ..strokeWidth = 1.4
      ..style = PaintingStyle.stroke;

    const hs = 4.0;

    canvas.drawLine(Offset(x1, y), Offset(x2, y), ap);

    canvas.drawLine(Offset(x1, y), Offset(x1 + hs, y - hs + 1), ap);

    canvas.drawLine(Offset(x1, y), Offset(x1 + hs, y + hs - 1), ap);

    canvas.drawLine(Offset(x2, y), Offset(x2 - hs, y - hs + 1), ap);

    canvas.drawLine(Offset(x2, y), Offset(x2 - hs, y + hs - 1), ap);

    _txtBg(canvas, label, Offset((x1 + x2) / 2 - 12, y - 13), c, 8.5);
  }

  void _txt(
    Canvas canvas,

    String text,

    Offset o,

    Color c,

    double sz, {

    bool bold = true,
  }) {
    (TextPainter(
      text: TextSpan(
        text: text,

        style: TextStyle(
          color: c,

          fontSize: sz,

          fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
        ),
      ),

      textDirection: TextDirection.ltr,
    )..layout()).paint(canvas, o);
  }

  /// YazÄ± + beyaz yuvarlak arka plan (kontrast iÃ§in)

  void _txtBg(Canvas canvas, String text, Offset o, Color c, double sz) {
    final tp = TextPainter(
      text: TextSpan(
        text: text,

        style: TextStyle(color: c, fontSize: sz, fontWeight: FontWeight.w700),
      ),

      textDirection: TextDirection.ltr,
    )..layout();

    final pad = const EdgeInsets.symmetric(horizontal: 3, vertical: 1);

    final bg = RRect.fromRectAndRadius(
      Rect.fromLTWH(
        o.dx - pad.left,

        o.dy - pad.top,

        tp.width + pad.horizontal,

        tp.height + pad.vertical,
      ),

      const Radius.circular(3),
    );

    canvas.drawRRect(
      bg,

      Paint()
        ..color = Colors.white.withAlpha(220)
        ..style = PaintingStyle.fill,
    );

    canvas.drawRRect(
      bg,

      Paint()
        ..color = c.withAlpha(80)
        ..strokeWidth = 0.8
        ..style = PaintingStyle.stroke,
    );

    tp.paint(canvas, o);
  }

  @override
  bool shouldRepaint(_ForkliftDiyagramPainter o) =>
      o.kullanimOrani != kullanimOrani ||
      o.color != color ||
      o.q0 != q0 ||
      o.q != q ||
      o.d != d ||
      o.d0 != d0 ||
      o.l != l ||
      o.w != w ||
      o.c != c ||
      o.lo != lo;
}

// â”€â”€â”€ Ã‡atal Kol DiyagramÄ± Painter â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

class _CatalDiyagramPainter extends CustomPainter {
  final Color color;

  final double? asiYuzde;

  final double? sehimIzin;

  final double? sehimGercek;

  final double? aciSapma;

  final double? kancaYuzde;

  final String? durumAsi;

  final String? durumSehim;

  final String? durumAci;

  final String? durumKanca;

  final double? h0;

  final double? h;

  final double? t;

  final double? lBicak;

  const _CatalDiyagramPainter({
    required this.color,

    this.asiYuzde,

    this.sehimIzin,

    this.sehimGercek,

    this.aciSapma,

    this.kancaYuzde,

    this.durumAsi,

    this.durumSehim,

    this.durumAci,

    this.durumKanca,

    this.h0,

    this.h,

    this.t,

    this.lBicak,
  });

  static const _kRed = Color(0xFFDC2626);

  static const _kGreen = Color(0xFF16A34A);

  static const _kGray = Color(0xFF64748B);

  static const _kCyan = Color(0xFF0E7490);

  static const _kPurple = Color(0xFF7C3AED);

  Color _dc(String? d) => d == 'UYGUN'
      ? _kGreen
      : d == null
      ? _kGray
      : _kRed;

  @override
  void paint(Canvas canvas, Size s) {
    if (s.width < 80 || s.height < 80) return;

    final cX = s.width * 0.08;

    final cW = s.width * 0.06;

    final lX = s.width * 0.17;

    final vW = s.width * 0.075;

    final tY = s.height * 0.08;

    final bY = s.height * 0.82;

    final rX = s.width * 0.84;

    final hH = s.height * 0.13;

    Paint stk(Color c, [double w = 1.5]) => Paint()
      ..color = c
      ..strokeWidth = w
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    Paint fil(Color c, [int a = 38]) => Paint()
      ..color = c.withAlpha(a)
      ..style = PaintingStyle.fill;

    // â”€â”€ TaÅŸÄ±yÄ±cÄ± kiriÅŸ â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

    canvas.drawRect(Rect.fromLTWH(cX, tY, cW, bY - tY), fil(color, 28));

    canvas.drawRect(
      Rect.fromLTWH(cX, tY, cW, bY - tY),

      stk(color.withAlpha(100)),
    );

    _txtBg(canvas, 'Kiriş', Offset(cX, tY - 12), color.withAlpha(160), 7.5);

    // â”€â”€ AskÄ± kancasÄ± (Ã¼st) â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

    final kY = tY + (bY - tY) * 0.20;

    final kAc = _dc(durumKanca);

    const kR = 8.0;

    final kPath = Path()
      ..moveTo(cX + cW, kY - kR)
      ..lineTo(lX + vW * 0.25, kY - kR)
      ..arcToPoint(
        Offset(lX + vW * 0.25, kY + kR),

        radius: const Radius.circular(kR),

        clockwise: false,
      )
      ..lineTo(cX + cW, kY + kR);

    canvas.drawPath(kPath, fil(kAc, 55));

    canvas.drawPath(kPath, stk(kAc, 2.2));

    // aâ‚€ / a boyut oku

    final kancaLbl = kancaYuzde != null
        ? 'a: %${kancaYuzde!.toStringAsFixed(0)}\u2191'
        : 'a\u2080 / a';

    _dimH(canvas, cX + cW + 2, lX + vW * 0.25 - 2, kY, kancaLbl, kAc);

    // Alt kiriÅŸ baÄŸlantÄ±sÄ±

    canvas.drawLine(
      Offset(cX + cW, bY - hH * 0.5),

      Offset(lX, bY - hH * 0.5),

      stk(color.withAlpha(80), 1.0),
    );

    // â”€â”€ Dikey kol â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

    final asiC = _dc(durumAsi);

    canvas.drawRect(
      Rect.fromLTWH(lX, tY + 14, vW, bY - tY - 14),

      fil(asiC, 48),
    );

    canvas.drawRect(
      Rect.fromLTWH(lX, tY + 14, vW, bY - tY - 14),

      stk(asiC, 1.8),
    );

    // hâ‚€ boyut oku (sol taraf dikey)

    _dimV(
      canvas,

      tY + 14,

      bY,

      lX - 10,

      h0 != null ? 'h\u2080=${h0!.toStringAsFixed(0)}' : 'h\u2080',

      color,
    );

    // h mevcut kalÄ±nlÄ±k: kÄ±rmÄ±zÄ± aÅŸÄ±nma ÅŸeridi + oku

    if (h != null && h0 != null && h! < h0!) {
      final hPx = vW * h! / h0!;

      canvas.drawRect(
        Rect.fromLTWH(lX + hPx, tY + 14, vW - hPx, bY - tY - 14),

        fil(_kRed, 60),
      );

      _dimH(
        canvas,

        lX,

        lX + hPx,

        (tY + 14 + bY) / 2,

        'h=${h!.toStringAsFixed(0)}',

        asiC,
      );
    } else {
      _dimH(canvas, lX, lX + vW, (tY + 14 + bY) / 2, 'h', _kGray);
    }

    // â”€â”€ Ã–nden GÃ¶rÃ¼nÃ¼ÅŸ / Kesit inset (b Ã— h) â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

    {
      final csL = s.width * 0.60;

      final csR = s.width * 0.76;

      final csT = tY + s.height * 0.04;

      final csB = csT + s.height * 0.48;

      final csWW = csR - csL;

      final csHH = csB - csT;

      // dÄ±ÅŸ kesit

      canvas.drawRect(Rect.fromLTWH(csL, csT, csWW, csHH), fil(_kPurple, 22));

      canvas.drawRect(Rect.fromLTWH(csL, csT, csWW, csHH), stk(_kPurple, 1.3));

      // iÃ§i boÅŸ: et kalÄ±nlÄ±ÄŸÄ± varsa iÃ§ boÅŸluÄŸu beyaz/saydam kes

      if (t != null && t! > 0 && h != null && h! > 0) {
        // t'nin piksel oranÄ±: csHH ~ h, tPx/csHH = t/h

        final tPxH = (t! / h!) * csHH;

        final tPxW = (t! / h!) * csWW; // aynÄ± t oranÄ± geniÅŸliÄŸe de uygula

        final inL = csL + tPxW;

        final inT = csT + tPxH;

        final inW = csWW - 2 * tPxW;

        final inH = csHH - 2 * tPxH;

        if (inW > 2 && inH > 2) {
          canvas.drawRect(
            Rect.fromLTWH(inL, inT, inW, inH),

            Paint()
              ..color = Colors.white.withAlpha(200)
              ..style = PaintingStyle.fill,
          );

          canvas.drawRect(
            Rect.fromLTWH(inL, inT, inW, inH),

            stk(_kPurple.withAlpha(80), 0.8),
          );
        }
      }

      _txtBg(
        canvas,

        'Önden Görünüş',

        Offset(csL, csT - 11),

        _kPurple.withAlpha(170),

        7.0,
      );

      // b: yatay geniÅŸlik oku (alt kenar)

      _dimH(canvas, csL, csR, csB + 7, 'b', _kPurple);

      // h: dikey yÃ¼kseklik oku (sol kenar)

      _dimV(canvas, csT, csB, csL - 10, 'h', asiC);
    }

    // â”€â”€ Topuk (kritik nokta) â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

    canvas.drawCircle(
      Offset(lX + vW / 2, bY - hH / 2),

      5.5,

      Paint()
        ..color = _kRed.withAlpha(210)
        ..style = PaintingStyle.fill,
    );

    canvas.drawCircle(
      Offset(lX + vW / 2, bY - hH / 2),

      5.5,

      stk(Colors.white.withAlpha(160), 1.0),
    );

    _txtBg(canvas, 'Topuk', Offset(lX + vW + 3, bY - hH / 2 - 5), _kRed, 7.5);

    // â”€â”€ AÃ§Ä± yayÄ± â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

    final arcC = _dc(durumAci);

    final acCenter = Offset(lX + vW * 0.5, bY - hH + 1);

    canvas.drawArc(
      Rect.fromCenter(center: acCenter, width: 30, height: 30),

      -3.14159 / 2,

      3.14159 / 2,

      false,

      stk(arcC, 1.4),
    );

    final aciLbl = aciSapma != null
        ? '${aciSapma!.toStringAsFixed(1)}°'
        : '90°';

    _txtBg(
      canvas,

      aciLbl,

      Offset(acCenter.dx + 17, acCenter.dy - 6),

      arcC,

      7.5,
    );

    // â”€â”€ Yatay kol (blade) â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

    final sehC = _dc(durumSehim);

    final sehPx = (sehimGercek != null && lBicak != null && lBicak! > 0)
        ? ((sehimGercek! / lBicak!) * (rX - lX)).clamp(0.0, 20.0)
        : 0.0;

    // Referans doÄŸrusu kesikli

    {
      final dp = Paint()
        ..color = color.withAlpha(55)
        ..strokeWidth = 0.8
        ..style = PaintingStyle.stroke;

      double dx2 = lX;

      while (dx2 < rX) {
        canvas.drawLine(
          Offset(dx2, bY - hH),

          Offset((dx2 + 5).clamp(lX, rX), bY - hH),

          dp,
        );

        dx2 += 10;
      }
    }

    final bladeF = Path()
      ..moveTo(lX, bY - hH)
      ..lineTo(rX, bY - hH + sehPx)
      ..lineTo(rX, bY + sehPx * 0.5)
      ..lineTo(lX, bY)
      ..close();

    canvas.drawPath(bladeF, fil(sehC, 48));

    canvas.drawPath(
      Path()
        ..moveTo(lX, bY - hH)
        ..lineTo(rX, bY - hH + sehPx),

      stk(sehC, 1.8),
    );

    canvas.drawPath(
      Path()
        ..moveTo(lX, bY)
        ..lineTo(rX, bY + sehPx * 0.5),

      stk(sehC.withAlpha(120), 1.0),
    );

    // UÃ§ noktasÄ±

    canvas.drawCircle(
      Offset(rX, bY - hH + sehPx),

      3.5,

      Paint()
        ..color = sehC
        ..style = PaintingStyle.fill,
    );

    // Î´ boyut oku â€” saÄŸ uÃ§ta dikey

    if (sehPx > 0.5) {
      _dimV(
        canvas,

        bY - hH,

        bY - hH + sehPx,

        rX + 9,

        '\u03b4=${sehimGercek!.toStringAsFixed(1)}',

        _kRed,
      );
    } else {
      _txtBg(canvas, '\u03b4', Offset(rX + 4, bY - hH - 5), _kGray, 9.5);
    }

    // L boyut oku â€” zemin altÄ±nda yatay

    _dimH(
      canvas,

      lX,

      rX,

      bY + 9,

      lBicak != null ? 'L=${lBicak!.toStringAsFixed(0)}mm' : 'L',

      _kCyan,
    );

    // â”€â”€ Zemin Ã§izgisi â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

    canvas.drawLine(
      Offset(cX - 2, bY + 1),

      Offset(rX + 4, bY + 1),

      stk(color.withAlpha(50), 0.8),
    );
  }

  void _dimH(
    Canvas canvas,

    double x1,

    double x2,

    double y,

    String lbl,

    Color c,
  ) {
    if ((x2 - x1).abs() < 4) return;

    final p = Paint()
      ..color = c
      ..strokeWidth = 1.1
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    const as = 3.5;

    canvas.drawLine(Offset(x1, y), Offset(x2, y), p);

    canvas.drawLine(Offset(x1, y), Offset(x1 + as, y - as + 1), p);

    canvas.drawLine(Offset(x1, y), Offset(x1 + as, y + as - 1), p);

    canvas.drawLine(Offset(x2, y), Offset(x2 - as, y - as + 1), p);

    canvas.drawLine(Offset(x2, y), Offset(x2 - as, y + as - 1), p);

    _txtBg(canvas, lbl, Offset((x1 + x2) / 2 - 10, y - 12), c, 8.0);
  }

  void _dimV(
    Canvas canvas,

    double y1,

    double y2,

    double x,

    String lbl,

    Color c,
  ) {
    if ((y2 - y1).abs() < 4) return;

    final p = Paint()
      ..color = c
      ..strokeWidth = 1.1
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    const as = 3.5;

    canvas.drawLine(Offset(x, y1), Offset(x, y2), p);

    canvas.drawLine(Offset(x, y1), Offset(x - as + 1, y1 + as), p);

    canvas.drawLine(Offset(x, y1), Offset(x + as - 1, y1 + as), p);

    canvas.drawLine(Offset(x, y2), Offset(x - as + 1, y2 - as), p);

    canvas.drawLine(Offset(x, y2), Offset(x + as - 1, y2 - as), p);

    final mid = (y1 + y2) / 2;

    final tp = TextPainter(
      text: TextSpan(
        text: lbl,

        style: TextStyle(color: c, fontSize: 8.0, fontWeight: FontWeight.w700),
      ),

      textDirection: TextDirection.ltr,
    )..layout();

    canvas.save();

    canvas.translate(x - 4, mid);

    canvas.rotate(-3.14159 / 2);

    final bgR = RRect.fromRectAndRadius(
      Rect.fromLTWH(
        -tp.width / 2 - 3,

        -tp.height / 2 - 1.5,

        tp.width + 6,

        tp.height + 3,
      ),

      const Radius.circular(3),
    );

    canvas.drawRRect(
      bgR,

      Paint()
        ..color = Colors.white.withAlpha(220)
        ..style = PaintingStyle.fill,
    );

    canvas.drawRRect(
      bgR,

      Paint()
        ..color = c.withAlpha(80)
        ..strokeWidth = 0.8
        ..style = PaintingStyle.stroke,
    );

    tp.paint(canvas, Offset(-tp.width / 2, -tp.height / 2));

    canvas.restore();
  }

  void _txtBg(Canvas canvas, String text, Offset o, Color c, double sz) {
    final tp = TextPainter(
      text: TextSpan(
        text: text,

        style: TextStyle(color: c, fontSize: sz, fontWeight: FontWeight.w700),
      ),

      textDirection: TextDirection.ltr,
    )..layout();

    const pad = EdgeInsets.symmetric(horizontal: 3, vertical: 1.5);

    final bg = RRect.fromRectAndRadius(
      Rect.fromLTWH(
        o.dx - pad.left,

        o.dy - pad.top,

        tp.width + pad.horizontal,

        tp.height + pad.vertical,
      ),

      const Radius.circular(3),
    );

    canvas.drawRRect(
      bg,

      Paint()
        ..color = Colors.white.withAlpha(220)
        ..style = PaintingStyle.fill,
    );

    canvas.drawRRect(
      bg,

      Paint()
        ..color = c.withAlpha(80)
        ..strokeWidth = 0.8
        ..style = PaintingStyle.stroke,
    );

    tp.paint(canvas, o);
  }

  @override
  bool shouldRepaint(_CatalDiyagramPainter o) =>
      o.color != color ||
      o.asiYuzde != asiYuzde ||
      o.sehimGercek != sehimGercek ||
      o.aciSapma != aciSapma ||
      o.kancaYuzde != kancaYuzde ||
      o.h0 != h0 ||
      o.h != h ||
      o.lBicak != lBicak;
}

// ─────────────────────────────────────────────
// Havalandırma Kanal Hızı & Aspirtör Yeterliliği
// ─────────────────────────────────────────────

// EN 13779 IDA kategorisi yardımcı sınıfı
class _IdaKategori {
  const _IdaKategori({required this.m3hKisi, required this.aciklama});
  final double m3hKisi; // m³/h·kişi
  final String aciklama;
}

// ASHRAE 62.1-2013 Tablo 6.2.2.1 — Nefes alma zonundaki minimum havalandırma debisi
class _Ashrae621Kategori {
  const _Ashrae621Kategori({
    required this.rp,
    required this.ra,
    required this.defaultDensity,
    required this.kategori,
  });
  final double rp; // L/s·kişi (kişi bazlı taze hava)
  final double ra; // L/s·m²  (alan bazlı taze hava)
  final double defaultDensity; // kişi / 100 m²  (0 = tablo belirsiz)
  final String kategori; // görüntü grubu
}

class _HavalandirmaHesapKarti extends StatefulWidget {
  const _HavalandirmaHesapKarti();

  @override
  State<_HavalandirmaHesapKarti> createState() =>
      _HavalandirmaHesapKartiState();
}

class _HavalandirmaHesapKartiState extends State<_HavalandirmaHesapKarti> {
  // ── Uygulama türleri: ad → (min kanal hızı m/s, açıklama)
  static const Map<String, _UygulamaTuru> _uygulamaTurleri = {
    // ── Bina / İklimlendirme
    'Genel İklimlendirme (Ofis, Konut)': _UygulamaTuru(
      minHiz: 3.0,
      aciklama:
          'EN 13779 – Ofis, konut ve genel bina kanallarında tavsiye edilen minimum hız. '
          'Kanal boyutlandırması için genellikle 4–8 m/s kullanılır.',
    ),
    'Kütüphane / Arşiv': _UygulamaTuru(
      minHiz: 3.0,
      aciklama:
          'EN 13779 Kategori IDA-2 – Kütüphane ve arşivlerde sessiz, titreşimsiz düşük hızlı hava akışı gereklidir. '
          'Kanal hızı 3–5 m/s ile sınırlı tutulur; konfor ve belge koruma önceliklidir.',
    ),
    'Kreş / Anaokulu': _UygulamaTuru(
      minHiz: 3.0,
      aciklama:
          'EN 13779 / TS EN ISO 7730 – Çocuk mekânlarında yüksek taze hava oranı (min. 36 m³/h·kişi). '
          'Kanal hızı 3–5 m/s; gürültü limiti NC-30 veya altı.',
    ),
    'Okul / Derslik': _UygulamaTuru(
      minHiz: 4.0,
      aciklama:
          'EN 13779 – Sınıf ve derslik ortamlarında min. 7 l/s·kişi taze hava gereklidir. '
          'Kanal hızı 4–6 m/s; CO₂ < 1000 ppm hedefi.',
    ),
    'Hastane Hasta Odası': _UygulamaTuru(
      minHiz: 4.0,
      aciklama:
          'HTM 03-01 / TS EN ISO 14644 – Hasta odalarında min. 6 hava değişimi/saat. '
          'Kanal hızı 4–6 m/s; filtre sınıfı F7 ve üzeri zorunludur.',
    ),
    'Hastane Ameliyathane / Steril Alan': _UygulamaTuru(
      minHiz: 5.0,
      aciklama:
          'HTM 03-01 / ISO 14644-1 Sınıf ISO 5 – Ameliyathanelerde min. 20 hava değişimi/saat, '
          'LAF (laminar flow) ünitesi ile. Kanal hızı 5–7 m/s; HEPA filtre (H13) zorunlu.',
    ),
    'Yurt / Öğrenci Yatakhanesi': _UygulamaTuru(
      minHiz: 3.0,
      aciklama:
          'EN 13779 – Uyku mekânlarında sessiz hava akışı önceliklidir. '
          'Min. 25 m³/h·kişi taze hava; kanal hızı 3–5 m/s, gürültü NC-30 altı.',
    ),
    'Otel Odası': _UygulamaTuru(
      minHiz: 3.5,
      aciklama:
          'EN 13779 – Otel odalarında min. 25–30 m³/h·kişi taze hava önerilir. '
          'Kanal hızı 3,5–5 m/s; konfor ve sessizlik önceliklidir.',
    ),
    'Alışveriş Merkezi / Mağaza': _UygulamaTuru(
      minHiz: 5.0,
      aciklama:
          'EN 13779 – Yüksek yoğunluklu kullanım alanlarında min. 10 l/s·kişi taze hava. '
          'Kanal hızı 5–8 m/s; soğutma yükü belirleyicidir.',
    ),
    'Spor Salonu / Fitness': _UygulamaTuru(
      minHiz: 5.0,
      aciklama:
          'EN 13779 / TS EN 15251 – Yüksek aktivite ortamlarında min. 20 m³/h·kişi taze hava. '
          'Kanal hızı 5–8 m/s; nem ve koku kontrolü kritiktir.',
    ),
    'Kapalı Otopark': _UygulamaTuru(
      minHiz: 5.0,
      aciklama:
          'EN 13779 / CO sensörü şartnamesi – CO < 25 ppm (uzun süre) hedefi. '
          'Min. 6 hava değişimi/saat; kanal hızı 5–8 m/s.',
    ),

    // ── Islak Hacimler
    'WC / Tuvalet': _UygulamaTuru(
      minHiz: 4.0,
      aciklama:
          'TS 11882 / EN 13779 – WC egzoz kanallarında negatif basınç sağlamak için '
          'min. 4 m/s kanal hızı gereklidir. Ofis: min. 25 m³/h·kabın; konut: 90 m³/h debi tipik.',
    ),
    'Banyo / Duş': _UygulamaTuru(
      minHiz: 4.0,
      aciklama:
          'TS 11882 – Yoğuşma ve nem kontrolü için min. 4 m/s egzoz hızı. '
          'Banyo: min. 54 m³/h; duş: min. 90 m³/h debi tipik değer.',
    ),
    'Islak Alan Ortak Kolon (Şaft)': _UygulamaTuru(
      minHiz: 3.0,
      aciklama:
          'TS 11882 – Çok katlı yapılarda ortak egzoz kolon kanalları için. '
          'Kolon hızı 3–5 m/s; her kattan gelen tali kanallar hesaba katılmalıdır.',
    ),

    // ── Mutfak / Yemek
    'Endüstriyel Mutfak (Genel)': _UygulamaTuru(
      minHiz: 7.0,
      aciklama:
          'ASHRAE 154 / EN 16282 – Endüstriyel mutfak egzoz kanallarında min. 7 m/s. '
          'Yağ birikmesini önlemek için kanal eğimi ve paslanmaz çelik yüzey zorunludur.',
    ),
    'Davlumbaz / Ocak Davluğu': _UygulamaTuru(
      minHiz: 7.0,
      aciklama:
          'EN 16282-1 – Ocak davluğu egzoz kanallarında yağ taşıma için min. 7 m/s kanal hızı. '
          'Pişirme tipi (kızartma, ızgara vb.) yüksek debisi belirlerse 8–10 m/s hedeflenmelidir. '
          'Yağ tutucular (filtre) periyodik temizlik gerektirir.',
    ),
    'Konut Mutfağı (Aspiratör)': _UygulamaTuru(
      minHiz: 5.0,
      aciklama:
          'EN 61591 / TS EN 16282 – Konut mutfağı egzoz hattında min. 5 m/s kanal hızı. '
          'Aspiratör debisi genellikle 300–600 m³/h aralığındadır; '
          'kanal çapı buna göre boyutlandırılır.',
    ),
    'Yemekhane / Kafeterya': _UygulamaTuru(
      minHiz: 6.0,
      aciklama:
          'EN 13779 / ASHRAE 154 – Yemekhane ve servis alanlarında koku taşıyıcı egzoz için '
          'min. 6 m/s kanal hızı tavsiye edilir. Mutfak ile yemekhane arasında negatif basınç farkı sağlanmalıdır.',
    ),

    // ── Endüstriyel / Proses
    'Çözücü Buharı / Gaz Emişi': _UygulamaTuru(
      minHiz: 10.0,
      aciklama:
          'ACGIH – Gaz ve buhar fazındaki kirleticiler için minimum kanal transport hızı. '
          'Kanal içi birikim riski olmadığından 10 m/s yeterlidir.',
    ),
    'Kaynak Dumanı Emişi': _UygulamaTuru(
      minHiz: 10.0,
      aciklama:
          'ACGIH IV. Baskı, Tablo 3-4 – Kaynak dumanı çok ince partiküller içerir; '
          '10 m/s transport hızı partiküllerin kanalda çökmesini önler.',
    ),
    'İnce Kuru Toz (Un, Tahıl, Plastik)': _UygulamaTuru(
      minHiz: 15.0,
      aciklama:
          'ACGIH – 200 µm altı hafif tozlar için minimum transport hızı. '
          'Bu hızın altına düşülmesi toz birikimine ve yangın riskine yol açar.',
    ),
    'Orta Toz (Tahta, Kâğıt, Deri)': _UygulamaTuru(
      minHiz: 18.0,
      aciklama:
          'ACGIH – Yoğunluğu orta düzeyde kuru tozlar (tahta, kâğıt, yün). '
          'Minimum 18 m/s transport hızı önerilmektedir.',
    ),
    'Ağır Toz (Metal, Çimento, Kum)': _UygulamaTuru(
      minHiz: 20.0,
      aciklama:
          'ACGIH / TS EN 626-1 – Ağır veya kaba taneli tozlar için. '
          '20 m/s altında kanal içinde hızlı birikim ve tıkanma oluşur.',
    ),
    'Çok Ağır / Islak Malzeme': _UygulamaTuru(
      minHiz: 25.0,
      aciklama:
          'ACGIH – Islak, yapışkan veya çok ağır taneli malzemeler '
          '(boya spreyi, ıslak çimento, mineral yünü vb.). En az 25 m/s gereklidir.',
    ),

    // ── Özel
    'Özel / Manuel Giriş': _UygulamaTuru(
      minHiz: 0.0,
      aciklama:
          'Tasarım dokümanı, proje şartnamesi veya imalatçı verilerine dayanarak '
          'minimum hızı kendiniz giriniz.',
    ),
  };

  // ── EN 13779:2007 Tablo 12 — kişi başına net taban alanı (m²/kişi)
  static const Map<String, double> _mekanKisiAlanMap = {
    'Peyzajlı Ofis (Açık Ofis)': 12.0,
    'Küçük Ofis': 10.0,
    'Toplantı Odası': 3.0,
    'Mağaza / Alışveriş': 4.0,
    'Derslik / Sınıf': 2.5,
    'Hastane Hasta Odası': 10.0,
    'Otel Odası': 10.0,
    'Restoran / Yemekhane': 1.5,
    'Özel Değer': 0.0,
  };

  // ── EN 13779:2007 Tablo 8 — IDA kategorisine göre kişi başına dış hava debisi
  // (l/s·kişi × 3.6 → m³/h·kişi)
  static const Map<String, _IdaKategori> _idaKategoriMap = {
    'IDA 1 – Çok Yüksek': _IdaKategori(
      m3hKisi: 54.0,
      aciklama: '15 l/s·kişi — Hastane, kreş, üst segment ofis',
    ),
    'IDA 2 – Yüksek': _IdaKategori(
      m3hKisi: 36.0,
      aciklama: '10 l/s·kişi — Kaliteli ofis, okul, otel',
    ),
    'IDA 3 – Orta': _IdaKategori(
      m3hKisi: 22.0,
      aciklama: '6 l/s·kişi — Standart ofis, mağaza, restoran',
    ),
    'IDA 4 – Düşük': _IdaKategori(
      m3hKisi: 14.0,
      aciklama:
          '4 l/s·kişi — Yalnızca yenileme projelerinde, yeni binalarda önerilmez',
    ),
  };

  // ── ASHRAE 62.1-2013 Tablo 6.2.2.1 — Nefes alma bölgesi minimum havalandırma
  // Vbz = Rp×Pz + Ra×Az  |  Voz = Vbz / Ez
  static const Map<String, _Ashrae621Kategori> _ashrae621Map = {
    // ── Ceza / Güvenlik
    'Cezaevi Koğuşu': _Ashrae621Kategori(
      rp: 2.5,
      ra: 0.6,
      defaultDensity: 25,
      kategori: 'Ceza / Güvenlik',
    ),
    'Cezaevi Gardiyan / Bekleme': _Ashrae621Kategori(
      rp: 3.8,
      ra: 0.3,
      defaultDensity: 50,
      kategori: 'Ceza / Güvenlik',
    ),
    // ── Eğitim
    'Kreş / Yuva (0–4 yaş)': _Ashrae621Kategori(
      rp: 5.0,
      ra: 0.9,
      defaultDensity: 25,
      kategori: 'Eğitim',
    ),
    'Derslik (5–8 yaş)': _Ashrae621Kategori(
      rp: 5.0,
      ra: 0.6,
      defaultDensity: 25,
      kategori: 'Eğitim',
    ),
    'Derslik (9+ yaş)': _Ashrae621Kategori(
      rp: 5.0,
      ra: 0.6,
      defaultDensity: 35,
      kategori: 'Eğitim',
    ),
    'Amfi / Ders Salonu': _Ashrae621Kategori(
      rp: 3.8,
      ra: 0.3,
      defaultDensity: 65,
      kategori: 'Eğitim',
    ),
    'Konferans Salonu (sabit koltuk)': _Ashrae621Kategori(
      rp: 3.8,
      ra: 0.3,
      defaultDensity: 150,
      kategori: 'Eğitim',
    ),
    'Bilgisayar Lab': _Ashrae621Kategori(
      rp: 5.0,
      ra: 0.6,
      defaultDensity: 25,
      kategori: 'Eğitim',
    ),
    'Fen / Kimya Laboratuvarı': _Ashrae621Kategori(
      rp: 5.0,
      ra: 0.9,
      defaultDensity: 25,
      kategori: 'Eğitim',
    ),
    'Müzik / Tiyatro / Dans': _Ashrae621Kategori(
      rp: 5.0,
      ra: 0.3,
      defaultDensity: 35,
      kategori: 'Eğitim',
    ),
    'Çok Amaçlı Salon (Okul)': _Ashrae621Kategori(
      rp: 3.8,
      ra: 0.3,
      defaultDensity: 100,
      kategori: 'Eğitim',
    ),
    // ── Yiyecek–İçecek
    'Restoran / Yemek Salonu': _Ashrae621Kategori(
      rp: 3.8,
      ra: 0.9,
      defaultDensity: 70,
      kategori: 'Yiyecek–İçecek',
    ),
    'Kafeterya / Fast-food': _Ashrae621Kategori(
      rp: 3.8,
      ra: 0.9,
      defaultDensity: 100,
      kategori: 'Yiyecek–İçecek',
    ),
    'Bar / Lounge': _Ashrae621Kategori(
      rp: 3.8,
      ra: 0.9,
      defaultDensity: 100,
      kategori: 'Yiyecek–İçecek',
    ),
    'Mutfak (Pişirme Alanı)': _Ashrae621Kategori(
      rp: 3.8,
      ra: 0.6,
      defaultDensity: 20,
      kategori: 'Yiyecek–İçecek',
    ),
    // ── Genel
    'Mola / Dinlenme Odası': _Ashrae621Kategori(
      rp: 2.5,
      ra: 0.3,
      defaultDensity: 25,
      kategori: 'Genel',
    ),
    'Toplantı / Konferans Odası': _Ashrae621Kategori(
      rp: 2.5,
      ra: 0.3,
      defaultDensity: 50,
      kategori: 'Genel',
    ),
    'Koridor': _Ashrae621Kategori(
      rp: 0.0,
      ra: 0.3,
      defaultDensity: 0,
      kategori: 'Genel',
    ),
    // ── Otel / Konaklama
    'Otel Odası / Yaşam Birimi': _Ashrae621Kategori(
      rp: 2.5,
      ra: 0.3,
      defaultDensity: 10,
      kategori: 'Otel / Konaklama',
    ),
    'Otel Lobi / Foyer': _Ashrae621Kategori(
      rp: 3.8,
      ra: 0.3,
      defaultDensity: 30,
      kategori: 'Otel / Konaklama',
    ),
    'Çok Amaçlı Toplantı (Otel)': _Ashrae621Kategori(
      rp: 2.5,
      ra: 0.3,
      defaultDensity: 120,
      kategori: 'Otel / Konaklama',
    ),
    // ── Ofis Binaları
    'Ofis Alanı': _Ashrae621Kategori(
      rp: 2.5,
      ra: 0.3,
      defaultDensity: 5,
      kategori: 'Ofis',
    ),
    'Resepsiyon Alanı': _Ashrae621Kategori(
      rp: 2.5,
      ra: 0.3,
      defaultDensity: 30,
      kategori: 'Ofis',
    ),
    'Giriş Lobisi (Ofis)': _Ashrae621Kategori(
      rp: 2.5,
      ra: 0.3,
      defaultDensity: 10,
      kategori: 'Ofis',
    ),
    'Telefon / Veri Giriş': _Ashrae621Kategori(
      rp: 2.5,
      ra: 0.3,
      defaultDensity: 60,
      kategori: 'Ofis',
    ),
    // ── Perakende
    'Mağaza / Satış Alanı': _Ashrae621Kategori(
      rp: 3.8,
      ra: 0.6,
      defaultDensity: 15,
      kategori: 'Perakende',
    ),
    'AVM Ortak Kullanım Alanı': _Ashrae621Kategori(
      rp: 3.8,
      ra: 0.3,
      defaultDensity: 40,
      kategori: 'Perakende',
    ),
    'Süpermarket': _Ashrae621Kategori(
      rp: 3.8,
      ra: 0.3,
      defaultDensity: 8,
      kategori: 'Perakende',
    ),
    'Kuaför / Güzellik Salonu': _Ashrae621Kategori(
      rp: 10.0,
      ra: 0.6,
      defaultDensity: 25,
      kategori: 'Perakende',
    ),
    // ── Spor / Eğlence
    'Spor Salonu / Arena (Oyun Alanı)': _Ashrae621Kategori(
      rp: 10.0,
      ra: 0.9,
      defaultDensity: 7,
      kategori: 'Spor / Eğlence',
    ),
    'Seyirci / Tribün': _Ashrae621Kategori(
      rp: 3.8,
      ra: 0.3,
      defaultDensity: 150,
      kategori: 'Spor / Eğlence',
    ),
    'Aerobik / Dans Salonu': _Ashrae621Kategori(
      rp: 10.0,
      ra: 0.3,
      defaultDensity: 40,
      kategori: 'Spor / Eğlence',
    ),
    'Ağırlık / Fitness Salonu': _Ashrae621Kategori(
      rp: 10.0,
      ra: 0.3,
      defaultDensity: 10,
      kategori: 'Spor / Eğlence',
    ),
    'Bowling Salonu (Seyirci)': _Ashrae621Kategori(
      rp: 5.0,
      ra: 0.6,
      defaultDensity: 40,
      kategori: 'Spor / Eğlence',
    ),
    // ── Kamu Toplanma
    'Konser / Oditoryum (Sabit Koltuk)': _Ashrae621Kategori(
      rp: 2.5,
      ra: 0.3,
      defaultDensity: 150,
      kategori: 'Kamu Toplanma',
    ),
    'İbadet Yeri': _Ashrae621Kategori(
      rp: 2.5,
      ra: 0.3,
      defaultDensity: 120,
      kategori: 'Kamu Toplanma',
    ),
    'Mahkeme Salonu': _Ashrae621Kategori(
      rp: 2.5,
      ra: 0.3,
      defaultDensity: 70,
      kategori: 'Kamu Toplanma',
    ),
    'Kütüphane': _Ashrae621Kategori(
      rp: 2.5,
      ra: 0.6,
      defaultDensity: 10,
      kategori: 'Kamu Toplanma',
    ),
    'Müze / Galeri': _Ashrae621Kategori(
      rp: 3.8,
      ra: 0.3,
      defaultDensity: 40,
      kategori: 'Kamu Toplanma',
    ),
    // ── Konut
    'Konut Birimi': _Ashrae621Kategori(
      rp: 2.5,
      ra: 0.3,
      defaultDensity: 0,
      kategori: 'Konut',
    ),
    // ── Endüstriyel
    'Genel İmalat': _Ashrae621Kategori(
      rp: 5.0,
      ra: 0.9,
      defaultDensity: 7,
      kategori: 'Endüstriyel',
    ),
    'Depo': _Ashrae621Kategori(
      rp: 5.0,
      ra: 0.3,
      defaultDensity: 0,
      kategori: 'Endüstriyel',
    ),
    'Nakliye / Bekleme': _Ashrae621Kategori(
      rp: 3.8,
      ra: 0.3,
      defaultDensity: 100,
      kategori: 'Endüstriyel',
    ),
  };

  // ── ASHRAE 62.1-2013 Tablo 6.2.2.2 — Zon Hava Dağılım Etkinliği (Ez)
  static const Map<String, double> _ezMap = {
    'Ez = 1.0  (Tavandan serin hava, tavan/döşeme geri dönüş)': 1.0,
    'Ez = 1.2  (Deplasmanla soğutma — döşemeden üfleme)': 1.2,
    'Ez = 0.8  (Tavandan ≥8 °C sıcak hava + tavan geri dönüş)': 0.8,
    'Ez = 0.7  (Döşemeden sıcak hava + tavan geri dönüş)': 0.7,
    'Ez = 0.8  (Egzozun karşı duvarından üfleme)': 0.8,
    'Ez = 0.5  (Egzoz yakınından üfleme)': 0.5,
  };

  // ── Hava değişim sayısı referans değerleri (üfleme modu, EN 13779 / ASHRAE 62.1)
  static const Map<String, double> _minACHMap = {
    'Genel İklimlendirme (Ofis, Konut)': 6.0,
    'Kütüphane / Arşiv': 4.0,
    'Kreş / Anaokulu': 8.0,
    'Okul / Derslik': 6.0,
    'Hastane Hasta Odası': 6.0,
    'Hastane Ameliyathane / Steril Alan': 20.0,
    'Yurt / Öğrenci Yatakhanesi': 4.0,
    'Otel Odası': 4.0,
    'Alışveriş Merkezi / Mağaza': 8.0,
    'Spor Salonu / Fitness': 8.0,
    'Kapalı Otopark': 6.0,
    'WC / Tuvalet': 10.0,
    'Banyo / Duş': 8.0,
    'Islak Alan Ortak Kolon (Şaft)': 5.0,
    'Endüstriyel Mutfak (Genel)': 30.0,
    'Davlumbaz / Ocak Davluğu': 60.0,
    'Konut Mutfağı (Aspiratör)': 12.0,
    'Yemekhane / Kafeterya': 10.0,
    'Çözücü Buharı / Gaz Emişi': 20.0,
    'Kaynak Dumanı Emişi': 20.0,
    'İnce Kuru Toz (Un, Tahıl, Plastik)': 30.0,
    'Orta Toz (Tahta, Kâğıt, Deri)': 30.0,
    'Ağır Toz (Metal, Çimento, Kum)': 40.0,
    'Çok Ağır / Islak Malzeme': 40.0,
    'Özel / Manuel Giriş': 0.0,
  };

  // ── State
  bool _kanalDairesel = true; // true=dairesel, false=dikdörtgen
  String _secilenUygulama = 'Genel İklimlendirme (Ofis, Konut)';
  bool _egzozModu = true; // true=egzoz/aspiratör, false=üfleme/ventilatör

  // Kanal boyutları
  final _dCtrl = TextEditingController(); // çap (mm)
  final _aCtrl = TextEditingController(); // genişlik (mm)
  final _bCtrl = TextEditingController(); // yükseklik (mm)

  // Manuel min hız (özel seçilince)
  final _minHizCtrl = TextEditingController();

  // İstenen debi (opsiyonel)
  final _istenenDebiBCtrl = TextEditingController();

  // Oda/alan hacmi — üfleme modu ACH hesabı için (opsiyonel)
  final _odaHacimCtrl = TextEditingController();

  // Kişi tabanlı debi hesabı (EN 13779 veya ASHRAE 62.1)
  bool _kisiTabanliHesap = false;
  String _secilenStandart =
      'EN 13779:2007'; // 'EN 13779:2007' | 'ASHRAE 62.1-2013'

  // EN 13779 parametreleri
  String _secilenMekan = 'Küçük Ofis';
  String _secilenIDA = 'IDA 2 – Yüksek';
  final _ozelKisiAlanCtrl = TextEditingController(); // özel m²/kişi

  // ASHRAE 62.1 parametreleri
  String _secilenAshrae621 = 'Ofis Alanı';
  String _secilenEz =
      'Ez = 1.0  (Tavandan serin hava, tavan/döşeme geri dönüş)';
  final _bilinenkisiCtrl = TextEditingController(); // isteğe bağlı bilinen kişi

  // Ortak giriş
  final _odaAlanCtrl = TextEditingController(); // taban alanı (m²)

  // Sonuçlar — EN 13779
  double? _hesaplananKisi;
  double? _gerekliDebiKisi;
  bool? _debiKisiYeterli;

  // Sonuçlar — ASHRAE 62.1
  double? _ashraePz; // hesaplanan kişi sayısı
  double? _ashraeVbz; // Vbz m³/h
  double? _ashraeVoz; // Voz = Vbz/Ez m³/h
  bool? _ashraeYeterli;

  // Hız ölçüm noktaları (max 12)
  final List<TextEditingController> _hizCtrls = List.generate(
    6,
    (_) => TextEditingController(),
  );
  int _olcumSayisi = 6;

  // Sonuçlar
  double? _ortHiz;
  double? _kesitAlani; // m²
  double? _debi; // m³/h
  double? _minGerekliHiz;
  bool? _hizYeterli;
  bool? _debiYeterli;
  double? _ach; // hava değişim sayısı (üfleme modu)
  bool? _achYeterli;

  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _dCtrl.dispose();
    _aCtrl.dispose();
    _bCtrl.dispose();
    _minHizCtrl.dispose();
    _istenenDebiBCtrl.dispose();
    _odaHacimCtrl.dispose();
    _odaAlanCtrl.dispose();
    _ozelKisiAlanCtrl.dispose();
    _bilinenkisiCtrl.dispose();
    for (final c in _hizCtrls) {
      c.dispose();
    }
    super.dispose();
  }

  void _olcumSayisiDegistir(int yeni) {
    setState(() {
      if (yeni > _hizCtrls.length) {
        for (int i = _hizCtrls.length; i < yeni; i++) {
          _hizCtrls.add(TextEditingController());
        }
      }
      _olcumSayisi = yeni;
    });
  }

  void _hesapla() {
    if (!_formKey.currentState!.validate()) return;

    // 1. Kesit alanı
    double alan; // m²
    if (_kanalDairesel) {
      final d = double.parse(_dCtrl.text) / 1000.0; // mm→m
      alan = math.pi * d * d / 4.0;
    } else {
      final a = double.parse(_aCtrl.text) / 1000.0;
      final b = double.parse(_bCtrl.text) / 1000.0;
      alan = a * b;
    }

    // 2. Ortalama hız
    final hizlar = <double>[];
    for (int i = 0; i < _olcumSayisi; i++) {
      final txt = _hizCtrls[i].text.trim().replaceAll(',', '.');
      final v = double.tryParse(txt);
      if (v != null && v >= 0) hizlar.add(v);
    }
    if (hizlar.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('En az bir geçerli hız değeri girin.')),
      );
      return;
    }
    final ortHiz = hizlar.reduce((a, b) => a + b) / hizlar.length;

    // 3. Debi (m³/h)
    final debi = ortHiz * alan * 3600.0;

    // 4. Min gerekli hız
    double minHiz;
    if (_secilenUygulama == 'Özel / Manuel Giriş') {
      minHiz = double.tryParse(_minHizCtrl.text.replaceAll(',', '.')) ?? 0.0;
    } else {
      minHiz = _uygulamaTurleri[_secilenUygulama]!.minHiz;
    }

    // 5. İstenen debi kontrolü
    final istStr = _istenenDebiBCtrl.text.trim().replaceAll(',', '.');
    final istDebi = double.tryParse(istStr);
    final debiYeterli = istDebi == null ? null : debi >= istDebi;

    // 6. ACH hesabı (sadece üfleme modu)
    double? ach;
    bool? achYeterli;
    if (!_egzozModu) {
      final odaHacimStr = _odaHacimCtrl.text.replaceAll(',', '.');
      final odaHacim = double.tryParse(odaHacimStr);
      if (odaHacim != null && odaHacim > 0) {
        ach = debi / odaHacim;
        final minACH = _minACHMap[_secilenUygulama] ?? 0.0;
        achYeterli = minACH > 0 ? ach >= minACH : null;
      }
    }

    // 7a. EN 13779:2007 Tablo 12 — kişi tabanlı debi
    double? hesaplananKisi;
    double? gerekliDebiKisi;
    bool? debiKisiYeterli;
    if (_kisiTabanliHesap && _secilenStandart == 'EN 13779:2007') {
      final odaAlan = double.tryParse(_odaAlanCtrl.text.replaceAll(',', '.'));
      if (odaAlan != null && odaAlan > 0) {
        double m2Kisi;
        if (_secilenMekan == 'Özel Değer') {
          m2Kisi =
              double.tryParse(_ozelKisiAlanCtrl.text.replaceAll(',', '.')) ??
              0.0;
        } else {
          m2Kisi = _mekanKisiAlanMap[_secilenMekan] ?? 10.0;
        }
        if (m2Kisi > 0) {
          hesaplananKisi = odaAlan / m2Kisi;
          final idaDebisi = _idaKategoriMap[_secilenIDA]!.m3hKisi;
          gerekliDebiKisi = hesaplananKisi * idaDebisi;
          debiKisiYeterli = debi >= gerekliDebiKisi;
        }
      }
    }

    // 7b. ASHRAE 62.1-2013 Tablo 6.2.2.1 — Vbz = Rp·Pz + Ra·Az
    double? ashraePz;
    double? ashraeVbz;
    double? ashraeVoz;
    bool? ashraeYeterli;
    if (_kisiTabanliHesap && _secilenStandart == 'ASHRAE 62.1-2013') {
      final odaAlan = double.tryParse(_odaAlanCtrl.text.replaceAll(',', '.'));
      if (odaAlan != null && odaAlan > 0) {
        final kat = _ashrae621Map[_secilenAshrae621]!;
        // Kişi sayısı (Pz): elle girilen veya varsayılan yoğunluk × alan
        double pz;
        final bilinenkisi = double.tryParse(
          _bilinenkisiCtrl.text.replaceAll(',', '.'),
        );
        if (bilinenkisi != null && bilinenkisi > 0) {
          pz = bilinenkisi;
        } else if (kat.defaultDensity > 0) {
          pz = (kat.defaultDensity / 100.0) * odaAlan; // kişi/100m² × m²
        } else {
          pz = 0;
        }
        ashraePz = pz;
        // Vbz (L/s) → m³/h  ×3.6
        final vbzLs = kat.rp * pz + kat.ra * odaAlan;
        ashraeVbz = vbzLs * 3.6;
        // Voz = Vbz / Ez
        final ez = _ezMap[_secilenEz] ?? 1.0;
        ashraeVoz = ashraeVbz / ez;
        ashraeYeterli = debi >= ashraeVoz;
      }
    }

    setState(() {
      _ortHiz = ortHiz;
      _kesitAlani = alan;
      _debi = debi;
      _minGerekliHiz = _egzozModu ? minHiz : 0.0;
      _hizYeterli = (_egzozModu && minHiz > 0) ? ortHiz >= minHiz : null;
      _debiYeterli = debiYeterli;
      _ach = ach;
      _achYeterli = achYeterli;
      _hesaplananKisi = hesaplananKisi;
      _gerekliDebiKisi = gerekliDebiKisi;
      _debiKisiYeterli = debiKisiYeterli;
      _ashraePz = ashraePz;
      _ashraeVbz = ashraeVbz;
      _ashraeVoz = ashraeVoz;
      _ashraeYeterli = ashraeYeterli;
    });
  }

  void _sifirla() {
    setState(() {
      _dCtrl.clear();
      _aCtrl.clear();
      _bCtrl.clear();
      _minHizCtrl.clear();
      _istenenDebiBCtrl.clear();
      _odaHacimCtrl.clear();
      _odaAlanCtrl.clear();
      _ozelKisiAlanCtrl.clear();
      _bilinenkisiCtrl.clear();
      for (final c in _hizCtrls) {
        c.clear();
      }
      _ortHiz = null;
      _kesitAlani = null;
      _debi = null;
      _minGerekliHiz = null;
      _hizYeterli = null;
      _debiYeterli = null;
      _ach = null;
      _achYeterli = null;
      _hesaplananKisi = null;
      _gerekliDebiKisi = null;
      _debiKisiYeterli = null;
      _ashraePz = null;
      _ashraeVbz = null;
      _ashraeVoz = null;
      _ashraeYeterli = null;
    });
  }

  String? _sayiDogrula(String? v) {
    if (v == null || v.trim().isEmpty) return 'Zorunlu alan';
    if (double.tryParse(v.replaceAll(',', '.')) == null) {
      return 'Geçerli sayı girin';
    }
    return null;
  }

  String? _pozitifDogrula(String? v) {
    if (v == null || v.trim().isEmpty) return 'Zorunlu alan';
    final d = double.tryParse(v.replaceAll(',', '.'));
    if (d == null || d <= 0) return '0\'dan büyük bir değer girin';
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final uygulama = _uygulamaTurleri[_secilenUygulama]!;
    final renk = const Color(0xFF0284C7);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Başlık kartı
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _HesapUyariBandi(),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: renk.withOpacity(0.12),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(Icons.air_rounded, color: renk, size: 24),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Havalandırma Kontrolü',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Text(
                                _egzozModu
                                    ? 'EN 13779 / ACGIH — Egzoz / Aspiratör yeterliliği'
                                    : 'EN 13779 — Üfleme / Ventilatör yeterliliği',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),

            // ── Ölçüm Modu
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Fanın İşlevi',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: _SecimButonu(
                            etiket: 'Egzoz / Aspiratör',
                            ikon: Icons.south_rounded,
                            secili: _egzozModu,
                            renk: renk,
                            onTap: () => setState(() {
                              _egzozModu = true;
                              _ach = null;
                              _achYeterli = null;
                            }),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _SecimButonu(
                            etiket: 'Üfleme / Ventilatör',
                            ikon: Icons.north_rounded,
                            secili: !_egzozModu,
                            renk: renk,
                            onTap: () => setState(() {
                              _egzozModu = false;
                              _hizYeterli = null;
                              _minGerekliHiz = null;
                            }),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: renk.withOpacity(0.06),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: renk.withOpacity(0.2)),
                      ),
                      child: Text(
                        _egzozModu
                            ? 'Egzoz modu: Kanal hızının minimum taşıma hızını karşılayıp karşılamadığını denetler. '
                                  'ACGIH transport hızları ve EN 13779 standartları kullanılır.'
                            : 'Üfleme modu: Teslimat debisini ve oda hava değişim sayısını (ACH) denetler. '
                                  'EN 13779 / ASHRAE 62.1 min. ACH değerleri kullanılır.',
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.grey[700],
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),

            // ── Kanal tipi seçimi
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Kanal Kesiti',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: _SecimButonu(
                            etiket: 'Dairesel',
                            ikon: Icons.circle_outlined,
                            secili: _kanalDairesel,
                            renk: renk,
                            onTap: () => setState(() => _kanalDairesel = true),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _SecimButonu(
                            etiket: 'Dikdörtgen',
                            ikon: Icons.crop_landscape_rounded,
                            secili: !_kanalDairesel,
                            renk: renk,
                            onTap: () => setState(() => _kanalDairesel = false),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    if (_kanalDairesel)
                      TextFormField(
                        controller: _dCtrl,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                        ],
                        decoration: const InputDecoration(
                          labelText: 'İç Çap (mm)',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.circle_outlined),
                          helperText: 'Ör: 315',
                        ),
                        validator: _pozitifDogrula,
                      )
                    else
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: _aCtrl,
                              keyboardType:
                                  const TextInputType.numberWithOptions(
                                    decimal: true,
                                  ),
                              inputFormatters: [
                                FilteringTextInputFormatter.allow(
                                  RegExp(r'[0-9.,]'),
                                ),
                              ],
                              decoration: const InputDecoration(
                                labelText: 'Genişlik — A (mm)',
                                border: OutlineInputBorder(),
                                helperText: 'Ör: 400',
                              ),
                              validator: _pozitifDogrula,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: TextFormField(
                              controller: _bCtrl,
                              keyboardType:
                                  const TextInputType.numberWithOptions(
                                    decimal: true,
                                  ),
                              inputFormatters: [
                                FilteringTextInputFormatter.allow(
                                  RegExp(r'[0-9.,]'),
                                ),
                              ],
                              decoration: const InputDecoration(
                                labelText: 'Yükseklik — B (mm)',
                                border: OutlineInputBorder(),
                                helperText: 'Ör: 250',
                              ),
                              validator: _pozitifDogrula,
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),

            // ── Uygulama türü
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Uygulama Türü',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 10),
                    DropdownButtonFormField<String>(
                      value: _secilenUygulama,
                      isExpanded: true,
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.category_rounded),
                      ),
                      items: _uygulamaTurleri.keys
                          .map(
                            (k) => DropdownMenuItem(
                              value: k,
                              child: Text(
                                k,
                                style: const TextStyle(fontSize: 13),
                              ),
                            ),
                          )
                          .toList(),
                      onChanged: (v) => setState(() => _secilenUygulama = v!),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: renk.withOpacity(0.06),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: renk.withOpacity(0.2),
                          width: 1,
                        ),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.info_outline_rounded,
                            size: 15,
                            color: renk,
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              uygulama.aciklama,
                              style: TextStyle(
                                fontSize: 11,
                                color: Colors.grey[700],
                                height: 1.4,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (_secilenUygulama != 'Özel / Manuel Giriş') ...[
                      const SizedBox(height: 10),
                      _BilgiSatiri(
                        etiket: 'Min. tavsiye kanal hızı',
                        deger: '${uygulama.minHiz.toStringAsFixed(1)} m/s',
                        renk: renk,
                      ),
                    ],
                    if (_secilenUygulama == 'Özel / Manuel Giriş') ...[
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _minHizCtrl,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                        ],
                        decoration: const InputDecoration(
                          labelText: 'Min. Gerekli Hız (m/s)',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.speed_rounded),
                          helperText:
                              'Proje şartnamesinden veya imalatçı verisinden girin',
                        ),
                        validator: _sayiDogrula,
                      ),
                    ],
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),

            // ── Hız ölçüm noktaları
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Expanded(
                          child: Text(
                            'Hız Ölçüm Noktaları',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        // Ölçüm sayısı seçici
                        Container(
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey.shade300),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            children: [
                              _MiniButon(
                                ikon: Icons.remove_rounded,
                                aktif: _olcumSayisi > 1,
                                onTap: () {
                                  if (_olcumSayisi > 1) {
                                    _olcumSayisiDegistir(_olcumSayisi - 1);
                                  }
                                },
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                ),
                                child: Text(
                                  '$_olcumSayisi nokta',
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              _MiniButon(
                                ikon: Icons.add_rounded,
                                aktif: _olcumSayisi < 12,
                                onTap: () {
                                  if (_olcumSayisi < 12) {
                                    _olcumSayisiDegistir(_olcumSayisi + 1);
                                  }
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Her noktayı ayrı satıra girin (m/s). '
                      'Boş bırakılan noktalar hesaba dahil edilmez.',
                      style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                    ),
                    const SizedBox(height: 12),
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            mainAxisSpacing: 8,
                            crossAxisSpacing: 8,
                            childAspectRatio: 2.4,
                          ),
                      itemCount: _olcumSayisi,
                      itemBuilder: (ctx, i) => TextFormField(
                        controller: _hizCtrls[i],
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                        ],
                        textAlign: TextAlign.center,
                        decoration: InputDecoration(
                          labelText: 'v${i + 1}',
                          border: const OutlineInputBorder(),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 10,
                          ),
                          suffixText: 'm/s',
                          suffixStyle: const TextStyle(
                            fontSize: 10,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),

            // ── Kişi Tabanlı Taze Hava Debisi (EN 13779 / ASHRAE 62.1)
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ── Başlık + toggle
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Kişi Tabanlı Taze Hava Debisi',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'EN 13779:2007 veya ASHRAE 62.1-2013 standardını seçerek gerekli taze hava debisini hesaplayın.',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: Colors.grey[600],
                                ),
                              ),
                            ],
                          ),
                        ),
                        Switch(
                          value: _kisiTabanliHesap,
                          activeColor: renk,
                          onChanged: (v) =>
                              setState(() => _kisiTabanliHesap = v),
                        ),
                      ],
                    ),

                    if (_kisiTabanliHesap) ...[
                      const SizedBox(height: 14),

                      // ── Standart seçici
                      Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: renk.withOpacity(0.3)),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: GestureDetector(
                                onTap: () => setState(
                                  () => _secilenStandart = 'EN 13779:2007',
                                ),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 10,
                                  ),
                                  decoration: BoxDecoration(
                                    color: _secilenStandart == 'EN 13779:2007'
                                        ? renk
                                        : Colors.transparent,
                                    borderRadius: const BorderRadius.only(
                                      topLeft: Radius.circular(9),
                                      bottomLeft: Radius.circular(9),
                                    ),
                                  ),
                                  child: Text(
                                    'EN 13779:2007',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: _secilenStandart == 'EN 13779:2007'
                                          ? Colors.white
                                          : renk,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              child: GestureDetector(
                                onTap: () => setState(
                                  () => _secilenStandart = 'ASHRAE 62.1-2013',
                                ),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 10,
                                  ),
                                  decoration: BoxDecoration(
                                    color:
                                        _secilenStandart == 'ASHRAE 62.1-2013'
                                        ? renk
                                        : Colors.transparent,
                                    borderRadius: const BorderRadius.only(
                                      topRight: Radius.circular(9),
                                      bottomRight: Radius.circular(9),
                                    ),
                                  ),
                                  child: Text(
                                    'ASHRAE 62.1-2013',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color:
                                          _secilenStandart == 'ASHRAE 62.1-2013'
                                          ? Colors.white
                                          : renk,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),

                      // ── EN 13779:2007 giriş alanları
                      if (_secilenStandart == 'EN 13779:2007') ...[
                        DropdownButtonFormField<String>(
                          value: _secilenMekan,
                          isExpanded: true,
                          decoration: const InputDecoration(
                            labelText: 'Bina Kullanım Tipi (Tablo 12)',
                            border: OutlineInputBorder(),
                            prefixIcon: Icon(Icons.meeting_room_rounded),
                          ),
                          items: _mekanKisiAlanMap.keys
                              .map(
                                (k) => DropdownMenuItem(
                                  value: k,
                                  child: Text(
                                    k,
                                    style: const TextStyle(fontSize: 13),
                                  ),
                                ),
                              )
                              .toList(),
                          onChanged: (v) => setState(() => _secilenMekan = v!),
                        ),
                        const SizedBox(height: 8),
                        if (_secilenMekan != 'Özel Değer')
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: renk.withOpacity(0.06),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: _BilgiSatiri(
                              etiket: 'EN 13779 Tablo 12 varsayılan alanı',
                              deger:
                                  '${_mekanKisiAlanMap[_secilenMekan]!.toStringAsFixed(1)} m²/kişi',
                              renk: renk,
                            ),
                          ),
                        if (_secilenMekan == 'Özel Değer') ...[
                          const SizedBox(height: 8),
                          TextFormField(
                            controller: _ozelKisiAlanCtrl,
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                RegExp(r'[0-9.,]'),
                              ),
                            ],
                            decoration: const InputDecoration(
                              labelText: 'Kişi Başına Alan (m²/kişi)',
                              border: OutlineInputBorder(),
                              prefixIcon: Icon(Icons.person_rounded),
                            ),
                          ),
                        ],
                        const SizedBox(height: 10),
                        DropdownButtonFormField<String>(
                          value: _secilenIDA,
                          isExpanded: true,
                          decoration: const InputDecoration(
                            labelText: 'Hava Kalitesi Kategorisi (IDA)',
                            border: OutlineInputBorder(),
                            prefixIcon: Icon(Icons.air_rounded),
                          ),
                          items: _idaKategoriMap.entries
                              .map(
                                (e) => DropdownMenuItem(
                                  value: e.key,
                                  child: Text(
                                    e.key,
                                    style: const TextStyle(fontSize: 13),
                                  ),
                                ),
                              )
                              .toList(),
                          onChanged: (v) => setState(() => _secilenIDA = v!),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _idaKategoriMap[_secilenIDA]!.aciklama,
                          style: TextStyle(
                            fontSize: 10,
                            color: Colors.grey[600],
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      ],

                      // ── ASHRAE 62.1-2013 giriş alanları
                      if (_secilenStandart == 'ASHRAE 62.1-2013') ...[
                        DropdownButtonFormField<String>(
                          value: _secilenAshrae621,
                          isExpanded: true,
                          decoration: const InputDecoration(
                            labelText: 'Kullanım Kategorisi (Tablo 6.2.2.1)',
                            border: OutlineInputBorder(),
                            prefixIcon: Icon(Icons.category_rounded),
                          ),
                          items: _ashrae621Map.entries
                              .map(
                                (e) => DropdownMenuItem(
                                  value: e.key,
                                  child: Text(
                                    '${e.value.kategori}  ·  ${e.key}',
                                    style: const TextStyle(fontSize: 12),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              )
                              .toList(),
                          onChanged: (v) =>
                              setState(() => _secilenAshrae621 = v!),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: renk.withOpacity(0.06),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Column(
                            children: [
                              _BilgiSatiri(
                                etiket: 'Rp (kişi bazlı)',
                                deger:
                                    '${_ashrae621Map[_secilenAshrae621]!.rp.toStringAsFixed(1)} L/s·kişi'
                                    '  (${(_ashrae621Map[_secilenAshrae621]!.rp * 3.6).toStringAsFixed(1)} m³/h·kişi)',
                                renk: renk,
                              ),
                              const SizedBox(height: 4),
                              _BilgiSatiri(
                                etiket: 'Ra (alan bazlı)',
                                deger:
                                    '${_ashrae621Map[_secilenAshrae621]!.ra.toStringAsFixed(2)} L/s·m²'
                                    '  (${(_ashrae621Map[_secilenAshrae621]!.ra * 3.6).toStringAsFixed(2)} m³/h·m²)',
                                renk: renk,
                              ),
                              if (_ashrae621Map[_secilenAshrae621]!
                                      .defaultDensity >
                                  0) ...[
                                const SizedBox(height: 4),
                                _BilgiSatiri(
                                  etiket: 'Varsayılan yoğunluk',
                                  deger:
                                      '${_ashrae621Map[_secilenAshrae621]!.defaultDensity.toStringAsFixed(0)} kişi/100 m²',
                                  renk: renk,
                                ),
                              ],
                            ],
                          ),
                        ),
                        const SizedBox(height: 10),
                        TextFormField(
                          controller: _bilinenkisiCtrl,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(
                              RegExp(r'[0-9.,]'),
                            ),
                          ],
                          decoration: InputDecoration(
                            labelText: 'Bilinen Kişi Sayısı (Pz)  — Opsiyonel',
                            border: const OutlineInputBorder(),
                            prefixIcon: const Icon(Icons.people_rounded),
                            helperText:
                                _ashrae621Map[_secilenAshrae621]!
                                        .defaultDensity >
                                    0
                                ? 'Boş bırakılırsa varsayılan yoğunluk (Tablo 6.2.2.1) kullanılır'
                                : 'Bu kategori için tablo yoğunluğu tanımsız — lütfen girin',
                          ),
                        ),
                        const SizedBox(height: 10),
                        DropdownButtonFormField<String>(
                          value: _secilenEz,
                          isExpanded: true,
                          decoration: const InputDecoration(
                            labelText:
                                'Hava Dağılım Etkinliği Ez (Tablo 6.2.2.2)',
                            border: OutlineInputBorder(),
                            prefixIcon: Icon(
                              Icons.settings_input_antenna_rounded,
                            ),
                          ),
                          items: _ezMap.keys
                              .map(
                                (k) => DropdownMenuItem(
                                  value: k,
                                  child: Text(
                                    k,
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                ),
                              )
                              .toList(),
                          onChanged: (v) => setState(() => _secilenEz = v!),
                        ),
                      ],

                      // ── Ortak: oda taban alanı girişi
                      const SizedBox(height: 10),
                      TextFormField(
                        controller: _odaAlanCtrl,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                        ],
                        decoration: const InputDecoration(
                          labelText: 'Oda / Alan Taban Alanı (m²)',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.square_foot_rounded),
                          helperText:
                              'Net iç taban alanı — Az boş bırakılabilir',
                          suffixText: 'm²',
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),

            // ── İstened debi (opsiyonel)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'İstenen Debi (Opsiyonel)',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Tasarım debisini girerek ölçülen debinin yeterli olup olmadığını da kontrol edebilirsiniz.',
                      style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _istenenDebiBCtrl,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                      ],
                      decoration: const InputDecoration(
                        labelText: 'İstenen Tasarım Debisi (m³/h)',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.water_rounded),
                        helperText: 'Ör: 2000  (Boş bırakılabilir)',
                      ),
                    ),
                    if (!_egzozModu) ...[
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _odaHacimCtrl,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                        ],
                        decoration: const InputDecoration(
                          labelText: 'Korunan Alan Hacmi (m³)  — Opsiyonel',
                          helperText:
                              'ACH = Debi (m³/h) ÷ Hacim (m³).  Boş bırakılabilir.',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.home_rounded),
                          suffixText: 'm³',
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // ── Hesapla / Sıfırla
            Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: _hesapla,
                    icon: const Icon(Icons.calculate_rounded),
                    label: const Text('Hesapla'),
                    style: FilledButton.styleFrom(
                      backgroundColor: renk,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                OutlinedButton.icon(
                  onPressed: _sifirla,
                  icon: const Icon(Icons.refresh_rounded),
                  label: const Text('Sıfırla'),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      vertical: 14,
                      horizontal: 16,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ],
            ),

            // ── Sonuçlar
            if (_ortHiz != null) ...[
              const SizedBox(height: 20),
              _HavalandirmaSonucKarti(
                ortHiz: _ortHiz!,
                alan: _kesitAlani!,
                debi: _debi!,
                minHiz: _minGerekliHiz!,
                hizYeterli: _hizYeterli,
                debiYeterli: _debiYeterli,
                istenenDebi: double.tryParse(
                  _istenenDebiBCtrl.text.replaceAll(',', '.'),
                ),
                renk: renk,
                egzozModu: _egzozModu,
                ach: _ach,
                achYeterli: _achYeterli,
                minACH: _minACHMap[_secilenUygulama] ?? 0.0,
                hesaplananKisi: _hesaplananKisi,
                gerekliDebiKisi: _gerekliDebiKisi,
                debiKisiYeterli: _debiKisiYeterli,
                secilenMekan: _secilenMekan,
                secilenIDA: _secilenIDA,
                idaM3hKisi:
                    (_kisiTabanliHesap && _secilenStandart == 'EN 13779:2007')
                    ? _idaKategoriMap[_secilenIDA]!.m3hKisi
                    : null,
                ashraePz: _ashraePz,
                ashraeVbz: _ashraeVbz,
                ashraeVoz: _ashraeVoz,
                ashraeYeterli: _ashraeYeterli,
                secilenAshrae621: _secilenAshrae621,
                secilenEz: _secilenEz,
                ezDegeri: _ezMap[_secilenEz] ?? 1.0,
              ),
            ],

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

// ── Yardımcı veri sınıfı
class _UygulamaTuru {
  final double minHiz;
  final String aciklama;
  const _UygulamaTuru({required this.minHiz, required this.aciklama});
}

// ── Seçim butonu (dairesel / dikdörtgen)
class _SecimButonu extends StatelessWidget {
  const _SecimButonu({
    required this.etiket,
    required this.ikon,
    required this.secili,
    required this.renk,
    required this.onTap,
  });
  final String etiket;
  final IconData ikon;
  final bool secili;
  final Color renk;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
        decoration: BoxDecoration(
          color: secili ? renk.withOpacity(0.12) : Colors.grey.shade50,
          border: Border.all(
            color: secili ? renk : Colors.grey.shade300,
            width: secili ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(ikon, size: 18, color: secili ? renk : Colors.grey),
            const SizedBox(width: 6),
            Text(
              etiket,
              style: TextStyle(
                fontSize: 13,
                fontWeight: secili ? FontWeight.w700 : FontWeight.w400,
                color: secili ? renk : Colors.grey[700],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Mini +/- butonu
class _MiniButon extends StatelessWidget {
  const _MiniButon({
    required this.ikon,
    required this.aktif,
    required this.onTap,
  });
  final IconData ikon;
  final bool aktif;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: aktif ? onTap : null,
      child: Container(
        padding: const EdgeInsets.all(6),
        child: Icon(
          ikon,
          size: 18,
          color: aktif ? Colors.black87 : Colors.grey.shade300,
        ),
      ),
    );
  }
}

// ── Sonuç kartı
class _HavalandirmaSonucKarti extends StatelessWidget {
  const _HavalandirmaSonucKarti({
    required this.ortHiz,
    required this.alan,
    required this.debi,
    required this.minHiz,
    required this.hizYeterli,
    required this.debiYeterli,
    required this.istenenDebi,
    required this.renk,
    this.egzozModu = true,
    this.ach,
    this.achYeterli,
    this.minACH = 0.0,
    this.hesaplananKisi,
    this.gerekliDebiKisi,
    this.debiKisiYeterli,
    this.secilenMekan,
    this.secilenIDA,
    this.idaM3hKisi,
    // ASHRAE 62.1
    this.ashraePz,
    this.ashraeVbz,
    this.ashraeVoz,
    this.ashraeYeterli,
    this.secilenAshrae621,
    this.secilenEz,
    this.ezDegeri,
  });
  final double ortHiz;
  final double alan;
  final double debi;
  final double minHiz;
  final bool? hizYeterli;
  final bool? debiYeterli;
  final double? istenenDebi;
  final Color renk;
  final bool egzozModu;
  final double? ach;
  final bool? achYeterli;
  final double minACH;
  // EN 13779 Tablo 12
  final double? hesaplananKisi;
  final double? gerekliDebiKisi;
  final bool? debiKisiYeterli;
  final String? secilenMekan;
  final String? secilenIDA;
  final double? idaM3hKisi;
  // ASHRAE 62.1-2013
  final double? ashraePz;
  final double? ashraeVbz;
  final double? ashraeVoz;
  final bool? ashraeYeterli;
  final String? secilenAshrae621;
  final String? secilenEz;
  final double? ezDegeri;

  @override
  Widget build(BuildContext context) {
    final hizRenk = hizYeterli == null
        ? Colors.grey
        : (hizYeterli! ? kGreen : kRed);
    final hizEtiket = hizYeterli == null
        ? '–'
        : (hizYeterli! ? 'YETERLİ ✓' : 'YETERSİZ ✗');

    final debiRenk = debiYeterli == null
        ? Colors.grey
        : (debiYeterli! ? kGreen : kRed);
    final debiEtiket = debiYeterli == null
        ? '–'
        : (debiYeterli! ? 'YETERLİ ✓' : 'YETERSİZ ✗');

    // Üfleme modu: supply velocity range check (EN 13779: 3–8 m/s)
    final supplyHizOk = ortHiz >= 3.0 && ortHiz <= 8.0;
    final supplyRenk = ortHiz < 3.0
        ? const Color(0xFFD97706) // turuncu: çok düşük
        : ortHiz > 8.0
        ? kRed // kırmızı: gürültü riski
        : kGreen; // yeşil: uygun aralık

    final sinirRenk =
        (hizYeterli == false ||
            debiYeterli == false ||
            achYeterli == false ||
            debiKisiYeterli == false ||
            ashraeYeterli == false ||
            (!egzozModu && !supplyHizOk))
        ? kRed.withOpacity(0.5)
        : kGreen.withOpacity(0.5);

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: sinirRenk, width: 1.5),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.analytics_rounded, color: renk, size: 20),
                const SizedBox(width: 8),
                const Text(
                  'Hesaplama Sonuçları',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                ),
              ],
            ),
            const Divider(height: 20),

            // Ortalama hız
            _SonucSatiri(
              etiket: 'Ortalama Hava Hızı',
              deger: '${ortHiz.toStringAsFixed(2)} m/s',
              ikon: Icons.speed_rounded,
              renk: renk,
            ),

            // Kesit alanı
            _SonucSatiri(
              etiket: 'Kanal Kesit Alanı',
              deger:
                  '${(alan * 10000).toStringAsFixed(2)} cm²  '
                  '(${alan.toStringAsFixed(4)} m²)',
              ikon: Icons.square_foot_rounded,
              renk: renk,
            ),

            // Debi
            _SonucSatiri(
              etiket: 'Hesaplanan Debi (Q)',
              deger:
                  '${debi.toStringAsFixed(0)} m³/h  '
                  '(${(debi / 3600).toStringAsFixed(3)} m³/s)',
              ikon: Icons.air_rounded,
              renk: renk,
            ),

            // ── EGZOZ MODU: min transport hız kontrolü
            if (egzozModu && minHiz > 0) ...[
              const Divider(height: 20),
              _SonucSatiri(
                etiket: 'Min. Gerekli Hız / Ölçülen',
                deger:
                    '${minHiz.toStringAsFixed(1)} m/s  →  '
                    '${ortHiz.toStringAsFixed(2)} m/s',
                ikon: Icons.compare_arrows_rounded,
                renk: hizRenk,
              ),
              const SizedBox(height: 8),
              _YeterlilikBanti(
                baslik: 'Hız Yeterliliği (Egzoz)',
                etiket: hizEtiket,
                renk: hizRenk,
                detay: hizYeterli == null
                    ? null
                    : hizYeterli!
                    ? 'Ölçülen hız minimum transport hızını karşılıyor.'
                    : 'Ölçülen hız yetersiz! Aspiratör kapasitesi '
                          'artırılmalı veya kanal boyutu küçültülmeli.',
              ),
            ],

            // ── ÜFLEME MODU: supply velocity range check
            if (!egzozModu) ...[
              const Divider(height: 20),
              _SonucSatiri(
                etiket: 'Üfleme Kanalı Hızı (EN 13779)',
                deger: '${ortHiz.toStringAsFixed(2)} m/s',
                ikon: Icons.north_rounded,
                renk: supplyRenk,
              ),
              const SizedBox(height: 8),
              _YeterlilikBanti(
                baslik: 'Kanal Hız Uygunluğu  (3–8 m/s)',
                etiket: supplyHizOk ? 'UYGUN ✓' : 'DİKKAT ⚠',
                renk: supplyRenk,
                detay: supplyHizOk
                    ? 'Hız EN 13779 tavsiye aralığında. '
                          'Ana kanal: 5–8 m/s · Tali kanal: 3–6 m/s.'
                    : ortHiz < 3.0
                    ? 'Hız 3 m/s altında — hava dağılımı yetersiz kalabilir. '
                          'Kanal boyutu küçültülmeli veya fan debisi artırılmalı.'
                    : 'Hız 8 m/s üzerinde — gürültü ve türbülans riski. '
                          'Kanal boyutu büyütülmeli veya fan hızı düşürülmeli.',
              ),
            ],

            // ── Debi yeterliliği (her iki mod)
            if (istenenDebi != null) ...[
              const Divider(height: 20),
              _SonucSatiri(
                etiket: 'İstenen Debi / Ölçülen',
                deger:
                    '${istenenDebi!.toStringAsFixed(0)} m³/h  →  '
                    '${debi.toStringAsFixed(0)} m³/h',
                ikon: Icons.compare_arrows_rounded,
                renk: debiRenk,
              ),
              const SizedBox(height: 8),
              _YeterlilikBanti(
                baslik: 'Debi Yeterliliği',
                etiket: debiEtiket,
                renk: debiRenk,
                detay: debiYeterli == null
                    ? null
                    : debiYeterli!
                    ? 'Ölçülen debi tasarım debisini karşılıyor.'
                    : egzozModu
                    ? 'Ölçülen debi tasarım debisinin altında! '
                          'Aspiratör kapasitesi veya kanal boyutu gözden geçirilmeli.'
                    : 'Ölçülen debi tasarım debisinin altında! '
                          'Ventilatör kapasitesi artırılmalı veya kanal boyutu kontrol edilmeli.',
              ),
            ],

            // ── ACH kontrolü (üfleme modu, oda hacmi girilmişse)
            if (!egzozModu && ach != null) ...[
              const Divider(height: 20),
              _SonucSatiri(
                etiket: 'Oda Hava Değişim Sayısı (ACH)',
                deger: '${ach!.toStringAsFixed(1)} değişim/saat',
                ikon: Icons.recycling_rounded,
                renk: achYeterli == null ? renk : (achYeterli! ? kGreen : kRed),
              ),
              if (minACH > 0) ...[
                _SonucSatiri(
                  etiket: 'Min. Gerekli ACH / Hesaplanan',
                  deger:
                      '${minACH.toStringAsFixed(1)}  →  ${ach!.toStringAsFixed(1)}',
                  ikon: Icons.compare_arrows_rounded,
                  renk: achYeterli == null
                      ? renk
                      : (achYeterli! ? kGreen : kRed),
                ),
                const SizedBox(height: 8),
                _YeterlilikBanti(
                  baslik: 'Hava Değişim Yeterliliği',
                  etiket: achYeterli! ? 'YETERLİ ✓' : 'YETERSİZ ✗',
                  renk: achYeterli! ? kGreen : kRed,
                  detay: achYeterli!
                      ? 'Saatlik hava değişim sayısı standart değerini karşılıyor.'
                      : 'ACH yetersiz! Ventilatör kapasitesi artırılmalı '
                            'veya ek hava girişi sağlanmalı. '
                            'Gerekli: min ${minACH.toStringAsFixed(0)} değişim/saat.',
                ),
              ],
            ],

            // ── EN 13779 Tablo 12 — Kişi Tabanlı Debi Kontrolü
            if (hesaplananKisi != null && gerekliDebiKisi != null) ...[
              const Divider(height: 20),
              Row(
                children: [
                  Icon(Icons.people_rounded, color: renk, size: 16),
                  const SizedBox(width: 8),
                  const Expanded(
                    child: Text(
                      'Kişi Tabanlı Debi Analizi (EN 13779 Tablo 12)',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              _SonucSatiri(
                etiket: 'Oda Kullanım Tipi',
                deger: secilenMekan ?? '',
                ikon: Icons.meeting_room_rounded,
                renk: renk,
              ),
              _SonucSatiri(
                etiket: 'Hava Kalitesi Kategorisi',
                deger:
                    '${secilenIDA ?? ''}  (${idaM3hKisi?.toStringAsFixed(0) ?? '?'} m³/h·kişi)',
                ikon: Icons.air_rounded,
                renk: renk,
              ),
              _SonucSatiri(
                etiket: 'Tahmini Kişi Sayısı (Tablo 12)',
                deger: '${hesaplananKisi!.toStringAsFixed(1)} kişi',
                ikon: Icons.person_rounded,
                renk: renk,
              ),
              _SonucSatiri(
                etiket: 'Gerekli Taze Hava Debisi / Ölçülen',
                deger:
                    '${gerekliDebiKisi!.toStringAsFixed(0)} m³/h  →  '
                    '${debi.toStringAsFixed(0)} m³/h',
                ikon: Icons.compare_arrows_rounded,
                renk: debiKisiYeterli == null
                    ? Colors.grey
                    : (debiKisiYeterli! ? kGreen : kRed),
              ),
              const SizedBox(height: 8),
              _YeterlilikBanti(
                baslik: 'Taze Hava Debisi Yeterliliği  (EN 13779)',
                etiket: debiKisiYeterli == null
                    ? '–'
                    : (debiKisiYeterli! ? 'YETERLİ ✓' : 'YETERSİZ ✗'),
                renk: debiKisiYeterli == null
                    ? Colors.grey
                    : (debiKisiYeterli! ? kGreen : kRed),
                detay: debiKisiYeterli == null
                    ? null
                    : debiKisiYeterli!
                    ? 'Sistemin taze hava kapasitesi EN 13779 kişi tabanlı '
                          'gereksinimi karşılıyor.'
                    : 'Taze hava debisi yetersiz! Kapasite artırılmalı '
                          'veya HVAC tasarımı gözden geçirilmeli. '
                          'Gerekli: min ${gerekliDebiKisi!.toStringAsFixed(0)} m³/h.',
              ),
            ],

            // ── ASHRAE 62.1-2013 Tablo 6.2.2.1 — Vbz / Voz
            if (ashraeVbz != null && ashraeVoz != null) ...[
              const Divider(height: 20),
              Row(
                children: [
                  Icon(Icons.verified_rounded, color: renk, size: 16),
                  const SizedBox(width: 8),
                  const Expanded(
                    child: Text(
                      'ASHRAE 62.1-2013 — Nefes Alma Bölgesi Debisi',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              if (secilenAshrae621 != null)
                _SonucSatiri(
                  etiket: 'Kullanım Kategorisi',
                  deger: secilenAshrae621!,
                  ikon: Icons.category_rounded,
                  renk: renk,
                ),
              if (ashraePz != null)
                _SonucSatiri(
                  etiket: 'Kişi Sayısı (Pz)',
                  deger: '${ashraePz!.toStringAsFixed(1)} kişi',
                  ikon: Icons.people_rounded,
                  renk: renk,
                ),
              _SonucSatiri(
                etiket: 'Vbz (Nefes Alma Bölgesi Debisi)',
                deger:
                    '${ashraeVbz!.toStringAsFixed(0)} m³/h  '
                    '(${(ashraeVbz! / 3.6).toStringAsFixed(1)} L/s)',
                ikon: Icons.air_rounded,
                renk: renk,
              ),
              if (secilenEz != null)
                _SonucSatiri(
                  etiket: 'Ez (Hava Dağılım Etkinliği)',
                  deger:
                      '${ezDegeri?.toStringAsFixed(1) ?? "1.0"}  —  '
                      '${secilenEz!.split('(').first.trim()}',
                  ikon: Icons.settings_input_antenna_rounded,
                  renk: renk,
                ),
              _SonucSatiri(
                etiket: 'Voz = Vbz / Ez  →  Ölçülen',
                deger:
                    '${ashraeVoz!.toStringAsFixed(0)} m³/h  →  '
                    '${debi.toStringAsFixed(0)} m³/h',
                ikon: Icons.compare_arrows_rounded,
                renk: ashraeYeterli == null
                    ? Colors.grey
                    : (ashraeYeterli! ? kGreen : kRed),
              ),
              const SizedBox(height: 8),
              _YeterlilikBanti(
                baslik: 'Taze Hava Debisi Yeterliliği  (ASHRAE 62.1)',
                etiket: ashraeYeterli == null
                    ? '–'
                    : (ashraeYeterli! ? 'YETERLİ ✓' : 'YETERSİZ ✗'),
                renk: ashraeYeterli == null
                    ? Colors.grey
                    : (ashraeYeterli! ? kGreen : kRed),
                detay: ashraeYeterli == null
                    ? null
                    : ashraeYeterli!
                    ? 'Sistem debisi ASHRAE 62.1 zon taze hava gereksinimini '
                          '(Voz = ${ashraeVoz!.toStringAsFixed(0)} m³/h) karşılıyor.'
                    : 'Sistem debisi yetersiz. ASHRAE 62.1 Voz = '
                          '${ashraeVoz!.toStringAsFixed(0)} m³/h gerektirir. '
                          'Fan kapasitesi artırılmalı veya tasarım gözden geçirilmeli.',
              ),
            ],

            // Hesaplama notu
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Text(
                egzozModu
                    ? 'Not: Q = V̄ × A formülü. Minimum transport hızları ACGIH Industrial Ventilation ve EN 13779 standardına göre belirlenmiştir.'
                    : 'Not: Q = V̄ × A. ASHRAE 62.1: Vbz = Rp·Pz + Ra·Az, Voz = Vbz/Ez. '
                          'ACH = Q/V_oda. EN 13779 ve ASHRAE 62.1-2013 esas alınmıştır.',
                style: const TextStyle(
                  fontSize: 10,
                  color: Colors.grey,
                  height: 1.5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SonucSatiri extends StatelessWidget {
  const _SonucSatiri({
    required this.etiket,
    required this.deger,
    required this.ikon,
    required this.renk,
  });
  final String etiket;
  final String deger;
  final IconData ikon;
  final Color renk;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(ikon, size: 16, color: renk),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              etiket,
              style: const TextStyle(fontSize: 12, color: Colors.black54),
            ),
          ),
          Text(
            deger,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: renk,
            ),
          ),
        ],
      ),
    );
  }
}

class _YeterlilikBanti extends StatelessWidget {
  const _YeterlilikBanti({
    required this.baslik,
    required this.etiket,
    required this.renk,
    this.detay,
  });
  final String baslik;
  final String etiket;
  final Color renk;
  final String? detay;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: renk.withOpacity(0.08),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: renk.withOpacity(0.3), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                baslik,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: renk,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  etiket,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          if (detay != null) ...[
            const SizedBox(height: 6),
            Text(
              detay!,
              style: TextStyle(
                fontSize: 11,
                color: Colors.grey[700],
                height: 1.4,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _BilgiSatiri extends StatelessWidget {
  const _BilgiSatiri({
    required this.etiket,
    required this.deger,
    required this.renk,
  });
  final String etiket;
  final String deger;
  final Color renk;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          etiket,
          style: const TextStyle(fontSize: 12, color: Colors.black54),
        ),
        const Spacer(),
        Text(
          deger,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: renk,
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Davlumbaz Söndürme Sistemi Kontrolü
// NFPA 17A:2021 (Wet Chemical), NFPA 12:2022 (CO₂), NFPA 96:2021
// ─────────────────────────────────────────────────────────────

class _DavlumbazSondurmeKarti extends StatefulWidget {
  const _DavlumbazSondurmeKarti();

  @override
  State<_DavlumbazSondurmeKarti> createState() =>
      _DavlumbazSondurmeKartiState();
}

class _DavlumbazSondurmeKartiState extends State<_DavlumbazSondurmeKarti> {
  // ── Ekipman tipleri: ad → hesap parametreleri
  static const Map<String, _EkipmanTipi> _ekipmanTipleri = {
    'Fritöz / Derin Yağ Vat': _EkipmanTipi(
      tehlike: 'Yüksek',
      tehlikeRenk: kRed,
      nozulPerUnit: 1,
      yasAjanLPerNozul: 2.0,
      co2KgPerUnit: 4.5,
      emoji: '🍟',
      nozulTipi: 'F / LPF',
      akisKatsayisi: 2,
      aciklama:
          'NFPA 17A — Her kızartma vatı için 1 nozul (F veya LPF). '
          'Akış katsayısı = 2. '
          'Ateşleme sıcaklığı ≈ 310 °C olan bitkisel yağ; '
          'otomatik söndürme zorunludur. En yüksek tehlike sınıfı.',
    ),
    'Wok Ocağı': _EkipmanTipi(
      tehlike: 'Yüksek',
      tehlikeRenk: kRed,
      nozulPerUnit: 1,
      yasAjanLPerNozul: 1.75,
      co2KgPerUnit: 4.0,
      emoji: '🥘',
      nozulTipi: 'GRW',
      akisKatsayisi: 1,
      aciklama:
          'NFPA 17A — Her wok gözü için 1 nozul (GRW — Gas Radiant Wok). '
          'Akış katsayısı = 1. '
          'Yüksek alev, sıçrayan yağ ve davlumbaz filtresine birikme riski.',
    ),
    'Char Broiler / Mangal Izgara': _EkipmanTipi(
      tehlike: 'Yüksek',
      tehlikeRenk: kRed,
      nozulPerUnit: 1,
      yasAjanLPerNozul: 2.0,
      co2KgPerUnit: 5.0,
      emoji: '🥩',
      nozulTipi: 'GRW',
      akisKatsayisi: 1,
      aciklama:
          'NFPA 17A / NFPA 96 — Her birim için 1 nozul (GRW). '
          'Akış katsayısı = 1. '
          'Yüksek ısı + damlayan yağ = yüksek tehlike; '
          'aynı zamanda duman ve is yoğun olduğundan filtre temizliği kritik.',
    ),
    'Izgara / Griddle (Düz Yüzey)': _EkipmanTipi(
      tehlike: 'Orta-Yüksek',
      tehlikeRenk: kAmber,
      nozulPerUnit: 1,
      yasAjanLPerNozul: 1.5,
      co2KgPerUnit: 3.5,
      emoji: '🍳',
      nozulTipi: 'GRW',
      akisKatsayisi: 1,
      aciklama:
          'NFPA 17A — Her birim için 1 nozul (GRW — Gas Radiant Wok / Plate). '
          'Akış katsayısı = 1. '
          'Maks. 0,6 m² pişirme yüzeyi başına 1 nozul. '
          'Orta-yüksek tehlike; düzenli yağ temizliği zorunludur.',
    ),
    'Sote Tava / Devirmeli Tava': _EkipmanTipi(
      tehlike: 'Orta',
      tehlikeRenk: kAmber,
      nozulPerUnit: 1,
      yasAjanLPerNozul: 1.25,
      co2KgPerUnit: 3.0,
      emoji: '🍲',
      nozulTipi: 'R / LPR',
      akisKatsayisi: 1,
      aciklama:
          'NFPA 17A — Her birim için 1 nozul (R veya LPR — Range Nozzle). '
          'Akış katsayısı = 1. '
          'Orta tehlike sınıfı; yağ sıçraması mevcut ama fritöze kıyasla düşük hacim.',
    ),
    'Aralık Ocak — Tekli (1 Göz)': _EkipmanTipi(
      tehlike: 'Orta',
      tehlikeRenk: kAmber,
      nozulPerUnit: 1,
      yasAjanLPerNozul: 1.0,
      co2KgPerUnit: 2.5,
      burnerCount: 1,
      nozulTipi: 'R / LPR',
      akisKatsayisi: 1,
      aciklama:
          'NFPA 17A — Tek gözlü gazlı/elektrikli ocak için 1 nozul (R veya LPR). '
          'Akış katsayısı = 1. '
          'Orta tehlike; pişirme sırasında yağ damlama/tutuşma riski.',
    ),
    'Aralık Ocak — İkili (2 Göz)': _EkipmanTipi(
      tehlike: 'Orta',
      tehlikeRenk: kAmber,
      nozulPerUnit: 1,
      yasAjanLPerNozul: 1.25,
      co2KgPerUnit: 3.0,
      burnerCount: 2,
      nozulTipi: 'R / LPR',
      akisKatsayisi: 1,
      aciklama:
          'NFPA 17A — İkili gözlü ocak için 1 nozul (R veya LPR). '
          'Akış katsayısı = 1. '
          'Orta tehlike; iki göz aynı anda çalışırken risk artar.',
    ),
    'Aralık Ocak — Dörtlü (4 Göz)': _EkipmanTipi(
      tehlike: 'Orta',
      tehlikeRenk: kAmber,
      nozulPerUnit: 1,
      yasAjanLPerNozul: 1.5,
      co2KgPerUnit: 3.5,
      burnerCount: 4,
      nozulTipi: 'R / LPR',
      akisKatsayisi: 1,
      aciklama:
          'NFPA 17A — Dört gözlü aralık ocak için 1 nozul (R veya LPR). '
          'Akış katsayısı = 1. '
          'Geniş pişirme yüzeyi; ajan miktarı diğer varyantlara göre daha yüksek.',
    ),
    'Konveksiyon Fırın': _EkipmanTipi(
      tehlike: 'Düşük',
      tehlikeRenk: kGreen,
      nozulPerUnit: 1,
      yasAjanLPerNozul: 1.0,
      co2KgPerUnit: 2.0,
      emoji: '🫕',
      nozulTipi: 'ADP',
      akisKatsayisi: 1,
      aciklama:
          'NFPA 17A — Her ünite için 1 nozul (ADP — Appliance Duct Plenum). '
          'Akış katsayısı = 1. '
          'Düşük tehlike; yağ miktarı az, kapılı sistem yangını sınırlandırır.',
    ),
    'Benmari / Isıtıcı Tabla': _EkipmanTipi(
      tehlike: 'Düşük',
      tehlikeRenk: kGreen,
      nozulPerUnit: 1, // 2 birimde 1 nozul — hesapta ceil(n/2)
      yasAjanLPerNozul: 0.75,
      co2KgPerUnit: 1.5,
      emoji: '♨️',
      nozulTipi: 'ADP',
      akisKatsayisi: 1,
      aciklama:
          'NFPA 17A — 2 birim başına 1 nozul (ADP). '
          'Akış katsayısı = 1. '
          'Düşük tehlike; yağ miktarı ihmal edilebilir düzeyde.',
    ),
    'Buhar Ocağı / Combi Fırın': _EkipmanTipi(
      tehlike: 'Düşük',
      tehlikeRenk: kGreen,
      nozulPerUnit: 1,
      yasAjanLPerNozul: 1.0,
      co2KgPerUnit: 2.0,
      emoji: '💨',
      nozulTipi: 'ADP',
      akisKatsayisi: 1,
      aciklama:
          'NFPA 17A — Her ünite için 1 nozul (ADP). '
          'Akış katsayısı = 1. '
          'Buhar ortamı yağ tutuşma riskini düşürür; düşük tehlike sınıfı.',
    ),
  };

  // ── State
  String _sistemTipi = 'Yaş Kimyasal (Wet Chemical)';
  static const _sistemSecenekleri = [
    'Yaş Kimyasal (Wet Chemical)',
    'CO₂ Sistemi',
    'Kuru Kimyasal (K-tipi / ABC)',
  ];

  final _lCtrl = TextEditingController(); // davlumbaz uzunluğu cm
  final _wCtrl = TextEditingController(); // davlumbaz genişliği cm
  final _hCtrl =
      TextEditingController(); // davlumbaz yüksekliği (pişirme yüzeyinden) cm

  final _mevcutAjanCtrl = TextEditingController(); // mevcut ajan L veya kg
  final _mevcutNozulCtrl = TextEditingController(); // mevcut nozul adedi
  final _sistemKapasiteCtrl =
      TextEditingController(); // max akış birimi kapasitesi

  // Ekipman sayıları
  late final Map<String, int> _ekipmanSayilari = {
    for (final k in _ekipmanTipleri.keys) k: 0,
  };

  // Sonuçlar
  int? _gerekliNozul;
  int? _hoodNozul;
  int? _ekipmanNozul;
  double? _gerekliAjan;
  int? _toplamAkis; // toplam akış birimi
  bool? _ajanYeterli;
  bool? _nozulYeterli;
  bool? _akisYeterli; // sistem kapasitesi yeterliliği

  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _lCtrl.dispose();
    _wCtrl.dispose();
    _hCtrl.dispose();
    _mevcutAjanCtrl.dispose();
    _mevcutNozulCtrl.dispose();
    _sistemKapasiteCtrl.dispose();
    super.dispose();
  }

  bool get _isYasVeyaKuru =>
      _sistemTipi == 'Yaş Kimyasal (Wet Chemical)' ||
      _sistemTipi == 'Kuru Kimyasal (K-tipi / ABC)';

  String get _ajanBirimi => _isYasVeyaKuru ? 'L' : 'kg';

  void _hesapla() {
    if (!_formKey.currentState!.validate()) return;

    final L = double.parse(_lCtrl.text.replaceAll(',', '.')) / 100.0; // cm→m
    final W = double.parse(_wCtrl.text.replaceAll(',', '.')) / 100.0;
    final H = double.parse(_hCtrl.text.replaceAll(',', '.')); // cm

    // ── 1. Hood alan yöntemi (minimum nozul)
    double nozulKapsama; // m² per nozzle
    if (H <= 60) {
      nozulKapsama = 0.46;
    } else if (H <= 90) {
      nozulKapsama = 0.37;
    } else if (H <= 120) {
      nozulKapsama = 0.28;
    } else {
      nozulKapsama = 0.20;
    }
    final hoodNozul = (L * W / nozulKapsama).ceil();

    // ── 2. Ekipman yöntemi
    int ekipmanNozulToplam = 0;
    double ekipmanAjanToplam = 0.0;

    for (final entry in _ekipmanSayilari.entries) {
      final sayi = entry.value;
      if (sayi == 0) continue;
      final tip = _ekipmanTipleri[entry.key]!;

      final int nozul;
      if (entry.key == 'Benmari / Isıtıcı Tabla') {
        nozul = (sayi / 2.0).ceil();
      } else {
        nozul = sayi * tip.nozulPerUnit;
      }
      ekipmanNozulToplam += nozul;

      if (_isYasVeyaKuru) {
        ekipmanAjanToplam += nozul * tip.yasAjanLPerNozul;
      } else {
        ekipmanAjanToplam += sayi * tip.co2KgPerUnit;
      }
    }

    // ── 3. Gerekli nozul = max(hood yöntemi, ekipman yöntemi)
    final gerekliNozul = math.max(hoodNozul, ekipmanNozulToplam);

    // ── 4. Gerekli ajan
    double gerekliAjan;
    if (ekipmanNozulToplam > 0) {
      // Ekipman tabanlı hesap daha hassas
      gerekliAjan = ekipmanAjanToplam;
      // Eğer hood metodu daha fazla nozul gerektiriyorsa fark için ek ajan
      if (hoodNozul > ekipmanNozulToplam) {
        final fark = hoodNozul - ekipmanNozulToplam;
        gerekliAjan += fark * (_isYasVeyaKuru ? 1.5 : 3.0);
      }
    } else {
      // Yalnızca hood boyutuna dayalı
      gerekliAjan = gerekliNozul * (_isYasVeyaKuru ? 1.5 : 3.0);
    }

    // ── 5. Toplam akış birimi hesabı (NFPA 17A / Ansul R-102)
    int ekipmanAkisToplam = 0;
    for (final entry in _ekipmanSayilari.entries) {
      final sayi = entry.value;
      if (sayi == 0) continue;
      final tip = _ekipmanTipleri[entry.key]!;
      final int nozul = entry.key == 'Benmari / Isıtıcı Tabla'
          ? (sayi / 2.0).ceil()
          : sayi * tip.nozulPerUnit;
      ekipmanAkisToplam += nozul * tip.akisKatsayisi;
    }
    // Hood boyutundan gelen ADP nozullerinin akış katkısı (katsayı: 1)
    final hoodOnly = math.max(hoodNozul - ekipmanNozulToplam, 0);
    final toplamAkis = ekipmanAkisToplam + hoodOnly;

    // ── 6. Yeterlilik kontrolü
    final mevcutAjanVal = double.tryParse(
      _mevcutAjanCtrl.text.replaceAll(',', '.'),
    );
    final mevcutNozulVal = int.tryParse(_mevcutNozulCtrl.text.trim());
    final sistemKapasite = int.tryParse(_sistemKapasiteCtrl.text.trim());

    setState(() {
      _hoodNozul = hoodNozul;
      _ekipmanNozul = ekipmanNozulToplam;
      _gerekliNozul = gerekliNozul;
      _gerekliAjan = gerekliAjan;
      _toplamAkis = toplamAkis;
      _ajanYeterli = mevcutAjanVal == null
          ? null
          : mevcutAjanVal >= gerekliAjan;
      _nozulYeterli = mevcutNozulVal == null
          ? null
          : mevcutNozulVal >= gerekliNozul;
      _akisYeterli = sistemKapasite == null
          ? null
          : toplamAkis <= sistemKapasite;
    });
  }

  void _sifirla() {
    setState(() {
      _lCtrl.clear();
      _wCtrl.clear();
      _hCtrl.clear();
      _mevcutAjanCtrl.clear();
      _mevcutNozulCtrl.clear();
      _sistemKapasiteCtrl.clear();
      for (final k in _ekipmanSayilari.keys) {
        _ekipmanSayilari[k] = 0;
      }
      _gerekliNozul = null;
      _hoodNozul = null;
      _ekipmanNozul = null;
      _gerekliAjan = null;
      _toplamAkis = null;
      _ajanYeterli = null;
      _nozulYeterli = null;
      _akisYeterli = null;
    });
  }

  String? _pozitifDogrula(String? v) {
    if (v == null || v.trim().isEmpty) return 'Zorunlu alan';
    final d = double.tryParse(v.replaceAll(',', '.'));
    if (d == null || d <= 0) return '0\'dan büyük değer girin';
    return null;
  }

  static const _kirmizi = Color(0xFFDC2626);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Başlık
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _HesapUyariBandi(),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: _kirmizi.withOpacity(0.12),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(
                            Icons.local_fire_department_rounded,
                            color: _kirmizi,
                            size: 24,
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Davlumbaz Söndürme Kontrolü',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Text(
                                'NFPA 17A / NFPA 96 — Nozul & ajan yeterliliği',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),

            // ── Sistem tipi
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Söndürme Sistemi Tipi',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 10),
                    DropdownButtonFormField<String>(
                      value: _sistemTipi,
                      isExpanded: true,
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.fire_extinguisher_rounded),
                      ),
                      items: _sistemSecenekleri
                          .map(
                            (s) => DropdownMenuItem(
                              value: s,
                              child: Text(
                                s,
                                style: const TextStyle(fontSize: 13),
                              ),
                            ),
                          )
                          .toList(),
                      onChanged: (v) => setState(() => _sistemTipi = v!),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: _kirmizi.withOpacity(0.05),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: _kirmizi.withOpacity(0.2)),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.info_outline_rounded,
                            size: 14,
                            color: _kirmizi,
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              _sistemTipi == 'Yaş Kimyasal (Wet Chemical)'
                                  ? 'NFPA 17A — Potasyum karbonat / asetat bazlı yaş kimyasal. '
                                        'UL 300 listelenmiş sistem. Ajan miktarı litre (L) cinsinden girilir.'
                                  : _sistemTipi == 'CO₂ Sistemi'
                                  ? 'NFPA 12 — CO₂ gaz sistemi. Kapalı hacim uygulamaları. '
                                        'Ajan miktarı kilogram (kg) cinsinden girilir. '
                                        'Personel güvenliği için kilitli alan zorunludur.'
                                  : 'NFPA 17A — Kuru kimyasal (K-tipi) veya ABC tozu. '
                                        'Ajan miktarı litre (L) / kg olarak girilir.',
                              style: TextStyle(
                                fontSize: 11,
                                color: Colors.grey[700],
                                height: 1.4,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),

            // ── Davlumbaz boyutları
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Davlumbaz Boyutları',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Davlumbazın iç ağız ölçüsünü (cm) girin.',
                      style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: _lCtrl,
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                RegExp(r'[0-9.,]'),
                              ),
                            ],
                            decoration: const InputDecoration(
                              labelText: 'Uzunluk (cm)',
                              border: OutlineInputBorder(),
                              helperText: 'Ör: 180',
                            ),
                            validator: _pozitifDogrula,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: TextFormField(
                            controller: _wCtrl,
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                RegExp(r'[0-9.,]'),
                              ),
                            ],
                            decoration: const InputDecoration(
                              labelText: 'Genişlik (cm)',
                              border: OutlineInputBorder(),
                              helperText: 'Ör: 90',
                            ),
                            validator: _pozitifDogrula,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      controller: _hCtrl,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                      ],
                      decoration: const InputDecoration(
                        labelText:
                            'Pişirme Yüzeyinden Davlumbaz Tabanına Mesafe (cm)',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.height_rounded),
                        helperText: 'Ör: 65  (Tipik: 55–80 cm)',
                      ),
                      validator: _pozitifDogrula,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),

            // ── Ocak / Ekipman seçimi
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Davlumbaz Altındaki Ekipmanlar',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Her ekipman tipinin adedini girin. '
                      '0 olan ekipmanlar hesaba dahil edilmez.',
                      style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                    ),
                    const SizedBox(height: 12),
                    ..._ekipmanTipleri.entries.map((entry) {
                      final tip = entry.value;
                      final sayi = _ekipmanSayilari[entry.key]!;
                      return _EkipmanSatiri(
                        ad: entry.key,
                        tehlike: tip.tehlike,
                        tehlikeRenk: tip.tehlikeRenk,
                        aciklama: tip.aciklama,
                        sayi: sayi,
                        emoji: tip.emoji,
                        burnerCount: tip.burnerCount,
                        onAzalt: () {
                          if (sayi > 0) {
                            setState(
                              () => _ekipmanSayilari[entry.key] = sayi - 1,
                            );
                          }
                        },
                        onArttir: () => setState(
                          () => _ekipmanSayilari[entry.key] = sayi + 1,
                        ),
                      );
                    }),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),

            // ── Mevcut sistem bilgileri
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Mevcut Söndürme Sistemi',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Sistemdeki mevcut nozul sayısını ve ajan miktarını girin. '
                      'Boş bırakırsanız yalnızca gereksinim hesaplanır.',
                      style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: _mevcutNozulCtrl,
                            keyboardType: TextInputType.number,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                            ],
                            decoration: const InputDecoration(
                              labelText: 'Mevcut Nozul Sayısı',
                              border: OutlineInputBorder(),
                              prefixIcon: Icon(Icons.commit_rounded),
                              helperText: 'Ör: 4',
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: TextFormField(
                            controller: _mevcutAjanCtrl,
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                RegExp(r'[0-9.,]'),
                              ),
                            ],
                            decoration: InputDecoration(
                              labelText: 'Mevcut Ajan ($_ajanBirimi)',
                              border: const OutlineInputBorder(),
                              prefixIcon: const Icon(Icons.propane_rounded),
                              helperText: 'Ör: 8.5',
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      controller: _sistemKapasiteCtrl,
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      decoration: const InputDecoration(
                        labelText: 'Silindir Maks. Akış Birimi Kapasitesi',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.tune_rounded),
                        helperText:
                            'Ansul R-102: Standart=11 · Çift=22  (Boş bırakılabilir)',
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // ── Hesapla / Sıfırla
            Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: _hesapla,
                    icon: const Icon(Icons.calculate_rounded),
                    label: const Text('Hesapla'),
                    style: FilledButton.styleFrom(
                      backgroundColor: _kirmizi,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                OutlinedButton.icon(
                  onPressed: _sifirla,
                  icon: const Icon(Icons.refresh_rounded),
                  label: const Text('Sıfırla'),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      vertical: 14,
                      horizontal: 16,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ],
            ),

            // ── Sonuçlar
            if (_gerekliNozul != null) ...[
              const SizedBox(height: 20),
              _DavlumbazSonucKarti(
                hoodNozul: _hoodNozul!,
                ekipmanNozul: _ekipmanNozul!,
                gerekliNozul: _gerekliNozul!,
                gerekliAjan: _gerekliAjan!,
                ajanBirimi: _ajanBirimi,
                mevcutNozul: int.tryParse(_mevcutNozulCtrl.text.trim()),
                mevcutAjan: double.tryParse(
                  _mevcutAjanCtrl.text.replaceAll(',', '.'),
                ),
                nozulYeterli: _nozulYeterli,
                ajanYeterli: _ajanYeterli,
                toplamAkis: _toplamAkis!,
                sistemKapasite: int.tryParse(_sistemKapasiteCtrl.text.trim()),
                akisYeterli: _akisYeterli,
              ),
            ],

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

// ── Ekipman veri sınıfı
class _EkipmanTipi {
  final String tehlike;
  final Color tehlikeRenk;
  final int nozulPerUnit;
  final double yasAjanLPerNozul;
  final double co2KgPerUnit;
  final String aciklama;
  final String emoji; // görsel emoji ikonu
  final int burnerCount; // 0 = emoji kullan, 1/2/4 = ocak halkası çiz
  final String nozulTipi; // Ansul R-102 nozul kodu
  final int akisKatsayisi; // Akış katsayısı (NFPA 17A / Ansul R-102)

  const _EkipmanTipi({
    required this.tehlike,
    required this.tehlikeRenk,
    required this.nozulPerUnit,
    required this.yasAjanLPerNozul,
    required this.co2KgPerUnit,
    required this.aciklama,
    this.emoji = '',
    this.burnerCount = 0,
    this.nozulTipi = 'R',
    this.akisKatsayisi = 1,
  });
}

// ── Ekipman satırı widget'ı
class _EkipmanSatiri extends StatefulWidget {
  const _EkipmanSatiri({
    required this.ad,
    required this.tehlike,
    required this.tehlikeRenk,
    required this.aciklama,
    required this.sayi,
    required this.onAzalt,
    required this.onArttir,
    this.emoji = '',
    this.burnerCount = 0,
  });

  final String ad;
  final String tehlike;
  final Color tehlikeRenk;
  final String aciklama;
  final int sayi;
  final VoidCallback onAzalt;
  final VoidCallback onArttir;
  final String emoji;
  final int burnerCount;

  @override
  State<_EkipmanSatiri> createState() => _EkipmanSatiriState();
}

class _EkipmanSatiriState extends State<_EkipmanSatiri> {
  bool _genisletildi = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          margin: const EdgeInsets.only(bottom: 6),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: widget.sayi > 0
                ? widget.tehlikeRenk.withOpacity(0.06)
                : Colors.grey.shade50,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: widget.sayi > 0
                  ? widget.tehlikeRenk.withOpacity(0.3)
                  : Colors.grey.shade200,
              width: 1,
            ),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  // Ekipman ikonu
                  if (widget.burnerCount > 0)
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: _BurnerIcon(
                        count: widget.burnerCount,
                        renk: widget.tehlikeRenk,
                      ),
                    )
                  else if (widget.emoji.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: Text(
                        widget.emoji,
                        style: const TextStyle(fontSize: 22),
                      ),
                    ),
                  // Tehlike rozeti
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: widget.tehlikeRenk.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      widget.tehlike,
                      style: TextStyle(
                        fontSize: 9,
                        color: widget.tehlikeRenk,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      widget.ad,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: widget.sayi > 0
                            ? FontWeight.w700
                            : FontWeight.w400,
                      ),
                    ),
                  ),
                  // Bilgi butonu
                  GestureDetector(
                    onTap: () => setState(() => _genisletildi = !_genisletildi),
                    child: Icon(
                      _genisletildi
                          ? Icons.expand_less_rounded
                          : Icons.info_outline_rounded,
                      size: 16,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(width: 8),
                  // Sayaç
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        _MiniButon(
                          ikon: Icons.remove_rounded,
                          aktif: widget.sayi > 0,
                          onTap: widget.onAzalt,
                        ),
                        SizedBox(
                          width: 28,
                          child: Text(
                            '${widget.sayi}',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: widget.sayi > 0
                                  ? widget.tehlikeRenk
                                  : Colors.black54,
                            ),
                          ),
                        ),
                        _MiniButon(
                          ikon: Icons.add_rounded,
                          aktif: widget.sayi < 20,
                          onTap: widget.onArttir,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              if (_genisletildi) ...[
                const SizedBox(height: 6),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    widget.aciklama,
                    style: TextStyle(
                      fontSize: 10,
                      color: Colors.grey[700],
                      height: 1.5,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

// ── Sonuç kartı
class _DavlumbazSonucKarti extends StatelessWidget {
  const _DavlumbazSonucKarti({
    required this.hoodNozul,
    required this.ekipmanNozul,
    required this.gerekliNozul,
    required this.gerekliAjan,
    required this.ajanBirimi,
    required this.mevcutNozul,
    required this.mevcutAjan,
    required this.nozulYeterli,
    required this.ajanYeterli,
    required this.toplamAkis,
    required this.sistemKapasite,
    required this.akisYeterli,
  });

  final int hoodNozul;
  final int ekipmanNozul;
  final int gerekliNozul;
  final double gerekliAjan;
  final String ajanBirimi;
  final int? mevcutNozul;
  final double? mevcutAjan;
  final bool? nozulYeterli;
  final bool? ajanYeterli;
  final int toplamAkis;
  final int? sistemKapasite;
  final bool? akisYeterli;

  @override
  Widget build(BuildContext context) {
    final herseYeterli =
        (nozulYeterli ?? true) &&
        (ajanYeterli ?? true) &&
        (akisYeterli ?? true);
    final sinirRenk =
        (nozulYeterli == false || ajanYeterli == false || akisYeterli == false)
        ? kRed
        : kGreen;

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: sinirRenk.withOpacity(0.5), width: 1.5),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.analytics_rounded, color: sinirRenk, size: 20),
                const SizedBox(width: 8),
                const Text(
                  'Hesaplama Sonuçları',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                ),
              ],
            ),
            const Divider(height: 20),

            // Nozul hesabı detayı
            _SonucSatiri(
              etiket: 'Hood Alan Yöntemi (min. nozul)',
              deger: '$hoodNozul adet',
              ikon: Icons.grid_on_rounded,
              renk: const Color(0xFF0284C7),
            ),
            _SonucSatiri(
              etiket: 'Ekipman Yöntemi (toplam nozul)',
              deger: ekipmanNozul == 0
                  ? '– (ekipman girilmedi)'
                  : '$ekipmanNozul adet',
              ikon: Icons.kitchen_rounded,
              renk: const Color(0xFF0284C7),
            ),
            _SonucSatiri(
              etiket: 'GEREKLİ MİNİMUM NOZUL',
              deger: '$gerekliNozul adet',
              ikon: Icons.commit_rounded,
              renk: kRed,
            ),
            _SonucSatiri(
              etiket: 'GEREKLİ MİNİMUM AJAN',
              deger: '${gerekliAjan.toStringAsFixed(1)} $ajanBirimi',
              ikon: Icons.propane_rounded,
              renk: kRed,
            ),

            if (mevcutNozul != null || mevcutAjan != null) ...[
              const Divider(height: 20),

              if (mevcutNozul != null) ...[
                _SonucSatiri(
                  etiket: 'Mevcut / Gerekli Nozul',
                  deger: '$mevcutNozul / $gerekliNozul adet',
                  ikon: Icons.compare_arrows_rounded,
                  renk: nozulYeterli! ? kGreen : kRed,
                ),
                const SizedBox(height: 8),
                _YeterlilikBanti(
                  baslik: 'Nozul Yeterliliği',
                  etiket: nozulYeterli! ? 'YETERLİ ✓' : 'YETERSİZ ✗',
                  renk: nozulYeterli! ? kGreen : kRed,
                  detay: nozulYeterli!
                      ? 'Mevcut nozul sayısı minimum gereksinimi karşılıyor.'
                      : 'Nozul sayısı yetersiz! '
                            '${gerekliNozul - mevcutNozul!} adet ek nozul gerekiyor. '
                            'Yetkili firma ile sistem revizyon planı yapılmalıdır.',
                ),
                const SizedBox(height: 8),
              ],

              if (mevcutAjan != null) ...[
                _SonucSatiri(
                  etiket: 'Mevcut / Gerekli Ajan',
                  deger:
                      '${mevcutAjan!.toStringAsFixed(1)} / '
                      '${gerekliAjan.toStringAsFixed(1)} $ajanBirimi',
                  ikon: Icons.compare_arrows_rounded,
                  renk: ajanYeterli! ? kGreen : kRed,
                ),
                const SizedBox(height: 8),
                _YeterlilikBanti(
                  baslik: 'Ajan Miktarı Yeterliliği',
                  etiket: ajanYeterli! ? 'YETERLİ ✓' : 'YETERSİZ ✗',
                  renk: ajanYeterli! ? kGreen : kRed,
                  detay: ajanYeterli!
                      ? 'Mevcut söndürücü ajan miktarı hesaplanan '
                            'minimum değeri karşılıyor.'
                      : 'Söndürücü ajan miktarı yetersiz! '
                            '${(gerekliAjan - mevcutAjan!).toStringAsFixed(1)} $ajanBirimi '
                            'eksik. Kap/silindir değişimi veya yenileme gerekiyor.',
                ),
              ],
            ],

            // Toplam akış birimi (NFPA 17A / Ansul R-102)
            const Divider(height: 20),
            _SonucSatiri(
              etiket: 'Toplam Akış Birimi (flow number)',
              deger: '$toplamAkis',
              ikon: Icons.water_drop_rounded,
              renk: const Color(0xFF7C3AED),
            ),
            if (sistemKapasite != null) ...[
              _SonucSatiri(
                etiket: 'Silindir Kapasitesi / Toplam Akış',
                deger: '$sistemKapasite / $toplamAkis',
                ikon: Icons.compare_arrows_rounded,
                renk: akisYeterli! ? kGreen : kRed,
              ),
              const SizedBox(height: 8),
              _YeterlilikBanti(
                baslik: 'Akış Birimi Yeterliliği',
                etiket: akisYeterli! ? 'YETERLİ ✓' : 'YETERSİZ ✗',
                renk: akisYeterli! ? kGreen : kRed,
                detay: akisYeterli!
                    ? 'Toplam akış birimi silindir kapasitesi dahilinde.'
                    : 'Toplam akış birimi ($toplamAkis) silindir kapasitesini '
                          '($sistemKapasite) aşıyor! Çift silindir veya büyük '
                          'kapasite silindir gerekebilir.',
              ),
              const SizedBox(height: 8),
            ],

            // Genel değerlendirme
            if (mevcutNozul != null && mevcutAjan != null) ...[
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: herseYeterli
                      ? kGreen.withOpacity(0.08)
                      : kRed.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: herseYeterli
                        ? kGreen.withOpacity(0.3)
                        : kRed.withOpacity(0.3),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      herseYeterli
                          ? Icons.verified_rounded
                          : Icons.warning_rounded,
                      color: herseYeterli ? kGreen : kRed,
                      size: 20,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        herseYeterli
                            ? 'Sistem UYGUN görünüyor. '
                                  'Periyodik bakım ve nozul sertifikasyonunu kontrol edin.'
                            : 'Sistem EKSİK! Yetkili söndürme sistemi firması ile '
                                  'acil revizyon planlanmalıdır.',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: herseYeterli ? kGreen : kRed,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],

            // Hesaplama notu
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: const Text(
                'Not: Bu hesap NFPA 17A:2021 (Yaş Kimyasal), NFPA 12:2022 (CO₂) ve '
                'NFPA 96:2021 (Ticari Mutfak Yangın Koruması) baz alınarak '
                'ön değerlendirme amacıyla yapılmıştır. '
                'Kesin sistem tasarımı UL 300 listeli ürün katalog verileri '
                've yetkili mühendis onayı gerektirir.',
                style: TextStyle(fontSize: 10, color: Colors.grey, height: 1.5),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Ocak halkası ikonu (custom painter)
class _BurnerIcon extends StatelessWidget {
  const _BurnerIcon({required this.count, required this.renk});
  final int count;
  final Color renk;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 36,
      height: 36,
      child: CustomPaint(
        painter: _BurnerPainter(count: count, renk: renk),
      ),
    );
  }
}

class _BurnerPainter extends CustomPainter {
  const _BurnerPainter({required this.count, required this.renk});
  final int count;
  final Color renk;

  List<Offset> _positions(Size s) {
    final cx = s.width / 2;
    final cy = s.height / 2;
    if (count == 1) return [Offset(cx, cy)];
    if (count == 2) {
      return [Offset(s.width * 0.28, cy), Offset(s.width * 0.72, cy)];
    }
    // 4 gözlü — 2×2 ızgara
    return [
      Offset(s.width * 0.28, s.height * 0.28),
      Offset(s.width * 0.72, s.height * 0.28),
      Offset(s.width * 0.28, s.height * 0.72),
      Offset(s.width * 0.72, s.height * 0.72),
    ];
  }

  @override
  void paint(Canvas canvas, Size size) {
    final r = count == 1 ? size.width * 0.28 : size.width * 0.20;
    final fillPaint = Paint()
      ..color = renk.withOpacity(0.18)
      ..style = PaintingStyle.fill;
    final outerPaint = Paint()
      ..color = renk
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6;
    final innerPaint = Paint()
      ..color = renk.withOpacity(0.55)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;
    final dotPaint = Paint()
      ..color = renk.withOpacity(0.7)
      ..style = PaintingStyle.fill;
    for (final pos in _positions(size)) {
      canvas.drawCircle(pos, r, fillPaint);
      canvas.drawCircle(pos, r, outerPaint);
      canvas.drawCircle(pos, r * 0.52, innerPaint);
      canvas.drawCircle(pos, r * 0.15, dotPaint);
    }
  }

  @override
  bool shouldRepaint(_BurnerPainter o) => o.count != count || o.renk != renk;
}

// ══════════════════════════════════════════════════════════════════
// GAZLI SÖNDÜRME SİSTEMİ AJAN YETERLİLİK HESABI
// NFPA 2001:2022 · ISO 14520-1:2015 · EN 15004-1:2019
// NFPA 12:2022 (CO₂ için)
// ══════════════════════════════════════════════════════════════════

/// Gaz söndürme ajanı parametreleri (NFPA 2001 Annex A / ideal gas)
class _GazAjanVerisi {
  final String ad;
  final String kisaltma;
  final String standart;
  final bool isHalokarbon; // false → inert gas (log formülü)
  final double minKons; // Class A min tasarım konsantrasyonu %
  final double maxKons; // NOAEL % (insan güvenliği üst sınırı)
  final double? sA; // s = sA + sB*T  (halokarbon: NFPA doğrusal)
  final double? sB;
  final double? molKutle; // inert gas MW (g/mol)
  final String agentNot;
  final String silindirNot;
  final bool tehlikeli; // CO₂ gibi insan tehlikesi olan ajanlar

  const _GazAjanVerisi({
    required this.ad,
    required this.kisaltma,
    required this.standart,
    required this.isHalokarbon,
    required this.minKons,
    required this.maxKons,
    this.sA,
    this.sB,
    this.molKutle,
    required this.agentNot,
    required this.silindirNot,
    this.tehlikeli = false,
  });

  /// Spesifik buhar hacmi s (m³/kg) at T °C
  double specificVolume(double T) {
    if (isHalokarbon) {
      return sA! + sB! * T;
    } else {
      // İdeal gaz: s = R/(P×M_kg) × (T+273.15)
      return (8314.0 / (101325.0 * molKutle!)) * (T + 273.15);
    }
  }

  /// Gerekli ajan kütlesi (kg) — NFPA 2001 Table 5.5.1 formülü
  double gerekliKg(double hacimM3, double kons, double T) {
    final s = specificVolume(T);
    if (isHalokarbon) {
      // Halokarbon: W = V/s × C/(100−C)
      return hacimM3 / s * kons / (100.0 - kons);
    } else {
      // Inert gas: W = V/s × ln(100/(100−C))
      return hacimM3 / s * math.log(100.0 / (100.0 - kons));
    }
  }

  /// NTP (0°C, 1 atm) gaz hacmi m³ — IG ajanlar için
  double? ntpM3(double kgMiktar) {
    if (isHalokarbon) return null;
    return kgMiktar * specificVolume(0.0);
  }
}

class _GazliSondurmeKarti extends StatefulWidget {
  const _GazliSondurmeKarti();

  @override
  State<_GazliSondurmeKarti> createState() => _GazliSondurmeKartiState();
}

class _GazliSondurmeKartiState extends State<_GazliSondurmeKarti> {
  // ── Ajan veritabanı (NFPA 2001:2022 Annex A / ISO 14520) ─────────
  static const _ajanlar = <String, _GazAjanVerisi>{
    'FM-200 (HFC-227ea)': _GazAjanVerisi(
      ad: 'FM-200 — HFC-227ea (Heptafluoropropan)',
      kisaltma: 'FM-200',
      standart: 'NFPA 2001:2022 · ISO 14520-2 · EN 15004-2',
      isHalokarbon: true,
      minKons: 7.0,
      maxKons: 9.0,
      sA: 0.1269,
      sB: 0.000513,
      agentNot:
          'İnsan varlığında kullanılabilir (tasarım konst. NOAEL altında). '
          'Elektriksel ekipman ve bilgisayar odaları için idealdir.',
      silindirNot: 'Silindir etiketi: NET AJAN KÜTLESİ (kg) belirtilir.',
    ),
    'Novec 1230 (FK-5-1-12)': _GazAjanVerisi(
      ad: 'Novec 1230 — FK-5-1-12 (Fluoroketon)',
      kisaltma: 'FK-5-1-12',
      standart: 'NFPA 2001:2022 · ISO 14520-14 · EN 15004-14',
      isHalokarbon: true,
      minKons: 5.8,
      maxKons: 10.0,
      sA: 0.0664,
      sB: 0.000274,
      agentNot:
          'Düşük GWP (≈1). İnsan güvenliği yüksek (NOAEL %10). '
          'Elektronik, kültür mirası ve hassas ekipmanlar için önerilir.',
      silindirNot: 'Silindir etiketi: NET AJAN KÜTLESİ (kg) belirtilir.',
    ),
    'IG-541 / Inergen': _GazAjanVerisi(
      ad: 'IG-541 / Inergen (52% N₂ + 40% Ar + 8% CO₂)',
      kisaltma: 'IG-541',
      standart: 'NFPA 2001:2022 · ISO 14520-9 · EN 15004-9',
      isHalokarbon: false,
      minKons: 38.5,
      maxKons: 43.0,
      molKutle: 34.067,
      agentNot:
          'Saf inert gaz karışımı — ODP=0, GWP=0. '
          'Kısa süreli insan varlığında kabul edilebilir. '
          'Yüksek basınçlı silindirlerde depolanır (200–300 bar).',
      silindirNot:
          'Silindir etiketi: SU HACMİ (L) × DOLUM BASINCI (bar) — alt\'da çevirim aracı mevcuttur.',
    ),
    'IG-55 / Argonite': _GazAjanVerisi(
      ad: 'IG-55 / Argonite (50% N₂ + 50% Ar)',
      kisaltma: 'IG-55',
      standart: 'NFPA 2001:2022 · ISO 14520-8 · EN 15004-8',
      isHalokarbon: false,
      minKons: 40.3,
      maxKons: 43.0,
      molKutle: 33.981,
      agentNot:
          'N₂+Ar ikili karışımı — ODP=0, GWP=0. '
          'Çevre dostu, yakma inhibitörü içermez. '
          'Yüksek basınçlı silindirlerde depolanır.',
      silindirNot:
          'Silindir etiketi: SU HACMİ (L) × DOLUM BASINCI (bar) — alt\'da çevirim aracı mevcuttur.',
    ),
    'IG-100 / Azot (N₂)': _GazAjanVerisi(
      ad: 'IG-100 / Azot (N₂)',
      kisaltma: 'IG-100',
      standart: 'NFPA 2001:2022 · ISO 14520-5 · EN 15004-5',
      isHalokarbon: false,
      minKons: 44.0,
      maxKons: 43.0,
      molKutle: 28.014,
      agentNot:
          'Saf azot gazı — ODP=0, GWP=0. Ucuz ve kolayca temin edilir. '
          'Tasarım konsantrasyonu insan tolere sınırına yakındır; '
          'boşaltma öncesi tahliye zorunludur.',
      silindirNot:
          'Silindir etiketi: SU HACMİ (L) × DOLUM BASINCI (bar) — alt\'da çevirim aracı mevcuttur.',
    ),
    'CO₂ (Karbondioksit)': _GazAjanVerisi(
      ad: 'Karbondioksit (CO₂)',
      kisaltma: 'CO₂',
      standart: 'NFPA 12:2022 · ISO 6183 · TS EN ISO 6183',
      isHalokarbon: true,
      minKons: 34.0, // Class A yüzey yangını (derin oturmuş: %50)
      maxKons: 3.0, // insan IDLH çok düşük — ÇOK TEHLİKELİ
      sA: 0.5096, // ideal gaz: s = 0.5096 + 0.001864×T
      sB: 0.001864,
      agentNot:
          '⚠ TEHLİKELİ: %3\'ün üzerinde insan hayatını tehdit eder! '
          'Tasarım konsantrasyonu (%34+) derhal ölüme yol açar. '
          'Boşaltma öncesi kesin tahliye ve kilitleme-etiketleme zorunludur.',
      silindirNot:
          'Silindir etiketi: CO₂ DOLUM KÜTLESİ (kg) belirtilir. '
          'Yüksek basınçlı: 56 bar; Alçak basınçlı: −18°C\'de 20 bar.',
      tehlikeli: true,
    ),
  };

  final _formKey = GlobalKey<FormState>();

  // Koruma hacmi
  final _lCtrl = TextEditingController();
  final _wCtrl = TextEditingController();
  final _hCtrl = TextEditingController();
  final _bosHacimCtrl = TextEditingController();

  // Ajan/sistem
  String _secilenAjan = 'FM-200 (HFC-227ea)';
  final _konsCtrl = TextEditingController(text: '7.0');
  final _sicaklikCtrl = TextEditingController(text: '20');
  double _guvenlikFaktoru = 10; // % safety factor slider

  // Mevcut sistem — doğrudan kg
  final _mevcutKgCtrl = TextEditingController();
  // IG silindir çevirim aracı
  final _silSayisiCtrl = TextEditingController();
  final _silHacimCtrl = TextEditingController(); // L
  final _silBasincCtrl = TextEditingController(); // bar

  // Sonuçlar
  double? _netHacim;
  double? _gerekliKgMin; // güvenlik faktörü hariç
  double? _gerekliKgGs; // güvenlik faktörü dahil
  double? _gerekliNTPm3; // IG için NTP hacmi
  double? _mevcutKg;
  bool? _ajanYeterli;

  _GazAjanVerisi get _ajanVerisi => _ajanlar[_secilenAjan]!;

  bool get _isIG => !_ajanVerisi.isHalokarbon;

  @override
  void initState() {
    super.initState();
    _silSayisiCtrl.addListener(_igHesapla);
    _silHacimCtrl.addListener(_igHesapla);
    _silBasincCtrl.addListener(_igHesapla);
  }

  @override
  void dispose() {
    _lCtrl.dispose();
    _wCtrl.dispose();
    _hCtrl.dispose();
    _bosHacimCtrl.dispose();
    _konsCtrl.dispose();
    _sicaklikCtrl.dispose();
    _mevcutKgCtrl.dispose();
    _silSayisiCtrl.dispose();
    _silHacimCtrl.dispose();
    _silBasincCtrl.dispose();
    super.dispose();
  }

  /// IG silindir → kg hesabı (silindir etiket verilerinden)
  void _igHesapla() {
    if (!_isIG) return;
    final sayi = int.tryParse(_silSayisiCtrl.text.trim());
    final hacim = double.tryParse(_silHacimCtrl.text.replaceAll(',', '.'));
    final basinc = double.tryParse(_silBasincCtrl.text.replaceAll(',', '.'));
    if (sayi == null || hacim == null || basinc == null) return;
    // Z ≈ 1 yaklaşımıyla: V_NTP(m³) = N × (hacim_L/1000) × (basinc/1.01325)
    final vNTP = sayi * (hacim / 1000.0) * (basinc / 1.01325);
    // Kütle: ρ_NTP = 1/s_0°C
    final sNTP = _ajanVerisi.specificVolume(0);
    final kg = vNTP / sNTP;
    if (mounted) {
      setState(() {
        _mevcutKgCtrl.text = kg.toStringAsFixed(1);
      });
    }
  }

  void _ajanSecildi(String value) {
    setState(() {
      _secilenAjan = value;
      _konsCtrl.text = _ajanlar[value]!.minKons.toStringAsFixed(1);
      _silSayisiCtrl.clear();
      _silHacimCtrl.clear();
      _silBasincCtrl.clear();
      _mevcutKgCtrl.clear();
      _netHacim = null;
      _gerekliKgMin = null;
      _gerekliKgGs = null;
      _gerekliNTPm3 = null;
      _mevcutKg = null;
      _ajanYeterli = null;
    });
  }

  void _hesapla() {
    if (!_formKey.currentState!.validate()) return;
    final L = double.parse(_lCtrl.text.replaceAll(',', '.'));
    final W = double.parse(_wCtrl.text.replaceAll(',', '.'));
    final H = double.parse(_hCtrl.text.replaceAll(',', '.'));
    final bosHacim =
        double.tryParse(_bosHacimCtrl.text.replaceAll(',', '.')) ?? 0.0;
    final kons = double.parse(_konsCtrl.text.replaceAll(',', '.'));
    final T = double.parse(_sicaklikCtrl.text.replaceAll(',', '.'));

    final brutHacim = L * W * H;
    final netHacim = (brutHacim - bosHacim).clamp(0.0, double.infinity);

    final ajan = _ajanVerisi;
    final gerekliKgMin = ajan.gerekliKg(netHacim, kons, T);
    final gerekliKgGs = gerekliKgMin * (1.0 + _guvenlikFaktoru / 100.0);

    double? gerekliNTPm3;
    if (_isIG) {
      gerekliNTPm3 = ajan.ntpM3(gerekliKgGs);
    }

    final mevcutKg = double.tryParse(_mevcutKgCtrl.text.replaceAll(',', '.'));

    setState(() {
      _netHacim = netHacim;
      _gerekliKgMin = gerekliKgMin;
      _gerekliKgGs = gerekliKgGs;
      _gerekliNTPm3 = gerekliNTPm3;
      _mevcutKg = mevcutKg;
      _ajanYeterli = mevcutKg == null ? null : mevcutKg >= gerekliKgGs;
    });
  }

  void _sifirla() {
    setState(() {
      _lCtrl.clear();
      _wCtrl.clear();
      _hCtrl.clear();
      _bosHacimCtrl.clear();
      _konsCtrl.text = _ajanVerisi.minKons.toStringAsFixed(1);
      _sicaklikCtrl.text = '20';
      _guvenlikFaktoru = 10;
      _mevcutKgCtrl.clear();
      _silSayisiCtrl.clear();
      _silHacimCtrl.clear();
      _silBasincCtrl.clear();
      _netHacim = null;
      _gerekliKgMin = null;
      _gerekliKgGs = null;
      _gerekliNTPm3 = null;
      _mevcutKg = null;
      _ajanYeterli = null;
    });
  }

  String? _pozitif(String? v) {
    if (v == null || v.trim().isEmpty) return 'Zorunlu alan';
    final d = double.tryParse(v.replaceAll(',', '.'));
    if (d == null || d <= 0) return '0\'dan büyük değer girin';
    return null;
  }

  String? _konsDogrula(String? v) {
    if (v == null || v.trim().isEmpty) return 'Zorunlu alan';
    final d = double.tryParse(v.replaceAll(',', '.'));
    if (d == null || d <= 0 || d >= 100) return '0–100 arası değer';
    final ajan = _ajanVerisi;
    if (d < ajan.minKons) {
      return 'Min ${ajan.minKons.toStringAsFixed(1)}% (${ajan.kisaltma} standart)';
    }
    // CO₂ dışında NOAEL uyarısı
    if (!ajan.tehlikeli && d > ajan.maxKons) {
      return 'NOAEL sınırı: ${ajan.maxKons.toStringAsFixed(1)}%';
    }
    return null;
  }

  static const _mavi = Color(0xFF0EA5E9);
  static const _turuncu = Color(0xFFD97706);

  @override
  Widget build(BuildContext context) {
    final ajan = _ajanVerisi;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── CO₂ tehlike uyarısı ───────────────────────────────
            if (ajan.tehlikeli)
              Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: kRed.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: kRed, width: 1.5),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.warning_rounded, color: kRed, size: 22),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        ajan.agentNot,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: kRed,
                          height: 1.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

            // ── 1. Koruma Hacmi ────────────────────────────────────
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.square_foot_rounded, color: _mavi, size: 18),
                        const SizedBox(width: 8),
                        const Text(
                          'Koruma Hacmi',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Korunan alanın döşemeden tavana iç ölçüleri (metre)',
                      style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: _lCtrl,
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                RegExp(r'[0-9.,]'),
                              ),
                            ],
                            decoration: const InputDecoration(
                              labelText: 'Uzunluk (m)',
                              border: OutlineInputBorder(),
                              prefixIcon: Icon(Icons.straighten_rounded),
                            ),
                            validator: _pozitif,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextFormField(
                            controller: _wCtrl,
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                RegExp(r'[0-9.,]'),
                              ),
                            ],
                            decoration: const InputDecoration(
                              labelText: 'Genişlik (m)',
                              border: OutlineInputBorder(),
                              prefixIcon: Icon(Icons.width_full_rounded),
                            ),
                            validator: _pozitif,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextFormField(
                            controller: _hCtrl,
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                RegExp(r'[0-9.,]'),
                              ),
                            ],
                            decoration: const InputDecoration(
                              labelText: 'Yükseklik (m)',
                              border: OutlineInputBorder(),
                              prefixIcon: Icon(Icons.height_rounded),
                            ),
                            validator: _pozitif,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      controller: _bosHacimCtrl,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                      ],
                      decoration: InputDecoration(
                        labelText: 'Çıkarılacak Boş Hacim (m³)  — isteğe bağlı',
                        helperText:
                            'UPS, güç kaynağı, kablo kanalı vb. dolu hacimler. '
                            'Boş bırakılırsa brüt hacim kullanılır.',
                        border: const OutlineInputBorder(),
                        prefixIcon: const Icon(
                          Icons.remove_circle_outline_rounded,
                        ),
                        suffixText: 'm³',
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),

            // ── 2. Ajan ve Sistem Parametreleri ───────────────────
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.science_rounded, color: _mavi, size: 18),
                        const SizedBox(width: 8),
                        const Text(
                          'Ajan ve Sistem Parametreleri',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // Ajan seçimi
                    DropdownButtonFormField<String>(
                      value: _secilenAjan,
                      decoration: InputDecoration(
                        labelText: 'Söndürme Ajanı',
                        border: const OutlineInputBorder(),
                        prefixIcon: const Icon(Icons.air_rounded),
                        filled: ajan.tehlikeli,
                        fillColor: ajan.tehlikeli
                            ? kRed.withOpacity(0.05)
                            : null,
                      ),
                      isExpanded: true,
                      items: _ajanlar.keys
                          .map(
                            (k) => DropdownMenuItem(
                              value: k,
                              child: Text(k, overflow: TextOverflow.ellipsis),
                            ),
                          )
                          .toList(),
                      onChanged: (v) {
                        if (v != null) _ajanSecildi(v);
                      },
                    ),

                    // Ajan bilgi notu (tehlikeli değilse)
                    if (!ajan.tehlikeli)
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: _mavi.withOpacity(0.06),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: _mavi.withOpacity(0.2)),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(
                                Icons.info_outline_rounded,
                                color: _mavi,
                                size: 16,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  ajan.agentNot,
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: Colors.grey[700],
                                    height: 1.4,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                    const SizedBox(height: 12),

                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: _konsCtrl,
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                RegExp(r'[0-9.,]'),
                              ),
                            ],
                            decoration: InputDecoration(
                              labelText: 'Tasarım Konsantrasyonu (%)',
                              helperText:
                                  'Min: ${ajan.minKons.toStringAsFixed(1)}%  |  '
                                  'NOAEL: ${ajan.maxKons.toStringAsFixed(1)}%',
                              border: const OutlineInputBorder(),
                              prefixIcon: const Icon(Icons.percent_rounded),
                            ),
                            validator: _konsDogrula,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: TextFormField(
                            controller: _sicaklikCtrl,
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                RegExp(r'[0-9.,-]'),
                              ),
                            ],
                            decoration: const InputDecoration(
                              labelText: 'Ortam Sıcaklığı (°C)',
                              helperText: 'Tasarım sıcaklığı (min)',
                              border: OutlineInputBorder(),
                              prefixIcon: Icon(Icons.thermostat_rounded),
                              suffixText: '°C',
                            ),
                            validator: (v) {
                              if (v == null || v.trim().isEmpty) {
                                return 'Zorunlu alan';
                              }
                              final d = double.tryParse(v.replaceAll(',', '.'));
                              if (d == null) return 'Geçersiz değer';
                              return null;
                            },
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 14),

                    // Güvenlik faktörü slider
                    Row(
                      children: [
                        const Icon(
                          Icons.security_rounded,
                          size: 16,
                          color: Colors.grey,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          'Güvenlik Faktörü: %${_guvenlikFaktoru.toInt()}',
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          _guvenlikFaktoru == 0
                              ? 'Yok'
                              : _guvenlikFaktoru <= 10
                              ? 'Standart'
                              : 'Yüksek',
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                    Slider(
                      value: _guvenlikFaktoru,
                      min: 0,
                      max: 30,
                      divisions: 6,
                      label: '%${_guvenlikFaktoru.toInt()}',
                      activeColor: _mavi,
                      onChanged: (v) => setState(() => _guvenlikFaktoru = v),
                    ),
                    Text(
                      'Not: NFPA 2001 minimum miktara ek güvenlik payı. '
                      'Standart tasarımda %0–10 kullanılır.',
                      style: TextStyle(
                        fontSize: 10,
                        color: Colors.grey[500],
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),

            // ── 3. Mevcut Sistem ───────────────────────────────────
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.propane_rounded, color: _mavi, size: 18),
                        const SizedBox(width: 8),
                        const Text(
                          'Mevcut Sistem',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Mevcut ajan miktarını girin. Boş bırakırsanız '
                      'yalnızca gereksinim hesaplanır.',
                      style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                    ),
                    const SizedBox(height: 12),

                    // IG silindir çevirim aracı
                    if (_isIG) ...[
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: _mavi.withOpacity(0.05),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: _mavi.withOpacity(0.25)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.calculate_outlined,
                                  size: 15,
                                  color: _mavi,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  'Silindir Etiketi → kg Çevirici',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: _mavi,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              ajan.silindirNot,
                              style: TextStyle(
                                fontSize: 10,
                                color: Colors.grey[600],
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Expanded(
                                  child: TextFormField(
                                    controller: _silSayisiCtrl,
                                    keyboardType: TextInputType.number,
                                    inputFormatters: [
                                      FilteringTextInputFormatter.digitsOnly,
                                    ],
                                    decoration: const InputDecoration(
                                      labelText: 'Silindir Sayısı',
                                      border: OutlineInputBorder(),
                                      isDense: true,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: TextFormField(
                                    controller: _silHacimCtrl,
                                    keyboardType:
                                        const TextInputType.numberWithOptions(
                                          decimal: true,
                                        ),
                                    inputFormatters: [
                                      FilteringTextInputFormatter.allow(
                                        RegExp(r'[0-9.,]'),
                                      ),
                                    ],
                                    decoration: const InputDecoration(
                                      labelText: 'Su Hacmi (L)',
                                      border: OutlineInputBorder(),
                                      isDense: true,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: TextFormField(
                                    controller: _silBasincCtrl,
                                    keyboardType:
                                        const TextInputType.numberWithOptions(
                                          decimal: true,
                                        ),
                                    inputFormatters: [
                                      FilteringTextInputFormatter.allow(
                                        RegExp(r'[0-9.,]'),
                                      ),
                                    ],
                                    decoration: const InputDecoration(
                                      labelText: 'Basınç (bar)',
                                      border: OutlineInputBorder(),
                                      isDense: true,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Hesaplanan kg değeri otomatik olarak aşağıya aktarılır.',
                              style: TextStyle(
                                fontSize: 10,
                                color: Colors.grey[500],
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                    ],

                    TextFormField(
                      controller: _mevcutKgCtrl,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                      ],
                      decoration: InputDecoration(
                        labelText: 'Mevcut Ajan Miktarı (kg)',
                        helperText: _isIG
                            ? 'Yukarıdaki çeviriciden otomatik dolar veya elle girin.'
                            : ajan.silindirNot,
                        border: const OutlineInputBorder(),
                        prefixIcon: const Icon(Icons.scale_rounded),
                        suffixText: 'kg',
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // ── Hesapla / Sıfırla ──────────────────────────────────
            Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: _hesapla,
                    icon: const Icon(Icons.calculate_rounded),
                    label: const Text('Hesapla'),
                    style: FilledButton.styleFrom(
                      backgroundColor: _mavi,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                OutlinedButton.icon(
                  onPressed: _sifirla,
                  icon: const Icon(Icons.refresh_rounded),
                  label: const Text('Sıfırla'),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      vertical: 14,
                      horizontal: 16,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ],
            ),

            // ── Sonuçlar ──────────────────────────────────────────
            if (_gerekliKgGs != null) ...[
              const SizedBox(height: 20),
              _GazliSonucKarti(
                ajan: _ajanVerisi,
                netHacim: _netHacim!,
                gerekliKgMin: _gerekliKgMin!,
                gerekliKgGs: _gerekliKgGs!,
                guvenlikFaktoru: _guvenlikFaktoru,
                gerekliNTPm3: _gerekliNTPm3,
                mevcutKg: _mevcutKg,
                ajanYeterli: _ajanYeterli,
              ),
            ],

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

// ── Sonuç Kartı ──────────────────────────────────────────────────
class _GazliSonucKarti extends StatelessWidget {
  const _GazliSonucKarti({
    required this.ajan,
    required this.netHacim,
    required this.gerekliKgMin,
    required this.gerekliKgGs,
    required this.guvenlikFaktoru,
    required this.gerekliNTPm3,
    required this.mevcutKg,
    required this.ajanYeterli,
  });

  final _GazAjanVerisi ajan;
  final double netHacim;
  final double gerekliKgMin;
  final double gerekliKgGs;
  final double guvenlikFaktoru;
  final double? gerekliNTPm3;
  final double? mevcutKg;
  final bool? ajanYeterli;

  static const _mavi = Color(0xFF0EA5E9);
  static const _turuncu = Color(0xFFD97706);

  @override
  Widget build(BuildContext context) {
    final sinirRenk = ajanYeterli == null
        ? _mavi
        : (ajanYeterli! ? kGreen : kRed);

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: sinirRenk.withOpacity(0.5), width: 1.5),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.analytics_rounded, color: sinirRenk, size: 20),
                const SizedBox(width: 8),
                const Text(
                  'Hesaplama Sonuçları',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                ),
              ],
            ),
            const Divider(height: 20),

            // Hacim
            _SonucSatiri(
              etiket: 'Net Korunan Hacim',
              deger: '${netHacim.toStringAsFixed(2)} m³',
              ikon: Icons.crop_free_rounded,
              renk: _mavi,
            ),

            // Gerekli ajan — minimum
            _SonucSatiri(
              etiket: 'Gerekli Minimum Ajan (NFPA formülü)',
              deger: '${gerekliKgMin.toStringAsFixed(2)} kg',
              ikon: Icons.science_rounded,
              renk: _mavi,
            ),

            // Güvenlik faktörü dahil
            if (guvenlikFaktoru > 0) ...[
              _SonucSatiri(
                etiket: 'GEREKLİ AJAN (+%${guvenlikFaktoru.toInt()} Güvenlik)',
                deger: '${gerekliKgGs.toStringAsFixed(2)} kg',
                ikon: Icons.security_rounded,
                renk: kRed,
              ),
            ] else ...[
              _SonucSatiri(
                etiket: 'GEREKLİ AJAN',
                deger: '${gerekliKgGs.toStringAsFixed(2)} kg',
                ikon: Icons.security_rounded,
                renk: kRed,
              ),
            ],

            // NTP hacmi (IG ajanlar)
            if (gerekliNTPm3 != null) ...[
              _SonucSatiri(
                etiket: 'Gerekli Gaz Hacmi (0°C, 1 atm — NTP)',
                deger: '${gerekliNTPm3!.toStringAsFixed(1)} m³',
                ikon: Icons.compress_rounded,
                renk: _turuncu,
              ),
              _BilgiSatiri(
                etiket: 'IG Silindir Formülü',
                deger: 'N × (L/1000) × (bar/1.01325) = NTP m³',
                renk: _turuncu,
              ),
            ],

            // Konsantrasyon referansı
            Container(
              margin: const EdgeInsets.only(top: 6, bottom: 2),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: _mavi.withOpacity(0.07),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Icon(Icons.numbers_rounded, size: 14, color: _mavi),
                  const SizedBox(width: 6),
                  Text(
                    '${ajan.kisaltma} · Min %${ajan.minKons.toStringAsFixed(1)} · '
                    'NOAEL %${ajan.maxKons.toStringAsFixed(1)} · ${ajan.standart}',
                    style: TextStyle(fontSize: 10, color: Colors.grey[700]),
                  ),
                ],
              ),
            ),

            // Mevcut sistem karşılaştırması
            if (mevcutKg != null) ...[
              const Divider(height: 20),
              _SonucSatiri(
                etiket: 'Mevcut / Gerekli Ajan',
                deger:
                    '${mevcutKg!.toStringAsFixed(2)} / ${gerekliKgGs.toStringAsFixed(2)} kg',
                ikon: Icons.compare_arrows_rounded,
                renk: ajanYeterli! ? kGreen : kRed,
              ),
              const SizedBox(height: 8),
              _YeterlilikBanti(
                baslik: 'Ajan Yeterliliği',
                etiket: ajanYeterli! ? 'YETERLİ ✓' : 'YETERSİZ ✗',
                renk: ajanYeterli! ? kGreen : kRed,
                detay: ajanYeterli!
                    ? 'Mevcut ajan miktarı hesaplanan minimum '
                          '(+güvenlik faktörü) değeri karşılıyor.'
                    : 'Ajan eksik! En az '
                          '${(gerekliKgGs - mevcutKg!).toStringAsFixed(2)} kg '
                          'ajan ekleyin veya silindir değiştirin. '
                          'Yetkili firma ile sistem revizyonu yapılmalıdır.',
              ),
            ],

            // Standart notu
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Text(
                'Not: Bu hesap NFPA 2001:2022 Bölüm 5.5 formülü '
                '(W = V/s × C/(100−C) halokarbon; W = V/s × ln[100/(100−C)] inert gaz) '
                've ISO 14520-1:2015 Annex E esas alınarak ön değerlendirme '
                'amacıyla hazırlanmıştır. Bölmelenme, sızıntı kaybı ve yükseklik '
                'düzeltmesi gibi proje özelindeki parametreler için yetkili '
                'yangın sistemi mühendisi ve UL/FM onaylı sistem kataloğuna '
                'başvurulmalıdır.',
                style: TextStyle(fontSize: 10, color: Colors.grey, height: 1.5),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
