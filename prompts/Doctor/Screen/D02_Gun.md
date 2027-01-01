# D02 · Gün seçimi

[Doktor dizini](../README.md) · [Ortak görünüm](../Rules/01_Gorunum.md) · [Bileşenler](../Layers/Presentation.md) · [Örnek veriler](../Quality/01_Ornek_Veriler.md)

## Görev
`lib/screens/expert/clinician_patient_page.dart` içindeki doktor görünümünü gerçek Flutter bileşenleriyle üret. D01 veya D06 içindeki Gün alanı.

## Yerleşim
Alt çizgili DropdownButtonFormField kullan. Üstte Gün etiketi, altta seçilen metin ve sağda aşağı ok. Menü açıldığında aktif satırı vurgula.

## İçerik ve durum
Her gün, Pazartesi, Salı, Çarşamba, Perşembe, Cuma, Cumartesi, Pazar sırasını 0–7 değerlerine eşleştir. Tek seçim yap. Günleri elle yazdırma.

## Kabul
Pazar seçilirse day=7. Menü dışına dokunmak gün ve diğer alanları değiştirmez.

## Görsel referans

![08_Gun](../Visual/08_Gun.png)

### Flutter referansı · clinician_patient_page.dart

Aşağıdaki kesitteki değerler ve koşullar bağlayıcıdır. İlgili bileşene uygula.

```dart
          DropdownButtonFormField<int>(
            initialValue: day,
            decoration: const InputDecoration(labelText: 'Gün'),
            items: [
              for (int i = 0; i < planDays.length; i++)
                DropdownMenuItem(value: i, child: Text(planDays[i])),
            ],
            onChanged: (v) => day = v ?? 0,
```
