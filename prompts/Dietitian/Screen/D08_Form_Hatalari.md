# D08 · Alan doğrulama durumları

[Diyetisyen dizini](../README.md) · [Ortak görünüm](../Rules/01_Gorunum.md) · [Bileşenler](../Layers/Presentation.md) · [Örnek veriler](../Quality/01_Ornek_Veriler.md)

## Görev
`lib/screens/expert/meal_plan_form.dart` içindeki diyetisyen görünümünü gerçek Flutter bileşenleriyle üret. Yeni öğünde boş gönderim veya düzenlemede geçersiz kalori.

## Yerleşim
Hatalı alanın sınırı ve etiketi kırmızı olur. Altına bir hata satırı açılır. Boş Öğün adı ve Porsiyon için ayrı “Bu alan gerekli” yaz. İki hatada Kaydet başlangıcı y760'a iner.

## İçerik ve durum
Negatif, kesirli veya sınır üstü kaloriyi “Sıfır veya pozitif tam sayı girin” ile reddet. Diğer alanları silme. Doğrulama Kaydet sırasında yapılır, eski hatalar yeniden doğrulamaya kadar kalabilir.

## Kabul
−1 ile sunucu çağrısı olmamalı. 0 veya boş değer geçerli. Hatalı form kaydırılabilmeli, klavyede Kaydet erişilebilir olmalı.

## Görsel referans

![07_Zorunlu_Alanlar](../Visual/07_Zorunlu_Alanlar.png)

![23_Kalori_Hatasi](../Visual/23_Kalori_Hatasi.png)

### Flutter referansı · meal_plan_form.dart

Aşağıdaki kesitteki değerler ve koşullar bağlayıcıdır. İlgili bileşene uygula.

```dart
  String? error;

  String? validate(String key, String? value) {
    final text = value?.trim() ?? '';
    if ((key == 'meal_name' || key == 'portion') && text.isEmpty) {
      return 'Bu alan gerekli';
    }
    if (key == 'calories' && text.isNotEmpty) {
      final number = int.tryParse(text, radix: 10);
      if (number == null || number < 0 || number > 2147483647) {
        return 'Sıfır veya pozitif tam sayı girin';
      }
    }
    return null;
  }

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

```
