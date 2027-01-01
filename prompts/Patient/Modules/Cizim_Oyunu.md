# Çizelim • G09

İki giriş yolunu tek GameRoomScreen üzerinde birleştir. Hasta E07 içinden gelir. Web misafiri ayrı lib/game_main.dart ile uygulama hesabı açmadan oynar. [Oturum ve yetki](../Security/Oyun.md), [Oda iletişimi](../Layers/Oyun.md) ve [Kabul testleri](../Quality/03_Oyun.md) birlikte uygulanır.

## Ekran akışı

1. [E13 · Oyun odası](../Screen/E13_Oyun_Lobisi.md)
2. [E34 · Davet ve bekleme odası](../Screen/E34_Oyun_Davet.md)
3. [E35 · Kelime seçimi](../Screen/E35_Oyun_Kelime_Secimi.md)
4. [E36 · Çizim ve tahmin](../Screen/E36_Oyun_Tuval.md)
5. [E37 · Oyun sonu](../Screen/E37_Oyun_Sonuc.md)
6. [E14 · Tur geçmişi](../Screen/E14_Tur_Gecmisi.md)

E14 üst çubuktan açılan geçici paneldir. Tek başıma çiz seçiminde E34 ve E37 aşamalarını atla. Tek kişilik alıştırma Bitir ile seçime döner.

## Çok oyunculu tur kuralları

| Kişi | Tur | En yüksek takım puanı |
|---|---|---|
| 2 | 4 | 40 |
| 3 | 6 | 60 |
| 4 | 8 | 80 |
| 5 | 10 | 100 |

Kurucuyla başlayan listeyi başlatma anında sabitle. Sıfır tabanlı tur indeksinin oyuncu sayısına bölümünden kalanı çizer indeksi olarak kullan. Herkes iki kez çizer. Çizer kelimeyi seçince 60 saniyeyi başlat. Türkçe tahmini canonical ile karşılaştır. İlk doğru cevap +10, pas veya süre aşımı 0. İkinci kez bitiş işleme. Her turda tuvali, tahminleri ve saati sıfırla. Son tur bittiğinde yeni seçim üretme.

## Kelime havuzu

283 kelimelik listeyi aynen koru. Kullanılan ve önerilen kelimeleri ayrı kümelerde tut. Kullanılmamış ve önerilmemiş kelimelerden rastgele üç farklı seçenek sun. Üç seçenek kalmadığında önce öneri kümesini temizle. Seçilmiş cevaplar aynı çok oyunculu maçta tekrarlanmaz. Alıştırmada havuz tükenince kümeleri sıfırla.

## SketchGame uygulama referansı

Aşağıdaki kodu lib/screens/patient/sketch_game.dart ile eşleştir. Görsel düzeni ayrı ekran dosyalarından al.


```dart
import 'dart:async';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

const _symbols = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
final _random = Random.secure();
String roomCode() =>
    List.generate(10, (_) => _symbols[_random.nextInt(_symbols.length)]).join();
String canonical(String s) => s
    .trim()
    .replaceAll('i', 'İ')
    .toUpperCase()
    .replaceAll('İ', 'I')
    .replaceAll(RegExp(r'\s+'), ' ');
const words = [
  'AVOKADO',
  'BİSİKLET',
  'KEDİ',
  'GÜNEŞ',
  'KİRAZ',
  'BALIK',
  'KALEM',
  'KİTAP',
  'AĞAÇ',
  'SU ŞİŞESİ',
  'ŞEMSİYE',
  'KARPUZ',
  'GÖZLÜK',
  'YILDIZ',
  'TAVŞAN',
  'BROKOLİ',
  'PAPATYA',
  'ROKET',
  'ARABA',
  'UÇURTMA',
  'ÇİLEK',
  'DONDURMA',
  'KAPLUMBAĞA',
  'FIRÇA',
  'ELMA',
  'ARMUT',
  'MUZ',
  'HAVUÇ',
  'ÜZÜM',
  'LİMON',
  'PORTAKAL',
  'ANANAS',
  'KAVUN',
  'DOMATES',
  'PATLICAN',
  'MISIR',
  'MANTAR',
  'BİBER',
  'SOĞAN',
  'SARIMSAK',
  'TURP',
  'ZEYTİN',
  'ERİK',
  'NAR',
  'ŞEFTALİ',
  'HİNDİSTAN CEVİZİ',
  'ÇAYDANLIK',
  'PİZZA',
  'HAMBURGER',
  'EKMEK',
  'PEYNİR',
  'KEK',
  'PASTA',
  'SİMİT',
  'YUMURTA',
  'PATLAMIŞ MISIR',
  'ŞEKER',
  'ÇİKOLATA',
  'BAL',
  'KURABİYE',
  'ÇORBA',
  'MAKARNA',
  'SÜT',
  'AYRAN',
  'KAHVE',
  'ÇATAL',
  'BIÇAK',
  'KAŞIK',
  'TENCERE',
  'BARDAK',
  'TABAK',
  'KUPA',
  'TAVA',
  'SÜRAHİ',
  'KÖPEK',
  'FİL',
  'ASLAN',
  'KAPLAN',
  'ZÜRAFA',
  'ZEBRA',
  'AT',
  'İNEK',
  'EŞEK',
  'KEÇİ',
  'KOYUN',
  'TAVUK',
  'HOROZ',
  'CİVCİV',
  'ÖRDEK',
  'KUĞU',
  'PENGUEN',
  'KARTAL',
  'BAYKUŞ',
  'PAPAĞAN',
  'SERÇE',
  'FLAMİNGO',
  'DEVE',
  'KANGURU',
  'MAYMUN',
  'AYI',
  'PANDA',
  'YILAN',
  'TİMSAH',
  'YUNUS',
  'BALİNA',
  'KÖPEK BALIĞI',
  'AHTAPOT',
  'YENGEÇ',
  'DENİZ YILDIZI',
  'DENİZANASI',
  'KURBAĞA',
  'KELEBEK',
  'ARI',
  'KARINCA',
  'ÖRÜMCEK',
  'SALYANGOZ',
  'UĞUR BÖCEĞİ',
  'KİRPİ',
  'FARE',
  'TİLKİ',
  'SİNCAP',
  'YARASA',
  'GERGEDAN',
  'KOALA',
  'UÇAK',
  'HELİKOPTER',
  'GEMİ',
  'TREN',
  'OTOBÜS',
  'KAMYON',
  'TRAKTÖR',
  'MOTOSİKLET',
  'KAYIK',
  'YELKENLİ',
  'AMBULANS',
  'İTFAİYE',
  'TAKSİ',
  'DENİZALTI',
  'SICAK HAVA BALONU',
  'KAYKAY',
  'PATEN',
  'PARAŞÜT',
  'TRAFİK LAMBASI',
  'KÖPRÜ',
  'YOL',
  'EV',
  'OKUL',
  'KALE',
  'ÇADIR',
  'DENİZ FENERİ',
  'YEL DEĞİRMENİ',
  'HASTANE',
  'GÖKDELEN',
  'KAPI',
  'PENCERE',
  'MERDİVEN',
  'ÇATI',
  'BACA',
  'ÇİT',
  'HAVUZ',
  'KAYDIRAK',
  'SALINCAK',
  'BANK',
  'ÇEŞME',
  'DAĞ',
  'VOLKAN',
  'ADA',
  'PLAJ',
  'PALMİYE',
  'KAKTÜS',
  'GÜL',
  'LALE',
  'YAPRAK',
  'ÇAM AĞACI',
  'GÖKKUŞAĞI',
  'BULUT',
  'YAĞMUR',
  'ŞİMŞEK',
  'KAR TANESİ',
  'KARDAN ADAM',
  'AY',
  'DÜNYA',
  'SATÜRN',
  'GEZEGEN',
  'ATEŞ',
  'DALGA',
  'ŞELALE',
  'ÇADIR KAZIĞI',
  'SANDALYE',
  'MASA',
  'KOLTUK',
  'YATAK',
  'YASTIK',
  'HALI',
  'PERDE',
  'AYNA',
  'SAAT',
  'LAMBA',
  'MUM',
  'TELEVİZYON',
  'TELEFON',
  'BİLGİSAYAR',
  'KLAVYE',
  'KULAKLIK',
  'FOTOĞRAF MAKİNESİ',
  'RADYO',
  'MİKROFON',
  'PİL',
  'AMPUL',
  'BUZDOLABI',
  'ÜTÜ',
  'ÇAMAŞIR MAKİNESİ',
  'SÜPÜRGE',
  'SABUN',
  'DİŞ FIRÇASI',
  'TARAK',
  'MAKAS',
  'ÇEKİÇ',
  'ÇİVİ',
  'TESTERE',
  'ANAHTAR',
  'KİLİT',
  'MIKNATIS',
  'ŞAPKA',
  'ELDİVEN',
  'ÇORAP',
  'AYAKKABI',
  'ÇİZME',
  'ELBİSE',
  'PANTOLON',
  'KRAVAT',
  'TAÇ',
  'YÜZÜK',
  'KOLYE',
  'ÇANTA',
  'VALİZ',
  'CÜZDAN',
  'DEFTER',
  'SİLGİ',
  'CETVEL',
  'ZARF',
  'MEKTUP',
  'HEDİYE',
  'BALON',
  'BAYRAK',
  'KALP',
  'GÖZ',
  'KULAK',
  'BURUN',
  'AĞIZ',
  'DİŞ',
  'EL',
  'AYAK',
  'BIYIK',
  'ROBOT',
  'HAYALET',
  'UZAYLI',
  'ASTRONOT',
  'KORSAN',
  'DENİZ KIZI',
  'EJDERHA',
  'SİHİRBAZ',
  'GİTAR',
  'PİYANO',
  'KEMAN',
  'DAVUL',
  'FUTBOL TOPU',
  'BASKETBOL POTASI',
  'RAKET',
  'MADALYA',
  'SATRANÇ TAŞI',
  'ZAR',
  'YAPBOZ',
  'OYUNCAK AYI',
  'SAAT KULESİ',
  'KUM SAATİ',
  'PUSULA',
  'DÜRBÜN',
  'TELESKOP',
  'OLTA',
  'ÇAPA',
  'CAN SİMİDİ',
  'HAZİNE SANDIĞI',
];

typedef Segment = List<int>;

class SketchGame extends ChangeNotifier {
  SketchGame(this.code, this.host, {this.client, this.nickname = ''}) {
    if (solo) {
      ready = true;
      choose();
    }
  }
  final SupabaseClient? client;
  final String code;
  final bool host;
  final id = roomCode();
  bool get solo => code.isEmpty;
  bool ready = false, closed = false;
  String? issue;
  final String nickname;
  final players = <String, String>{};
  final used = <String>{}, offered = <String>{};
  bool started = false;
  String? owner;
  int get total => players.length * 2;
  bool get ended => started && round >= total;
  String get artist => players.keys.elementAt(round % players.length);
  bool get drawer => solo || (started && !ended && artist == id);

  List<List<String>> get roster => [
    for (final e in players.entries) [e.key, e.value],
  ];
  void launch() {
    if (!host || started || players.length < 2 || players.length > 5) return;
    started = true;
    emit('launch', roster);
    choose();
  }

  void syncRoom(List<Map<String, dynamic>> people) {
    if (closed || issue != null || ended) return;
    final present = <String, String>{};
    final hosts = <String>[];
    for (final p in people) {
      final key = p['id'], name = p['nickname'];
      if (key is! String || key.length != 10) continue;
      present[key] =
          name is String && name.trim().isNotEmpty && name.length <= 32
          ? name.trim()
          : 'Misafir ${key.substring(0, 4)}';
      if (p['host'] == true) hosts.add(key);
    }
    if (!present.containsKey(id)) return;
    if (hosts.length > 1) return fail('Oda kodu kullanımda.');
    if (hosts.isEmpty) {
      if (owner != null) fail('Oda sahibi ayrıldı.');
      return;
    }
    owner = hosts.single;
    if (!host) {
      if (!ready && !started) emit('hello');
      return;
    }
    if (started && players.keys.any((k) => !present.containsKey(k))) {
      emit('cancel');
      fail('Bir oyuncu ayrıldı. Yeni oda kur.');
      return;
    }
    if (!started) {
      players.removeWhere((k, _) => !present.containsKey(k));
      players[id] = present[id]!;
      for (final k in present.keys) {
        if (players.length < 5) players[k] = present[k]!;
      }
      ready = true;
      emit('lobby', roster);
      notifyListeners();
    }
    for (final k in present.keys.where((k) => !players.containsKey(k))) {
      emit('reject', k);
    }
  }

  bool get playing => word != null || letters > 0;
  String? word;
  int round = 0, letters = 0, seconds = 60, score = 0;
  List<String> options = [];
  final lines = <Segment>[], batch = <Segment>[];
  final guesses = <String>[], results = <String>[];
  RealtimeChannel? channel;
  Timer? clock, flush, timeout;
  DateTime? deadline;
  SupabaseClient get db => client ?? Supabase.instance.client;

  void connect() {
    try {
      final c = channel = db.channel('cizelim-v2-$code');
      timeout = Timer(const Duration(seconds: 15), () {
        if (!ready && !closed) {
          fail(
            host ? 'Odaya bağlanılamadı.' : 'Oda bulunamadı. Kodu kontrol et.',
          );
        }
      });
      c
          .onBroadcast(event: 'move', callback: receive)
          .onPresenceSync((_) {
            if (closed || issue != null) return;
            final people = [
              for (final state in c.presenceState())
                for (final p in state.presences) p.payload,
            ];
            syncRoom(people);
          })
          .subscribe((status, error) async {
            if (closed) return;
            if (status == RealtimeSubscribeStatus.subscribed) {
              try {
                await c.track({'id': id, 'host': host, 'nickname': nickname});
              } catch (_) {
                fail('Odaya katılım başarısız.');
              }
            } else {
              fail('Bağlantı kesildi. Odaya tekrar gir.');
            }
          });
    } catch (_) {
      fail('Oyun servisine bağlanılamadı.');
    }
  }

  void fail(String reason) {
    if (closed || issue != null) return;
    if (closed || issue != null) return;
    issue = reason;
    clock?.cancel();
    flush?.cancel();
    timeout?.cancel();
    disconnect();
    notifyListeners();
  }

  void disconnect() {
    final c = channel;
    channel = null;
    if (c != null) {
      unawaited(db.removeChannel(c).then<void>((_) {}, onError: (_) {}));
    }
  }

  Future<void> emit(String type, [Object? data]) async {
    final c = channel;
    if (c == null) return;
    try {
      final status = await c.sendBroadcastMessage(
        event: 'move',
        payload: {'action': type, 'from': id, 'round': round, 'data': data},
      );
      if (status != ChannelResponse.ok) fail('Mesaj gönderilemedi.');
    } catch (_) {
      fail('Bağlantı kesildi.');
    }
  }

  void choose() {
    clock?.cancel();
    flush?.cancel();
    lines.clear();
    batch.clear();
    guesses.clear();
    word = null;
    letters = 0;
    seconds = 60;
    options = [];
    if (drawer) {
      if (solo && words.length - used.length < 3) {
        used.clear();
        offered.clear();
      }
      var pool = words
          .where((w) => !used.contains(w) && !offered.contains(w))
          .toList();
      if (pool.length < 3) {
        offered.clear();
        pool = words.where((w) => !used.contains(w)).toList();
      }
      options = (pool..shuffle()).take(3).toList();
      offered.addAll(options);
    }
    notifyListeners();
  }

  void begin(String value) {
    if (!drawer || !options.contains(value) || playing) return;
    word = value;
    letters = value.replaceAll(' ', '').length;
    emit('start', letters);
    startClock();
  }

  void startClock() {
    deadline = DateTime.now().add(const Duration(seconds: 60));
    clock = Timer.periodic(const Duration(milliseconds: 250), (_) {
      final left = max(
        0,
        (deadline!.difference(DateTime.now()).inMilliseconds / 1000).ceil(),
      );
      if (left == 0 && drawer) {
        finish(false);
        return;
      }
      if (left != seconds) {
        seconds = left;
        notifyListeners();
      }
    });
    notifyListeners();
  }

  void finish(bool won) {
    if (!drawer || word == null) return;
    emit('end', {'answer': word, 'won': won, 'options': options});
    complete(word!, won);
  }

  void complete(String answer, bool won) {
    used.add(answer);
    if (won) score += 10;
    results.insert(
      0,
      '${round + 1}. tur · $answer · ${won
          ? "+10 puan"
          : solo
          ? "Alıştırma"
          : "Pas / süre doldu"}',
    );
    round++;
    choose();
  }

  void draw(Segment s) {
    if (!drawer || !playing || lines.length >= 12000) return;
    lines.add(s);
    if (!solo) {
      batch.add(s);
      if (flush?.isActive != true) {
        flush = Timer(const Duration(milliseconds: 120), () {
          if (batch.isNotEmpty) emit('ink', batch.toList());
          batch.clear();
        });
      }
    }
    notifyListeners();
  }

  void clear() {
    if (!drawer) return;
    batch.clear();
    lines.clear();
    emit('clear');
    notifyListeners();
  }

  void guess(String text) {
    if (drawer ||
        !playing ||
        seconds == 0 ||
        text.trim().isEmpty ||
        text.length > 60) {
      return;
    }
    addGuess('Sen · ${text.trim()}');
    emit('guess', text.trim());
  }

  void addGuess(String s) {
    guesses.insert(0, s);
    if (guesses.length > 30) guesses.removeLast();
    notifyListeners();
  }

  void receive(Map<String, dynamic> m) {
    if (m['payload'] is Map<String, dynamic>) m = m['payload'];
    if (closed || issue != null || ended || solo) return;
    final from = m['from'], data = m['data'], action = m['action'];
    if (from is! String || from == id) return;
    if (host && action == 'hello' && !started && players.containsKey(from)) {
      emit('lobby', roster);
      return;
    }
    if (!host && from == owner) {
      if (action == 'reject' && data == id)
        return fail('Oda dolu veya oyun başladı.');
      if (action == 'cancel') return fail('Bir oyuncu ayrıldı. Yeni oda kur.');
      if (!started &&
          (action == 'lobby' || action == 'launch') &&
          data is List &&
          data.isNotEmpty &&
          data.length <= 5 &&
          data.every(
            (e) => e is List && e.length == 2 && e.every((x) => x is String),
          ) &&
          data.first[0] == owner &&
          data.any((e) => e[0] == id)) {
        players
          ..clear()
          ..addAll({for (final e in data) e[0] as String: e[1] as String});
        ready = true;
        if (action == 'launch' && players.length >= 2) {
          started = true;
          choose();
        } else {
          notifyListeners();
        }
        return;
      }
    }
    if (!started || !players.containsKey(from) || m['round'] != round) return;
    if (action == 'guess' &&
        playing &&
        from != artist &&
        data is String &&
        data.length <= 60 &&
        DateTime.now().isBefore(deadline!)) {
      addGuess('${players[from]} · $data');
      if (drawer && canonical(data) == canonical(word!)) finish(true);
      return;
    }
    if (from != artist || drawer) return;
    if (m['action'] == 'start' &&
        !playing &&
        data is int &&
        data > 0 &&
        data < 40) {
      letters = data;
      startClock();
      return;
    }
    if (!playing) return;
    if (m['action'] == 'end' && data is Map && words.contains(data['answer'])) {
      final choices = data['options'];
      if (choices is List)
        offered.addAll(choices.whereType<String>().where(words.contains));
      complete(data['answer'], data['won'] == true);
    } else if (m['action'] == 'clear') {
      lines.clear();
      notifyListeners();
    } else if (m['action'] == 'ink' && data is List) {
      for (final s in data.take(500)) {
        if (lines.length >= 12000) break;
        if (s is List &&
            s.length == 6 &&
            s.every((v) => v is int && v >= 0 && v <= 1000) &&
            s[4] < 8 &&
            s[5] <= 40) {
          lines.add(List<int>.from(s));
        }
      }
      notifyListeners();
    }
  }

  @override
  void dispose() {
    closed = true;
    timeout?.cancel();
    clock?.cancel();
    flush?.cancel();
    disconnect();
    super.dispose();
  }
}
```
