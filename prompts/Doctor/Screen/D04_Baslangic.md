# D04 · Başlangıç tarihi

[Doktor dizini](../README.md) · [Ortak görünüm](../Rules/01_Gorunum.md) · [Bileşenler](../Layers/Presentation.md) · [Örnek veriler](../Quality/01_Ornek_Veriler.md)

## Görev
`lib/screens/expert/clinician_patient_page.dart` içindeki doktor görünümünü gerçek Flutter bileşenleriyle üret. D01 veya D06 Başlangıç satırı.

## Yerleşim
Açık temalı showDatePicker. Referansta x16 y138. Üst bölüm seçili gün ve kalem simgesi, alt bölüm ay ve ileri geri okları, hafta günleri ve ay ızgarası. Dolu turkuaz daire seçili günü gösterir.

## İçerik ve durum
Yeni kayıtta bugün, düzenlemede mevcut tarih seçili. Alt sağ iptal ve onay. Örnekte test ortamı İngilizce olduğundan Select date ve December 2026 görünür. Bu yazıları elle sabitleme.

## Kabul
Seçim 31.12.2026 ise start_date 2026-12-31 olmalı. İptal tarihi değiştirmez. Tarih değişikliği mevcut bitişi otomatik silmez.

## Görsel referans

![10_Baslangic](../Visual/10_Baslangic.png)

### Flutter referansı · clinician_patient_page.dart

Aşağıdaki kesitteki değerler ve koşullar bağlayıcıdır. İlgili bileşene uygula.

```dart
  Future<void> pick(bool first) async {
    final selected = await showDatePicker(
      context: context,
      initialDate: DateTime.parse(first ? start : end ?? start),
      firstDate: DateTime(1900),
      lastDate: DateTime(2200),
    );
    if (selected == null || !mounted) return;
    final value = selected.toIso8601String().split('T').first;
    setState(() {
      if (first) {
        start = value;
      } else {
        end = value;
      }
    });
  }
```
