# D08 · Zorunlu alan ve tarih hataları

[Doktor dizini](../README.md) · [Ortak görünüm](../Rules/01_Gorunum.md) · [Bileşenler](../Layers/Presentation.md) · [Örnek veriler](../Quality/01_Ornek_Veriler.md)

## Görev
`lib/screens/expert/clinician_patient_page.dart` içindeki doktor görünümünü gerçek Flutter bileşenleriyle üret. Boş formu gönder veya başlangıçtan erken bitiş seçip kaydet.

## Yerleşim
Boş ilaç adı ve dozda etiket, alt çizgi ve “Bu alan gerekli” kırmızı. Açıklamada hata yok. İki alan hatasında Kaydet y544'e kayar. Boşluklardan oluşan değerleri reddet.

## İçerik ve durum
Başlangıç 31.12.2026 ve bitiş 15.12.2026 olsun. Bitiş satırının altında “Bitiş tarihi başlangıçtan önce olamaz.” göster. Kaydet düğmesi örnekte y524. Formu kapatma.

## Kabul
Hatalı girişte repository çağrısı yapılmaz. Hatalı bitişi temizleyip kaydetmek mümkün olmalı. Yazılan ad, doz ve açıklama silinmemeli.

## Görsel referans

![07_Zorunlu](../Visual/07_Zorunlu.png)

![23_Tarih_Hatasi](../Visual/23_Tarih_Hatasi.png)

### Flutter referansı · clinician_patient_page.dart

Aşağıdaki kesitteki değerler ve koşullar bağlayıcıdır. İlgili bileşene uygula.

```dart
  Future<void> save() async {
    if (busy || !form.currentState!.validate()) return;
    if (end != null && end!.compareTo(start) < 0) {
      setState(() => error = 'Bitiş tarihi başlangıçtan önce olamaz.');
      return;
    }
    setState(() => busy = true);
    try {
      await widget.repo.save(widget.patient['id'], {
        ...values,
        'day': day,
        'period': time,
        'start_date': start,
        'end_date': end,
      }, widget.row?['id']);
      if (mounted) Navigator.pop(context, true);
    } catch (_) {
      if (mounted) {
        setState(() {
          busy = false;
          error =
              'Plan kaydedilemedi. Bağlantıyı ve hasta onayını kontrol edin.';
        });
      }
    }
  }

```
