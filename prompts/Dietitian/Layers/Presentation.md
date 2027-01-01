# Ortak bileşenler

ClinicianPanel üzerinden üst ve alt çubukları paylaş. Liste yüklenirken merkezde dairesel ilerleme göster. Yükleme başarısızsa “Panel yüklenemedi. Tekrar dene” ve refresh simgesi. Boş liste mesajını beyaz kart içine 18 dp payla yerleştir.

Bölüm başlığından önce 24, sonra 12 dp boşluk. Soldaki 4 × 20 dp çizgi varsayılan #14964B, gelen mesajlarda #EB930A. Çizgiden sonra 9 dp, 17 sp kalın #10192C başlık, sağ uçta kalın sayı. Beyaz kartlar 16 dp köşe, #E0E7EF ince kenar, sıfır gölge ve 10 dp alt marj. Avatar #D6F9E5 üstünde #14532D büyük ilk harf. Metin ve simgeler taşmamalı. Detay ekranlarındaki standart Card biçimini bu panel kartıyla değiştirme.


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
  );
  Widget heading(String title, int count, {Color color = _cyan}) => Padding(
    padding: const EdgeInsets.only(top: 24, bottom: 12),
    child: Row(
      children: [
        Container(
          height: 20,
          width: 4,
          color: diet && color == _cyan ? const Color(0xff14964b) : color,
        ),
        const SizedBox(width: 9),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: _navy,
            ),
          ),
        ),
        Text('$count', style: const TextStyle(fontWeight: FontWeight.bold)),
      ],
    ),
  );
  Widget tile(Widget child) => Card(
    color: Colors.white,
    elevation: 0,
    margin: const EdgeInsets.only(bottom: 10),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
      side: const BorderSide(color: Color(0xffe0e7ef)),
    ),
    child: child,
  );
  Widget empty(String text) =>
      tile(Padding(padding: const EdgeInsets.all(18), child: Text(text)));
  Widget avatar(RecordData p) => CircleAvatar(
    backgroundColor: diet ? const Color(0xffd6f9e5) : const Color(0xffdceafe),
    foregroundColor: diet ? bar : const Color(0xff2053ad),
    child: Text((p['username'] as String).characters.first.toUpperCase()),
  );
```
