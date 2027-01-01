# E05 · Profilimi düzenle • _PatientProfile

[Hasta paketi](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Ortak bileşenler](../Layers/Presentation.md)

## Görev ve giriş
Mevcut Flutter görünümünü yeniden üret. [E04](E04_Hasta_Profil_Karti.md) → [E05](E05_Hasta_Profili_Duzenle.md). Kaydetme sonrası [E07](E07_Hasta_Portali.md) yenilenir. E-posta işlemi [E30](E30_Eposta_Degistir.md) diyaloğudur.

Kaynak bileşenler `lib/screens/patient/patient_profile.dart`, `lib/screens/auth/contact_fields.dart`.

## Yerleşim
#F1F8F6 zemin, #10534F üst çubuk, beyaz geri oku. “Kişisel bilgiler” kartında kişi simgesi, Kullanıcı adı, Telefon No ve Doğum Tarihi bulunur. Mevcut değerleri doldur.

#15703B kalp simgeli “Sağlık bilgileri” bölümünde Boy (cm) ve Kilo (kg) yan yana, altında çok satırlı Sağlık notu. Ondalık virgülü kabul et. #1D55AF zarflı “Giriş e-postası” bölümünde adres ve “E-postayı değiştir”.

## Eylemler ve görsel durumlar
En altta onay simgeli “Değişiklikleri kaydet”. İşlem sırasında “İşleniyor…”. Kullanıcı adı en az üç karakter, dolu boy ve kilo pozitif olmalı. Yetki alanı sunma.

## Ölçü ve örnek durum
Üç beyaz bölümün köşesi 18, sol renk şeridi 3, iç pay ve alt marj 16 dp. Başlık simgesinden 10 dp sonra 18 sp kalın yazı. Alanlar üstten 16 dp aralıklı. 390 dp görünümde ilk bölüm y72, ikinci y362 ve üçüncü y628. Alt sabit düğme x16 y782, genişlik 358, yükseklik 50. Telefon isteğe bağlı, + işareti ve 10–15 rakam. Tarih seçici temizlenebilir.

## Kabul testi
Çakışmada “Kullanıcı adı veya telefon zaten kayıtlı.” görünür. Girdiler kaybolmaz. Başarıda “Profil güncellendi.” görünür.

390 × 844 dp örneğiyle karşılaştır. Sonra 320 dp genişlikte ve 1,3 yazı ölçeğinde dene. Yatay taşma, erişilemeyen eylem veya içeriği örten alt çubuk bırakma.

## Görsel referans

![02_Profil](../Visual/02_Profil.png)

### Flutter referansı · patient_profile.dart

Aşağıdaki kesitteki değerler ve koşullar bağlayıcıdır. İlgili bileşene uygula.

```dart
  Widget field(
    String key,
    String label,
    IconData icon, {
    bool measurement = false,
  }) {
    double? number(String s) => double.tryParse(s.replaceAll(',', '.'));
    return TextFormField(
      initialValue:
          widget.row[key]?.toString() ??
          (key == 'username' ? widget.user.fullName : ''),
      maxLines: key == 'health_info' ? 3 : 1,
      keyboardType: measurement
          ? const TextInputType.numberWithOptions(decimal: true)
          : null,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
      validator: (input) {
        final s = input!.trim();
        if (key == 'username' && s.length < 3) return 'En az 3 karakter girin';
        if (measurement && s.isNotEmpty) {
          final n = number(s);
          if (n == null || !n.isFinite || n <= 0) return 'Pozitif sayı girin';
        }
        return null;
      },
      onSaved: (input) {
        final s = input!.trim();
        values[key] = s.isEmpty
            ? null
            : measurement
            ? number(s)
            : s;
      },
    );
  }

  Widget section(
    String title,
    IconData icon,
    Color color,
    List<Widget> children,
  ) => Container(
    margin: const EdgeInsets.only(bottom: 16),
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      border: Border(left: BorderSide(color: color, width: 3)),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Icon(icon, color: color),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  color: color,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        for (final child in children)
          Padding(padding: const EdgeInsets.only(top: 16), child: child),
      ],
    ),
  );

  @override
```

### Flutter referansı · contact_fields.dart

Aşağıdaki kesitteki değerler ve koşullar bağlayıcıdır. İlgili bileşene uygula.

```dart
import 'package:material_ui/material_ui.dart';

class ContactFields extends StatelessWidget {
  const ContactFields({
    super.key,
    required this.phone,
    required this.birth,
    required this.date,
    required this.onDate,
  });
  final TextEditingController phone, birth;
  final DateTime? date;
  final ValueChanged<DateTime?> onDate;

  static String display(DateTime? d) => d == null
      ? ''
      : '${d.day.toString().padLeft(2, "0")}.${d.month.toString().padLeft(2, "0")}.${d.year}';

  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(borderRadius: BorderRadius.circular(12));
    return Column(
      children: [
        TextFormField(
          controller: phone,
          keyboardType: TextInputType.phone,
          decoration: InputDecoration(
            labelText: 'Telefon No (isteğe bağlı)',
            prefixIcon: const Icon(Icons.phone_outlined),
            border: border,
          ),
          validator: (s) =>
              s == null ||
                  s.trim().isEmpty ||
                  RegExp(r'^\+?[0-9]{10,15}$').hasMatch(s.trim())
              ? null
              : '10–15 rakam girin',
        ),
        const SizedBox(height: 16),
        TextFormField(
          controller: birth,
          readOnly: true,
          decoration: InputDecoration(
            labelText: 'Doğum Tarihi (isteğe bağlı)',
            prefixIcon: const Icon(Icons.calendar_month),
            border: border,
            suffixIcon: date == null
                ? null
                : IconButton(
                    tooltip: 'Tarihi temizle',
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      birth.clear();
                      onDate(null);
                    },
                  ),
          ),
          onTap: () async {
            final d = await showDatePicker(
              context: context,
              firstDate: DateTime(1900),
              lastDate: DateTime.now(),
              initialDate: date ?? DateTime(2000),
              helpText: 'Doğum tarihi seçin',
              cancelText: 'İptal',
              confirmText: 'Seç',
            );
            if (context.mounted && d != null) {
              birth.text = display(d);
              onDate(d);
            }
          },
        ),
      ],
    );
  }
}
```
