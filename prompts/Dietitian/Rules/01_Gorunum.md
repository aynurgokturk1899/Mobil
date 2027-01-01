# Diyetisyen • Görsel sözleşme

Mevcut Flutter uygulamasında Material 3 açık tema, ColorScheme.fromSeed(seedColor: Color(0xFF0D9488)), material_ui ve kilit dosyasındaki sürümleri kullan. Türkçe karakterleri ve düğme yazılarını koru. 390 × 844 dp, 1.0 yazı ölçeği ve piksel oranı 1 ile karşılaştır. Testte sistem çubuğu payı sıfır. Cihazda SafeArea payını bir kez uygula. Genel yazı Roboto. Yalnız karşılama adı serif. Simgeler Material Icons. Kendi logonu, profil fotoğrafını, yeni sekme veya kayan düğme ekleme.

## Panel çerçevesi
Zemin #F4FBF6. Üst çubuk y0–56, alt çubuk y774–844, ikisi de #14532D. Solda x16, beyaz 19 sp kalın başlık. Sağda 48 dp merkez aralığıyla Bildirimler, Yenile, Çıkış yap. Zil notifications_none_rounded, diğerleri refresh, logout. Zilde ve Mesajlar hedefinde toplam okunmamış sayısını aynı kaynaktan al. Sıfırsa rozeti kaldır.

Alt çubuk yüksekliği 70 dp. Beş eşit hedefin orta noktaları x39,117,195,273,351. Etiketler 11 sp. Seçili simge ve yazı beyaz, diğerleri white70. Seçili kapsül #16834A. Sekme başlığı ve alt etiket farklı olabilir.

| Sıra | Alt etiket | Üst başlık | Simge |
|---|---|---|---|
| 0 | Ana Sayfa | Diyetisyen Paneli | home_outlined |
| 1 | Onaylar | Onay İstekleri | how_to_reg_outlined |
| 2 | Yemekler | Yemek Çizelgesi | restaurant_outlined |
| 3 | İlaçlar | İlaç Planları | medication_outlined |
| 4 | Mesajlar | Mesajlar | mail_outline |

Sekmelerde liste üst ortalı, maksimum 760 dp. Dış pay sol 16, üst 20, sağ 16, alt 30. Tek sütun. AlwaysScrollableScrollPhysics, RefreshIndicator ve ValueKey(tab) kullan. Ayrıntıya geçişte panel çubuklarını kaldır. Alt sayfalarda AppBar varsayılan açık yüzey, öğün formunda koyu yeşil, konuşmada mavi olsun. Düzen genişliğe uyarlansın. Örnek koordinatları sabit konumlandırma için kullanma.


### Flutter referansı · clinician_panel.dart

Aşağıdaki kesitteki değerler ve koşullar bağlayıcıdır. İlgili bileşene uygula.

```dart
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: diet ? const Color(0xfff4fbf6) : const Color(0xfff4f7fb),
    appBar: AppBar(
      backgroundColor: bar,
      foregroundColor: Colors.white,
      title: Text(
        titles[tab],
        style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
      ),
      actions: [
        IconButton(
          tooltip: 'Bildirimler',
          onPressed: notifications,
          icon: MessageBadge(inbox, Icons.notifications_none_rounded),
        ),
        IconButton(
          onPressed: refresh,
          tooltip: 'Yenile',
          icon: const Icon(Icons.refresh),
        ),
        IconButton(
          onPressed: widget.logout,
          tooltip: 'Çıkış yap',
          icon: const Icon(Icons.logout),
        ),
      ],
    ),
    bottomNavigationBar: NavigationBarTheme(
      data: NavigationBarThemeData(
        backgroundColor: bar,
        indicatorColor: diet
            ? const Color(0xff16834a)
            : const Color(0xff123e53),
        iconTheme: WidgetStateProperty.resolveWith(
          (s) => IconThemeData(
            color: s.contains(WidgetState.selected)
                ? (diet ? Colors.white : _cyan)
                : Colors.white70,
          ),
        ),
        labelTextStyle: WidgetStateProperty.resolveWith(
          (s) => TextStyle(
            fontSize: 11,
            color: s.contains(WidgetState.selected)
                ? (diet ? Colors.white : _cyan)
                : Colors.white70,
          ),
        ),
      ),
      child: NavigationBar(
        height: 70,
        selectedIndex: tab,
        onDestinationSelected: select,
        destinations: [
          NavigationDestination(
            icon: Icon(diet ? Icons.home_outlined : Icons.grid_view_rounded),
            label: diet ? 'Ana Sayfa' : 'Panel',
          ),
          NavigationDestination(
            icon: Icon(Icons.how_to_reg_outlined),
            label: 'Onaylar',
          ),
          NavigationDestination(
            icon: Icon(
              diet ? Icons.restaurant_outlined : Icons.medication_outlined,
            ),
            label: diet ? 'Yemekler' : 'İlaçlar',
          ),
          NavigationDestination(
            icon: Icon(
              diet ? Icons.medication_outlined : Icons.restaurant_outlined,
            ),
            label: diet ? 'İlaçlar' : 'Yemekler',
          ),
          NavigationDestination(
            icon: MessageBadge(inbox, Icons.mail_outline),
            label: 'Mesajlar',
          ),
        ],
      ),
```
