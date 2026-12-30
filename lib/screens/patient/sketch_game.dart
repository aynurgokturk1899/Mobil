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
];

typedef Segment = List<int>;

class SketchGame extends ChangeNotifier {
  SketchGame(this.code, this.host, {this.client}) {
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
  String? peer;
  bool get drawer => solo || (round.isEven == host);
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
      final c = channel = db.channel('cizelim-v1-$code');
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
            if (!people.any((p) => p['id'] == id)) return;
            final others = people.where((p) => p['id'] != id).toList();
            if (peer != null && others.any((p) => p['id'] == peer)) return;
            if (others.length > 1 || others.any((p) => p['host'] == host)) {
              fail('Oda dolu veya kod kullanımda.');
              return;
            }
            if (others.isEmpty) {
              if (peer != null) {
                fail('Diğer oyuncu ayrıldı.');
                return;
              }
              if (host) {
                ready = true;
                notifyListeners();
              }
              return;
            }
            final next = others.first['id'];
            if (next is! String || peer == next) return;
            if (peer != null) {
              fail('Oyuncu değişti. Odayı yeniden kur.');
              return;
            }
            peer = next;
            ready = true;
            choose();
          })
          .subscribe((status, error) async {
            if (closed) return;
            if (status == RealtimeSubscribeStatus.subscribed) {
              try {
                await c.track({'id': id, 'host': host});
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
    if (c == null || peer == null) return;
    try {
      final status = await c.sendBroadcastMessage(
        event: 'move',
        payload: {
          'action': type,
          'from': id,
          'to': peer,
          'round': round,
          'data': data,
        },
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
    options = drawer ? ((words.toList()..shuffle()).take(3).toList()) : [];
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
    emit('end', {'answer': word, 'won': won});
    complete(word!, won);
  }

  void complete(String answer, bool won) {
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
    addGuess(text.trim());
    emit('guess', text.trim());
  }

  void addGuess(String s) {
    guesses.insert(0, s);
    if (guesses.length > 30) guesses.removeLast();
    notifyListeners();
  }

  void receive(Map<String, dynamic> m) {
    if (m['payload'] is Map<String, dynamic>) m = m['payload'];
    if (closed ||
        issue != null ||
        peer == null ||
        m['from'] != peer ||
        m['to'] != id ||
        m['round'] != round) {
      return;
    }
    final data = m['data'];
    if (drawer) {
      if (m['action'] == 'guess' &&
          word != null &&
          data is String &&
          data.length <= 60 &&
          DateTime.now().isBefore(deadline!)) {
        addGuess(data);
        if (canonical(data) == canonical(word!)) finish(true);
      }
      return;
    }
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
