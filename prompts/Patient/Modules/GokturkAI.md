# Yerel sohbet ve arşiv

Hasta kimliğiyle ayrılan güvenli cihaz deposunda gokturk.v1.{patientId} anahtarını kullan. Yeni sohbet açarken önceki konuşmaları koru. Kullanıcının yazdığı soru ve yalnız son üç soru-yanıt çifti yerel servise gider. Ağ hatasında yanıt uydurma. Kullanıcının sorusunu yeniden deneyebilmesi için koru. Favori, silme ve arşiv yükleme hatalarını ayrı ele al. Cihazda kaydetme başarısızsa “Değişiklik cihaza kaydedilemedi.” göster.

Örnek görsel üretiminde ask bağımlılığı yerine sabit test yanıtı ver. Gerçek servise soru gönderme.


### Flutter referansı · gokturk_chat.dart

Aşağıdaki kesitteki değerler ve koşullar bağlayıcıdır. İlgili bileşene uygula.

```dart
  Future<void> send() async {
    final q = input.text.trim();
    if (busy || q.isEmpty) return;
    if (q.runes.length > 300) {
      setState(() => error = 'Sorunu 300 karaktere kısalt.');
      return;
    }
    setState(() {
      pending = q;
      error = null;
      input.clear();
    });
    if (scroll.hasClients) scroll.jumpTo(0);
    try {
      final contextTurns = current.turns.reversed
          .take(3)
          .map((p) => [p.first, String.fromCharCodes(p.last.runes.take(1000))])
          .toList()
          .reversed
          .toList();
      final answer = await widget.ask(q, contextTurns);
      if (!mounted) return;
      current.turns.add([q, answer]);
      current.date = DateTime.now();
      threads.remove(current);
      threads.insert(0, current);
      pending = null;
      await save();
    } catch (_) {
      if (!mounted) return;
      input.text = q;
      setState(() {
        pending = null;
        error =
            'Yanıt alınamadı. GöktürkAI bağlantısını kontrol edip tekrar dene.';
      });
    }
  }

```
