# E15A · Onay ve mesaj sayaçları

[Doktor dizini](../README.md) · [Ortak görünüm](../Rules/01_Gorunum.md) · [Bileşenler](../Layers/Presentation.md) · [Örnek veriler](../Quality/01_Ornek_Veriler.md)

## Görev
`lib/screens/expert/clinician_panel.dart` içindeki doktor görünümünü gerçek Flutter bileşenleriyle üret. E15 karşılama bölümünün hemen altı. Yeni rota ekleme.

## Yerleşim
Eşit genişlikte iki Expanded. Örnek genişlik 174, aralık 10, yükseklik yaklaşık 115. Köşeler 18, dolgular 14 dp. Solda #10192C–#213755, sağda #A54A05–#C06A04 yatay gradyan.

## İçerik ve durum
Sol üstte #69E3A3 task_alt, diğerinde beyaz mail_outline. 14 dp sonra 13 sp beyaz etiket ve 4 dp sonra 18 sp kalın beyaz değer. “Onay Bekleyenler” altında “1 yeni istek”, “Hasta Mesajları” altında “1 mesaj”.

## Kabul
Kartın tamamına InkWell uygula. Sol tab 1, sağ tab 4 açar. Rozet sayısını toplam mesaj sayısı yerine kullanma.

## Görsel referans

![01_Panel](../Visual/01_Panel.png)

### Flutter referansı · clinician_panel.dart

Aşağıdaki kesitteki değerler ve koşullar bağlayıcıdır. İlgili bileşene uygula.

```dart
  Widget metric(
    int index,
    IconData icon,
    String title,
    String value,
    Color start,
    Color end,
  ) => Expanded(
    child: Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [start, end]),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: () => select(index),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  icon,
                  color: index == 1 ? const Color(0xff69e3a3) : Colors.white,
                ),
                const SizedBox(height: 14),
                Text(
                  title,
                  style: const TextStyle(color: Colors.white, fontSize: 13),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
```
