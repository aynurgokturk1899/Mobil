# Çizelim • Durum, iletişim ve sunum

- Domain katmanında SketchGame durumunu ChangeNotifier ile yönet. ready bağlantıyı, started başlatılmış maçı, playing çizim süresini, ended finali belirtir. Solo modda kanal açma.
- Supabase Realtime üzerinde `cizelim-v2-$code` kanalına bağlan. Presence kaydına id, host ve nickname ekle. 15 saniyede hazır olmayan bağlantıda hata göster. Oda sahibi listeyi sıralı [id, ad] çiftleri olarak yayınlar. Ad yoksa Misafir ve kimliğin ilk dört karakterini kullan.
- move olayında action, from, round ve data gönder. hello ve lobby ile listeyi eşitle. launch ile sırayı sabitle. reject mesajını yalnız hedef oyuncu uygular. Oyun sırasında oyuncu ayrılırsa cancel ile maçı sonlandır. Kurucu ayrıldığında misafirleri uyar.
- start yalnız harf sayısını taşır. ink çizgilerini 120 ms gruplarla aktar. clear tuvali temizler. guess tahmin taşır. end cevabı, başarı durumunu ve seçenekleri iletir. Geçmiş turdan gelen eylemleri yok say. Ekrandan ayrılırken zamanlayıcıları ve kanalı kapat.
- Puan, çizim ve tur geçmişini bellekte tut. Kalıcı game_* tablolarını bu akış için zorunlu kılma. E13–E37 arasındaki oyun durumlarını tek rota içinde göster. E14 alt paneldir.

## Web girişi

`flutter build web -t lib/game_main.dart --no-web-resources-cdn` ile bağımsız sürümü derle. Varsayılan davet adresi https://cizelim-oda-33112.cheekyhedge2048.chatgpt.site/ olur. Farklı alan adında her iki istemcide GAME_URL tanımını eşleştir. QR için qr_flutter, paylaşım için share_plus kullan.


```dart
import 'package:material_ui/material_ui.dart';
import 'package:supabase_flutter/supabase_flutter.dart' show SupabaseClient;

import 'backend_config.dart';
import 'screens/patient/game_room_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // No persisted login or health-app routing in the guest client.
  final client = SupabaseClient(backendUrl, publishableKey);
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Çizelim!',
      home: GameRoomScreen(client: client, invitation: Uri.base),
    ),
  );
}
```
