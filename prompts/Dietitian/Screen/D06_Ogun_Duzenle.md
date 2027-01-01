# D06 · Öğünü düzenle

[Diyetisyen dizini](../README.md) · [Ortak görünüm](../Rules/01_Gorunum.md) · [Bileşenler](../Layers/Presentation.md) · [Örnek veriler](../Quality/01_Ornek_Veriler.md)

## Görev
`lib/screens/expert/meal_plan_form.dart` içindeki diyetisyen görünümünü gerçek Flutter bileşenleriyle üret. E20 içindeki kendi öğün kartında Düzenle. Mevcut satırı aynı forma aktar.

## Yerleşim
Başlık “Öğünü düzenle”. D01 ile aynı boyutlar ve sırayı kullan. Danışan sabit. Gün, öğün adı, porsiyon, saat, çok satırlı yemek listesi ve kalori dolu gelir.

## İçerik ve durum
Örnekte Her gün, Kahvaltı, 1 porsiyon, 07:00 – 09:00, iki test satırı ve 350. Yalnız kalori değişince diğer alanlar aynı kalır. Geri kaydetmez.

## Kabul
Kaydet aynı id üzerinde güncelleme yapar. E20'de ikinci kart oluşmaz. Başkasının kaydında bu eylem sunulmaz.

## Görsel referans

![13_Duzenle](../Visual/13_Duzenle.png)

### Flutter referansı · meal_plan_form.dart

Aşağıdaki kesitteki değerler ve koşullar bağlayıcıdır. İlgili bileşene uygula.

```dart
  Future<void> save() async {
    if (busy || !form.currentState!.validate()) return;
    setState(() {
      busy = true;
      error = null;
    });
    try {
      final values = inputs.map(
        (key, input) => MapEntry(key, input.text.trim()),
      );
      await widget.repo.save(widget.patient['id'], {
        'day': day,
        for (final e in values.entries)
          e.key: e.value.isEmpty
              ? null
              : e.key == 'calories'
              ? int.parse(e.value)
              : e.value,
      }, widget.row?['id']);
      if (mounted) Navigator.pop(context, true);
    } catch (_) {
      if (mounted) {
        setState(() {
          busy = false;
          error = 'Öğün kaydedilemedi. Bağlantınızı ve danışan onayını kontrol edin.';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text(widget.row == null ? 'Yeni öğün' : 'Öğünü düzenle'),
      backgroundColor: const Color(0xff14532d),
      foregroundColor: Colors.white,
    ),
```
