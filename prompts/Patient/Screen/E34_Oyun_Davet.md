# E34 · Davet ve bekleme odası

[Oyun kuralları](../Modules/Cizim_Oyunu.md) · [Doğrulama](../Quality/03_Oyun.md)

## Uygulama görevi

Bağlanırken yükleme, başarısızlıkta açıklama ve geri dönüş göster. Lobiye girince üst başlık Davet olsun. Oyuncular • n/5 altında sırayla her oyuncuya bir satır ayır. Kendine (sen), oda sahibine ★ ekle. Örnekte Ada, Ece ve Can ile 6 tur görünür.

Tek oyuncuda başlatma eylemini gizle. 2–5 kişide toplam turu yaz. Yalnız kurucuya Oda hazır • Başlat düğmesini ver. Misafire bekleme metni göster. Yeni katılımcı geldiğinde otomatik başlatma. Kodu büyük, harf aralıklı göster. Paylaş, bağlantı kopyala, kod kopyala ve QR aç/kapat eylemlerini ayrı tut. QR ve paylaşılan URL aynı olmalı. Paylaşım kullanılamazsa bağlantıyı panoya kopyala. Oyun başlayınca E35'e geç.

## Flutter görünümü

390 × 844 dp, DPR 1 ve metin ölçeği 1 ile karşılaştır. E13 içindeki tema ve ortak bileşenleri kullan. Küçük ekranda içeriği kaydırılabilir tut.

![Davet ve bekleme odası](../Visual/17_Davet.png)

## game_room_screen.dart referansı


```dart
  Future<void> copy(String text, String notice) async {
    try {
      await Clipboard.setData(ClipboardData(text: text));
      if (mounted)
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(notice)));
    } catch (_) {
      if (mounted)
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
  final history = <String>[];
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
```
