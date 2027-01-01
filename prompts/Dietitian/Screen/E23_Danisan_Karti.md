# E23 · Aktif Danışanlarım kartı

[Diyetisyen dizini](../README.md) · [Ortak görünüm](../Rules/01_Gorunum.md) · [Bileşenler](../Layers/Presentation.md) · [Örnek veriler](../Quality/01_Ornek_Veriler.md)

## Görev
`lib/screens/expert/clinician_panel.dart` içindeki diyetisyen görünümünü gerçek Flutter bileşenleriyle üret. E19 içinde her onaylı danışan için bir kart. Ayrı detay sayfası oluşturma.

## Yerleşim
Ortak beyaz kart içine 14 dp pay. Sol üst baş harf avatarı, 12 dp sonra 17 sp kalın kullanıcı adı, sağda #2256AC zarf ve “Mesaj gönder” açıklaması. 8 dp altında sağlık notu #A52943, null ise blueGrey “Sağlık notu girilmemiş”. E-posta yalnız doluysa görünür.

## İçerik ve durum
Boy cm, kilo kg, cinsiyet ve doğum tarihi sırasıyla kompakt Chip. Arka plan #EEF7FA, kenarlıksız, Wrap aralığı 8, satır aralığı 4. Divider altında restaurant simgeli “Yemek Çizelgesi” ve medication_outlined simgeli “İlaç Planları”.

## Kabul
Zarf E31, ilk düğme E20, ikinci E21 açar. “Deneme” için 170 cm, 65 kg ve 01.01.2000 görülmeli. “Yeni hasta” kartında eksik alanlar boş etiket üretmemeli.

## Görsel referans

![01_Panel](../Visual/01_Panel.png)

![20_Onay_Sonrasi](../Visual/20_Onay_Sonrasi.png)

### Flutter referansı · clinician_panel.dart

Aşağıdaki kesitteki değerler ve koşullar bağlayıcıdır. İlgili bileşene uygula.

```dart
  Widget patientCard(RecordData p) => tile(
    Padding(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              avatar(p),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  p['username'],
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              IconButton(
                tooltip: 'Mesaj gönder',
                onPressed: () => open(p, 4),
                icon: const Icon(Icons.mail_outline, color: Color(0xff2256ac)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            p['health_info'] ?? 'Sağlık notu girilmemiş',
            style: TextStyle(
              color: p['health_info'] == null
                  ? Colors.blueGrey
                  : const Color(0xffa52943),
            ),
          ),
          if (p['email'] != null) Text(p['email']),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: [
              for (final label in [
                if (p['height'] != null) "${p['height']} cm",
                if (p['weight'] != null) "${p['weight']} kg",
                if (p['gender'] != null) p['gender'],
                if (p['birth_date'] != null) dateLabel(p['birth_date']),
              ])
                Chip(
                  label: Text(label),
                  visualDensity: VisualDensity.compact,
                  backgroundColor: const Color(0xffeef7fa),
                  side: BorderSide.none,
                ),
            ],
          ),
          const Divider(),
          Wrap(
            children: [
              TextButton.icon(
                onPressed: () => open(p, 2),
                icon: Icon(diet ? Icons.restaurant : Icons.medication_outlined),
                label: Text(diet ? 'Yemek Çizelgesi' : 'İlaç Yönetimi'),
              ),
              TextButton.icon(
                onPressed: () => open(p, 3),
                icon: Icon(diet ? Icons.medication_outlined : Icons.restaurant),
                label: Text(diet ? 'İlaç Planları' : 'Yemek Planı'),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}
```
