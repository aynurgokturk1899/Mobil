# D05 · Bitiş tarihi ve temizleme

[Doktor dizini](../README.md) · [Ortak görünüm](../Rules/01_Gorunum.md) · [Bileşenler](../Layers/Presentation.md) · [Örnek veriler](../Quality/01_Ornek_Veriler.md)

## Görev
`lib/screens/expert/clinician_patient_page.dart` içindeki doktor görünümünü gerçek Flutter bileşenleriyle üret. Bitiş tarihi seç satırına dokun.

## Yerleşim
D04 ile aynı görünümü kullan. Önceden seçilmiş bitiş yoksa başlangıç tarihinin ayı ve günü vurgulanır. Bitiş zorunlu değildir.

## İçerik ve durum
Onaydan sonra “Bitiş: 15.12.2026” biçiminde göster. Satırın sağında clear simgesi. Temizle basıldığında tarih null olur ve “Bitiş tarihi seç” geri gelir.

## Kabul
Başlangıçla aynı gün kabul edilir. Daha erken tarih seçilebilse de kaydetme anında D08 görünür. İptal diğer alanları etkilemez.

## Görsel referans

![21_Bitis](../Visual/21_Bitis.png)

### Flutter referansı · clinician_patient_page.dart

Aşağıdaki kesitteki değerler ve koşullar bağlayıcıdır. İlgili bileşene uygula.

```dart
          ListTile(
            title: const Text('Başlangıç'),
            trailing: Text(dateLabel(start)),
            onTap: () => pick(true),
          ),
          ListTile(
            title: Text(
              end == null ? 'Bitiş tarihi seç' : 'Bitiş: ${dateLabel(end!)}',
            ),
            onTap: () => pick(false),
            trailing: end == null
                ? null
                : IconButton(
                    onPressed: () => setState(() => end = null),
                    icon: const Icon(Icons.clear),
                  ),
          ),
          if (error != null)
            Text(
```
