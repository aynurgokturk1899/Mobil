# E36 · Çizim ve tahmin

[Oyun kuralları](../Modules/Cizim_Oyunu.md) · [Doğrulama](../Quality/03_Oyun.md)

## Uygulama görevi

Çizerde seçilen kelime, diğerlerinde boşluksuz harf sayısı görünür. Kalan saniyeyi ve ilerleme çubuğunu aynı saatten besle. Son 10 saniyenin altında uyarı rengi kullan. Kare beyaz tuvalde dokunuşu nokta, sürüklemeyi yuvarlak uçlu çizgi yap. Çizgileri 0–1000 aralığında normalize et.

Çizere yedi renk, kalınlık, beyaz silgi, temizleme ve Pas ver. Alıştırmada Pas yerine Bitir göster. Diğer oyuncularda çizerin adı, en çok 60 karakterli tahmin alanı ve gönderme eylemi olsun. En yeni beş tahmini göster. Doğru cevapta yalnız bir kez 10 takım puanı ekle. Son turda E37 aç.

## Flutter görünümü

390 × 844 dp, DPR 1 ve metin ölçeği 1 ile karşılaştır. E13 içindeki tema ve ortak bileşenleri kullan. Küçük ekranda içeriği kaydırılabilir tut.

![Çizim ve tahmin](../Visual/12_Tuval.png)

## game_room_screen.dart referansı


```dart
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
```
