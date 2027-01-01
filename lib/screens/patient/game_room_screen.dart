import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';
import 'package:supabase_flutter/supabase_flutter.dart' show SupabaseClient;

import 'dart:math' as math;

import 'package:flutter/services.dart' show Clipboard, ClipboardData;
import 'package:material_ui/material_ui.dart';

import 'sketch_game.dart';
import 'game_archive.dart';

const _navy = Color(0xff16192f),
    _card = Color(0xff242b4a),
    _gold = Color(0xffffd34d),
    _orange = Color(0xffff733d),
    _soft = Color(0xffc2cbe5);
const _ink = [
  Color(0xff20243b),
  Color(0xffeb4261),
  Color(0xff386ee8),
  Color(0xff0d996e),
  Color(0xffff9f19),
  Color(0xff8f50df),
  Color(0xff75432b),
  Colors.white,
];

const gameOrigin = String.fromEnvironment(
  'GAME_URL',
  defaultValue: 'https://cizelim-oda-33112.cheekyhedge2048.chatgpt.site/',
);
String? validRoomCode(String? raw) {
  final text = raw?.trim().toUpperCase() ?? '';
  return RegExp(r'^[A-HJ-NP-Z2-9]{10}$').hasMatch(text) ? text : null;
}

Uri gameInvite(String code) {
  if (validRoomCode(code) == null) throw ArgumentError('Geçersiz oda kodu');
  return Uri.parse(gameOrigin)
      .replace(queryParameters: {'oda': validRoomCode(code)!});
}

class GameRoomScreen extends StatelessWidget {
  const GameRoomScreen({
    super.key,
    this.client,
    this.invitation,
    this.patientId,
  });
  final int? patientId;
  final SupabaseClient? client;
  final Uri? invitation;
  @override
  Widget build(BuildContext context) => Theme(
    data: ThemeData.dark().copyWith(
      scaffoldBackgroundColor: _navy,
      appBarTheme: const AppBarTheme(
        backgroundColor: _navy,
        foregroundColor: Colors.white,
      ),
      colorScheme: const ColorScheme.dark(
        primary: _gold,
        onPrimary: _navy,
        surface: _card,
      ),
    ),
    child: _Room(client, invitation, patientId),
  );
}

class _Room extends StatefulWidget {
  const _Room(this.client, this.invitation, this.patientId);
  final int? patientId;
  final SupabaseClient? client;
  final Uri? invitation;
  @override
  State<_Room> createState() => _RoomState();
}

class _RoomState extends State<_Room> {
  final code = TextEditingController(), guess = TextEditingController();
  final nickname = TextEditingController();
  bool invited = false;
  bool showQr = false;
  @override
  void initState() {
    super.initState();
    archiveReady = archive.load();
    final raw = widget.invitation?.queryParameters['oda'];
    if (raw == null) return;
    final parsed = validRoomCode(raw);
    if (parsed == null) {
      error = 'Davet kodu geçersiz. Yeni bir bağlantı iste.';
      return;
    }
    code.text = parsed;
    invited = true;
  }

  Future<void> copy(String text, String notice) async {
    try {
      await Clipboard.setData(ClipboardData(text: text));
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(notice)));
      }
    } catch (_) {
      if (mounted) {
        await showDialog<void>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: const Text('Seçip kopyala'),
            content: SelectableText(text),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('Kapat'),
              ),
            ],
          ),
        );
      }
    }
  }

  Future<void> share(SketchGame g) async {
    final link = gameInvite(g.code).toString();
    try {
      final result = await SharePlus.instance.share(
        ShareParams(
          text: 'Çizelim! Odama katıl 🎨\n$link',
          downloadFallbackEnabled: false,
        ),
      );
      if (result.status != ShareResultStatus.unavailable) return;
    } catch (_) {}
    if (mounted) await copy(link, 'Davet bağlantısı kopyalandı');
  }

  SketchGame? game;
  String? error;
  int color = 0, width = 10;
  Offset? last;
  late final archive = GameArchive(widget.patientId);
  late final Future<void> archiveReady;
  Future<void> saveRound(SketchGame g) async {
    await archiveReady;
    await archive.record(g);
    if (mounted && archive.failed) setState(() {});
  }

  void start(String value, bool host) {
    FocusScope.of(context).unfocus();
    final g = SketchGame(
      value,
      host,
      client: widget.client,
      nickname: nickname.text.trim(),
    );
    invited = false;
    showQr = false;
    g.addListener(update);
    setState(() {
      game = g;
      error = null;
      color = 0;
      last = null;
    });
    if (!g.solo) g.connect();
  }

  int previous = 0;
  void update() {
    if (!mounted) return;
    if (game!.round != previous) {
      previous = game!.round;
      saveRound(game!);
      guess.clear();
      last = null;
      FocusScope.of(context).unfocus();
    }
    setState(() {});
  }

  void leave() {
    final g = game!;

    g.dispose();
    guess.clear();
    previous = 0;
    setState(() => game = null);
  }

  @override
  void dispose() {
    game?.dispose();
    nickname.dispose();
    code.dispose();
    guess.dispose();
    super.dispose();
  }

  Widget standings(SketchGame g) => panel([
    const Text(
      'Puan sıralaması',
      style: TextStyle(color: _gold, fontSize: 18, fontWeight: FontWeight.bold),
    ),
    for (final line in g.ranking)
      Padding(
        padding: const EdgeInsets.only(top: 8),
        child: Text(
          line,
          style: TextStyle(
            color: line.startsWith('1.') ? _gold : Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    const SizedBox(height: 10),
    const Text('İlk bilen +10 • Çizen +5', style: TextStyle(color: _soft)),
  ]);

  Future<void> showResults() async {
    await archiveReady;
    if (!mounted) return;
    final entries = archive.matches.toList();
    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (ctx) => SafeArea(
        child: SizedBox(
          height: MediaQuery.sizeOf(ctx).height * .72,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(18, 0, 18, 24),
            children: [
              const Text(
                'Oyun geçmişi',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              Text(
                archive.failed
                    ? 'Cihaz arşivine erişilemedi.'
                    : widget.patientId == null
                    ? 'Bu oturumdaki sonuçlar'
                    : 'Bu cihazdaki son 50 oyun',
                style: const TextStyle(color: _soft),
              ),
              if (entries.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 24),
                  child: Text('Henüz tamamlanan tur yok.'),
                ),
              for (final m in entries)
                ExpansionTile(
                  initiallyExpanded: m == entries.first,
                  tilePadding: EdgeInsets.zero,
                  leading: const Icon(Icons.emoji_events_rounded, color: _gold),
                  title: Text(m['title']),
                  subtitle: Text(m['date']),
                  children: [
                    for (final row in m['ranking'])
                      ListTile(
                        dense: true,
                        title: Text(row, style: const TextStyle(color: _gold)),
                      ),
                    for (final row in m['results']) ListTile(title: Text(row)),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget action(
    String text,
    IconData icon,
    VoidCallback tap, {
    bool primary = false,
  }) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 5),
    child: DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: _card,
        gradient: primary
            ? const LinearGradient(colors: [_orange, Color(0xffffa248)])
            : null,
      ),
      child: TextButton.icon(
        style: TextButton.styleFrom(
          minimumSize: const Size(double.infinity, 54),
          foregroundColor: primary ? _navy : Colors.white,
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
        ),
        onPressed: tap,
        icon: Icon(icon),
        label: Text(text),
      ),
    ),
  );
  Widget panel(List<Widget> items) => Container(
    padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(24),
      border: Border.all(color: Colors.white12),
      color: const Color(0xff202640),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: items,
    ),
  );
  Widget centerList(List<Widget> children) => LayoutBuilder(
    builder: (context, b) => SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: b.maxHeight),
        child: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 440),
            padding: const EdgeInsets.symmetric(vertical: 14),
            child: Column(mainAxisSize: MainAxisSize.min, children: children),
          ),
        ),
      ),
    ),
  );
  void join() {
    final text = code.text.trim().toUpperCase();
    if (validRoomCode(text) == null) {
      setState(() => error = '10 karakterli oda kodunu gir.');
      return;
    }
    start(text, false);
  }

  Widget lobby() => centerList([
    const SizedBox(
      height: 92,
      width: 230,
      child: CustomPaint(painter: _Doodle()),
    ),
    ShaderMask(
      shaderCallback: (bounds) =>
          const LinearGradient(colors: [_orange, _gold]).createShader(bounds),
      child: const FittedBox(
        child: Text(
          'ÇİZELİM!',
          style: TextStyle(
            fontSize: 49,
            fontWeight: FontWeight.w900,
            color: Colors.white,
            letterSpacing: 1,
          ),
        ),
      ),
    ),
    const Text(
      'Tahmin & Çizim Oyunu',
      style: TextStyle(color: _soft, fontSize: 16),
    ),
    const SizedBox(height: 24),
    TextField(
      controller: nickname,
      maxLength: 16,
      textInputAction: TextInputAction.done,
      decoration: const InputDecoration(
        hintText: 'Takma ad (isteğe bağlı)',
        prefixIcon: Icon(Icons.person_outline),
        counterText: '',
        border: OutlineInputBorder(),
      ),
    ),
    const SizedBox(height: 12),
    if (invited)
      panel([
        const Text(
          'Çizim odasına davet edildin',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        const SizedBox(height: 12),
        Text(
          code.text,
          style: const TextStyle(color: _gold, letterSpacing: 2, fontSize: 20),
        ),
        action('Odaya katıl', Icons.login_rounded, join, primary: true),
        TextButton(
          onPressed: () => setState(() {
            invited = false;
            code.clear();
          }),
          child: const Text('Başka oda seç'),
        ),
      ])
    else
      panel([
        action(
          'Oda oluştur',
          Icons.group_add_rounded,
          () => start(roomCode(), true),
          primary: true,
        ),
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 10),
          child: Text(
            '2–5 kişi • Herkes iki kez çizer.',
            style: TextStyle(color: _soft),
            textAlign: TextAlign.center,
          ),
        ),
        TextField(
          controller: code,
          textCapitalization: TextCapitalization.characters,
          autocorrect: false,
          maxLength: 10,
          textInputAction: TextInputAction.go,
          onSubmitted: (_) => join(),
          onChanged: (_) {
            if (error != null) setState(() => error = null);
          },
          decoration: InputDecoration(
            hintText: 'Oda kodu',
            counterText: '',
            filled: true,
            fillColor: _navy,
            errorText: error,
            prefixIcon: const Icon(Icons.tag_rounded),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        action('Kodla katıl', Icons.login_rounded, join),
      ]),
    const SizedBox(height: 10),
    action('Oyun geçmişi', Icons.history_rounded, showResults),
    action('Tek başıma çiz', Icons.brush_rounded, () => start('', true)),
    const Padding(
      padding: EdgeInsets.symmetric(vertical: 10),
      child: Text(
        'Çizimler ve tahminler odada paylaşılır. Kişisel bilgi yazma.',
        textAlign: TextAlign.center,
        style: TextStyle(color: _soft, fontSize: 12),
      ),
    ),
  ]);
  Widget room(SketchGame g) {
    if (g.issue != null) {
      return centerList([
        const Icon(Icons.wifi_off_rounded, size: 44, color: _orange),
        const SizedBox(height: 16),
        Text(g.issue!, textAlign: TextAlign.center),
        action('Lobiye dön', Icons.home_outlined, leave, primary: true),
      ]);
    }
    if (!g.ready) {
      return centerList([
        const CircularProgressIndicator(),
        const SizedBox(height: 18),
        const Text('Odaya bağlanılıyor…'),
      ]);
    }
    if (g.ended) {
      return centerList([
        const Icon(Icons.emoji_events_rounded, color: _gold, size: 60),
        const Text(
          'Oyun bitti',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        Text(
          '${g.total} tur • Senin puanın: ${g.score}',
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 16),
        standings(g),
        if (archive.failed) const Text('Geçmiş cihaza kaydedilemedi.'),
        for (final result in g.results.reversed)
          Padding(padding: const EdgeInsets.all(6), child: Text(result)),
        action('Ana menü', Icons.home_rounded, leave, primary: true),
      ]);
    }
    if (!g.solo && !g.started) {
      return centerList([
        Text(
          'Oyuncular • ${g.players.length}/5',
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        for (final entry in g.players.entries)
          Text(
            '${entry.value}${entry.key == g.id ? " (sen)" : ""}${entry.key == g.owner ? " ★" : ""}',
            textAlign: TextAlign.center,
          ),
        const SizedBox(height: 12),
        Text(
          g.players.length < 2
              ? 'Başlamak için en az 2 kişi gerekli.'
              : '${g.total} tur • Herkes 2 kez çizer • Tur başına 60 sn',
          textAlign: TextAlign.center,
        ),
        if (g.host && g.players.length >= 2)
          action(
            'Oda hazır • Başlat',
            Icons.play_arrow_rounded,
            g.launch,
            primary: true,
          ),
        if (!g.host)
          const Text(
            'Oda sahibinin başlatması bekleniyor…',
            textAlign: TextAlign.center,
          ),
        const SizedBox(height: 16),
        panel([
          const Text(
            'ODA KODU',
            textAlign: TextAlign.center,
            style: TextStyle(color: _soft, letterSpacing: 2),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 14),
            child: FittedBox(
              child: Text(
                g.code,
                style: const TextStyle(
                  color: _gold,
                  fontSize: 32,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 3,
                ),
              ),
            ),
          ),
          action(
            'Davet bağlantısını paylaş',
            Icons.share_outlined,
            () => share(g),
            primary: true,
          ),
          action(
            'Bağlantıyı kopyala',
            Icons.link,
            () => copy(
              gameInvite(g.code).toString(),
              'Davet bağlantısı kopyalandı',
            ),
          ),
          Wrap(
            alignment: WrapAlignment.center,
            children: [
              TextButton(
                onPressed: () => copy(g.code, 'Oda kodu kopyalandı'),
                child: const Text('Kodu kopyala'),
              ),
              TextButton.icon(
                onPressed: () => setState(() => showQr = !showQr),
                icon: const Icon(Icons.qr_code),
                label: Text(showQr ? 'QR gizle' : 'QR göster'),
              ),
            ],
          ),
          if (showQr)
            Center(
              child: QrImageView(
                data: gameInvite(g.code).toString(),
                size: 200,
                backgroundColor: Colors.white,
                semanticsLabel: 'Odaya katılma bağlantısı',
              ),
            ),
        ]),
        const SizedBox(height: 18),
        const Text(
          'Bağlantıyı bir arkadaşına gönder. Telefonundan Odaya katıl seçeneğine dokunsun. Sen bu ekranı açık tut.',
          style: TextStyle(height: 1.5, color: _soft),
          textAlign: TextAlign.center,
        ),
        TextButton(
          onPressed: () {
            leave();
            start('', true);
          },
          child: const Text('Odadan ayrıl ve tek başına çiz'),
        ),
      ]);
    }
    if (!g.playing) {
      return centerList([
        if (!g.solo) ...[
          Text(
            g.drawer ? 'Çizim sırası sende' : 'Çizen • ${g.players[g.artist]}',
            textAlign: TextAlign.center,
            style: const TextStyle(color: _gold),
          ),
          const SizedBox(height: 12),
        ],
        if (!g.solo && g.round > 0) standings(g),
        if (g.results.isNotEmpty) ...[
          Text(
            g.results.first,
            style: const TextStyle(color: _gold, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
        ],
        Icon(
          g.drawer ? Icons.draw_rounded : Icons.hourglass_top_rounded,
          color: _gold,
          size: 52,
        ),
        const SizedBox(height: 12),
        Text(
          g.drawer ? 'Ne çizmek istersin?' : 'Arkadaşın kelime seçiyor…',
          textAlign: TextAlign.center,
          style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 23),
        ),
        const SizedBox(height: 12),
        Text(
          g.solo
              ? '60 saniyede çizimini tamamla.'
              : g.drawer
              ? 'Sen çiz, diğerleri bilsin. 60 saniyeniz var.'
              : 'Çizimi izleyip kelimeyi tahmin et.',
          style: const TextStyle(color: _soft),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 14),
        for (final w in g.options)
          action(
            w,
            Icons.edit_outlined,
            () => g.begin(w),
            primary: w == g.options.first,
          ),
        if (g.drawer)
          TextButton(onPressed: g.choose, child: const Text('Başka kelimeler')),
      ]);
    }
    return board(g);
  }

  void mark(Offset p, double size) {
    final old = last ?? p;
    int unit(double n) => (n / size * 1000).round().clamp(0, 1000);
    game!.draw([
      unit(old.dx),
      unit(old.dy),
      unit(p.dx),
      unit(p.dy),
      color,
      color == 7 ? 40 : width,
    ]);
    last = p;
  }

  Widget board(SketchGame g) => LayoutBuilder(
    builder: (context, b) {
      final size = math.min(480.0, b.maxWidth - 32);
      return SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 14),
        child: Center(
          child: SizedBox(
            width: size,
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        g.drawer ? g.word! : '${g.letters} harf',
                        style: const TextStyle(
                          color: _gold,
                          fontWeight: FontWeight.w900,
                          fontSize: 20,
                        ),
                      ),
                    ),
                    const Icon(Icons.timer_outlined, size: 18),
                    Text(' ${g.seconds} sn'),
                    if (g.drawer)
                      TextButton(
                        onPressed: () => g.finish(false),
                        child: Text(g.solo ? 'Bitir' : 'Pas'),
                      ),
                  ],
                ),
                LinearProgressIndicator(
                  value: g.seconds / 60,
                  color: g.seconds < 10 ? Colors.redAccent : _gold,
                  backgroundColor: _card,
                ),
                const SizedBox(height: 10),
                if (!g.drawer)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Text(
                      '${g.players[g.artist]} çiziyor',
                      style: TextStyle(color: _soft),
                    ),
                  ),
                ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: ColoredBox(
                    color: Colors.white,
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onPanDown: g.drawer
                          ? (e) {
                              last = null;
                              mark(e.localPosition, size);
                            }
                          : null,
                      onPanUpdate: g.drawer
                          ? (e) => mark(e.localPosition, size)
                          : null,
                      onPanEnd: (_) => last = null,
                      onPanCancel: () => last = null,
                      child: RepaintBoundary(
                        child: CustomPaint(
                          size: Size.square(size),
                          painter: _Ink(g.lines),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                if (g.drawer) ...[
                  Row(
                    children: [
                      for (var i = 0; i < 7; i++)
                        Expanded(
                          child: InkWell(
                            onTap: () => setState(() => color = i),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 6),
                              child: CircleAvatar(
                                radius: 16,
                                backgroundColor: _ink[i],
                                child: color == i
                                    ? const Icon(
                                        Icons.check,
                                        color: Colors.white,
                                        size: 18,
                                      )
                                    : null,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                  Row(
                    children: [
                      const Icon(Icons.brush, size: 17),
                      Expanded(
                        child: Slider(
                          value: width.toDouble(),
                          min: 4,
                          max: 28,
                          divisions: 6,
                          onChanged: (v) => setState(() {
                            width = v.round();
                            if (color == 7) color = 0;
                          }),
                        ),
                      ),
                      TextButton(
                        onPressed: () =>
                            setState(() => color = color == 7 ? 0 : 7),
                        child: Text(
                          'Silgi',
                          style: TextStyle(
                            color: color == 7 ? _gold : Colors.white,
                          ),
                        ),
                      ),
                      IconButton(
                        tooltip: 'Temizle',
                        onPressed: g.clear,
                        icon: const Icon(Icons.delete_outline),
                      ),
                    ],
                  ),
                ] else
                  TextField(
                    controller: guess,
                    maxLength: 60,
                    onSubmitted: (_) => submit(g),
                    textInputAction: TextInputAction.send,
                    decoration: InputDecoration(
                      hintText: 'Tahminini yaz…',
                      filled: true,
                      counterText: '',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      suffixIcon: IconButton(
                        tooltip: 'Gönder',
                        onPressed: () => submit(g),
                        icon: const Icon(Icons.send),
                      ),
                    ),
                  ),
                if (!g.solo) ...[
                  const SizedBox(height: 8),
                  for (final s in g.guesses.take(5))
                    ListTile(
                      dense: true,
                      leading: const Icon(Icons.chat_bubble_outline, size: 17),
                      title: Text(s),
                    ),
                ],
              ],
            ),
          ),
        ),
      );
    },
  );
  void submit(SketchGame g) {
    g.guess(guess.text);
    guess.clear();
  }

  @override
  Widget build(BuildContext context) {
    final g = game;
    return PopScope(
      canPop: g == null,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop && game != null) leave();
      },
      child: Scaffold(
        appBar: AppBar(
          leading: g == null ? null : BackButton(onPressed: leave),
          title: Text(
            g == null
                ? 'Oyun odası'
                : g.solo
                ? 'Alıştırma'
                : !g.started
                ? 'Davet'
                : g.ended
                ? 'Sonuçlar'
                : 'Tur ${g.round + 1}/${g.total} · ${g.score} puan',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          actions: [
            if (g != null && g.started && !g.ended)
              IconButton(
                tooltip: 'Puan sıralaması',
                icon: const Icon(Icons.leaderboard_rounded, color: _gold),
                onPressed: () => showModalBottomSheet<void>(
                  context: context,
                  showDragHandle: true,
                  builder: (_) => SafeArea(
                    child: SingleChildScrollView(child: standings(g)),
                  ),
                ),
              ),
            IconButton(
              tooltip: 'Oyun geçmişi',
              onPressed: showResults,
              icon: const Icon(Icons.history_rounded),
            ),
          ],
        ),
        body: SafeArea(child: g == null ? lobby() : room(g)),
      ),
    );
  }
}

class _Ink extends CustomPainter {
  final List<Segment> lines;
  final int count;
  _Ink(this.lines) : count = lines.length;
  @override
  void paint(Canvas c, Size size) {
    final k = size.width / 1000;
    final p = Paint()..strokeCap = StrokeCap.round;
    for (final s in lines) {
      p.color = _ink[s[4]];
      p.strokeWidth = s[5] * k;
      final a = Offset(s[0] * k, s[1] * k), b = Offset(s[2] * k, s[3] * k);
      if (a == b) {
        c.drawCircle(a, p.strokeWidth / 2, p);
      } else {
        c.drawLine(a, b, p);
      }
    }
  }

  @override
  bool shouldRepaint(_Ink old) => old.count != count || old.lines != lines;
}

class _Doodle extends CustomPainter {
  const _Doodle();
  @override
  void paint(Canvas c, Size size) {
    c.translate(size.width / 2, size.height / 2);
    final p = Paint()
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    c.save();
    c.rotate(-.12);
    c.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(-43, -33, 86, 67),
        const Radius.circular(10),
      ),
      p..color = const Color(0xfffff7df),
    );
    c.drawPath(
      Path()
        ..moveTo(-30, 13)
        ..quadraticBezierTo(-13, -25, 0, 6)
        ..quadraticBezierTo(13, 27, 29, -11),
      p
        ..color = _orange
        ..style = PaintingStyle.stroke
        ..strokeWidth = 5,
    );
    c.restore();
    c.save();
    c.translate(36, -6);
    c.rotate(.65);
    c.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(-8, -36, 16, 62),
        const Radius.circular(4),
      ),
      p
        ..style = PaintingStyle.fill
        ..color = _gold,
    );
    c.drawRect(const Rect.fromLTWH(-8, -26, 16, 6), p..color = _orange);
    c.drawPath(
      Path()
        ..moveTo(-8, 25)
        ..lineTo(0, 40)
        ..lineTo(8, 25)
        ..close(),
      p..color = const Color(0xffffc0a2),
    );
    c.restore();
    for (final a in [
      const Offset(-78, -13),
      const Offset(81, 14),
      const Offset(-59, 29),
    ]) {
      p
        ..color = _gold
        ..strokeWidth = 3;
      c.drawLine(a - const Offset(6, 0), a + const Offset(6, 0), p);
      c.drawLine(a - const Offset(0, 6), a + const Offset(0, 6), p);
    }
    c.drawCircle(const Offset(68, -24), 5, p..color = const Color(0xff6bdac4));
    c.drawCircle(const Offset(-96, 18), 4, p..color = _orange);
  }

  @override
  bool shouldRepaint(_Doodle old) => false;
}
