# E04 · Hasta profil kartı • PatientDashboard

[Hasta paketi](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Ortak bileşenler](../Layers/Presentation.md)

## Görev ve giriş
Mevcut Flutter görünümünü yeniden üret. [E07](E07_Hasta_Portali.md) ana sayfasındaki ilk kart. Ayrı profil özet sayfası açma.

Kaynak bileşenler `lib/screens/patient/patient_dashboard.dart`.

## Yerleşim
Beyaz kart, dış marj sıfır, ListTile iç boşluğu 14 dp. Sol üstte “Merhaba, {kullanıcı adı}” koyu #10534F, serif 23 sp kalın.

Altına “{gün adı} · Bugünkü sağlık özetiniz” yaz. Sağda 32 dp account_circle_outlined. Erişilebilir adı “Profili aç”.

## Eylemler ve görsel durumlar
Kart gövdesi ve simge aynı E05 rotasını açar. Sunucu profilinde ad yoksa oturumdaki tam adı kullan. Çıkış işlemi E07 üst çubuğundadır.

## Ölçü ve örnek durum
Örnek ad Test, ikinci satır “Perşembe · Bugünkü sağlık özetiniz”. Sol metin x30, sağ ikon merkezi x322. Uzun isimde metni sardır ve dokunma alanını daraltma.

## Kabul testi
Kart ve ikonla ayrı ayrı dene. İkisi de aynı kişiyi düzenlemeli. İptal sonrası ad aynı, başarılı kayıttan sonra güncel olmalı.

390 × 844 dp örneğiyle karşılaştır. Sonra 320 dp genişlikte ve 1,3 yazı ölçeğinde dene. Yatay taşma, erişilemeyen eylem veya içeriği örten alt çubuk bırakma.

## Görsel referans

![01_Hasta_Portali](../Visual/01_Hasta_Portali.png)

### Flutter referansı · patient_dashboard.dart

Aşağıdaki kesitteki değerler ve koşullar bağlayıcıdır. İlgili bileşene uygula.

```dart
                      Card(
                        color: Colors.white,
                        elevation: 0,
                        margin: EdgeInsets.zero,
                        child: ListTile(
                          contentPadding: const EdgeInsets.all(14),
                          onTap: () => profile(d.profile),
                          title: Text(
                            'Merhaba, ${d.profile["username"] ?? widget.user.fullName}',
                            style: const TextStyle(
                              fontFamily: 'serif',
                              fontWeight: FontWeight.bold,
                              fontSize: 23,
                              color: _teal,
                            ),
                          ),
                          subtitle: Text(
                            '${planDays[today.weekday]} · Bugünkü sağlık özetiniz',
                          ),
                          trailing: IconButton(
                            tooltip: 'Profili aç',
                            onPressed: () => profile(d.profile),
                            icon: const Icon(
                              Icons.account_circle_outlined,
                              color: _teal,
                              size: 32,
                            ),
                          ),
                        ),
                      ),
```
