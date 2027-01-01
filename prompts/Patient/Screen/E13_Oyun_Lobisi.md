# E13 · Oyun odası

[Oyun kuralları](../Modules/Cizim_Oyunu.md) · [Doğrulama](../Quality/03_Oyun.md)

## Uygulama görevi

Hasta portalında Oyun sekmesinden aç. Web misafiri doğrudan bu görünüme gelir. Koyu zeminde çizim simgesi, degrade ÇİZELİM!, alt başlık ve en fazla 16 karakterli isteğe bağlı takma ad alanını sırala. Normal girişte Oda oluştur, kod alanı, Kodla katıl ve Tek başıma çiz eylemlerini koru. Tek kişilik seçim doğrudan E35 açar.

Davet adresindeki oda parametresini kırp ve büyük harfe çevir. Tam 10 karakter kabul et. I, O, 0 ve 1 geçersizdir. ABCDE23456 için kodu ve Odaya katıl eylemini göster. Kullanıcı dokunana kadar odaya bağlanma. Geçersiz bağlantıda elle girişe izin ver. ABC234 ile “10 karakterli oda kodunu gir.” hatasını doğrula.

## Flutter görünümü

390 × 844 dp, DPR 1 ve metin ölçeği 1 ile karşılaştır. E13 içindeki tema ve ortak bileşenleri kullan. Küçük ekranda içeriği kaydırılabilir tut.

![Oyun odası](../Visual/07_Oyun.png)

## game_room_screen.dart referansı


```dart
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
  const GameRoomScreen({super.key, this.client, this.invitation});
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
    child: _Room(client, invitation),
  );
}

  void initState() {
    super.initState();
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
            IconButton(
              tooltip: 'Tur geçmişi',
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
```
