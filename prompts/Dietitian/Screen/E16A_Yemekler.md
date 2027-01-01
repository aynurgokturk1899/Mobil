# E16A · Yemekler sekmesi

[Diyetisyen dizini](../README.md) · [Ortak görünüm](../Rules/01_Gorunum.md) · [Bileşenler](../Layers/Presentation.md) · [Örnek veriler](../Quality/01_Ornek_Veriler.md)

## Görev
`lib/screens/expert/clinician_panel.dart` içindeki diyetisyen görünümünü gerçek Flutter bileşenleriyle üret. Alt çubuk sıra 2, restaurant_outlined. Başlık Yemek Çizelgesi.

## Yerleşim
Aktif Danışanlarım başlığı ve sayı. Altına onaylı kullanıcıları ada göre sırala. Beyaz 358 × 56 dp örnek satırda x32 avatar, x88 Deneme, sağda chevron_right.

## İçerik ve durum
Liste kartında sağlık notu, kalori, öğün düzenleyicisi veya arama alanı bulunmaz. Liste boşsa “Henüz onaylı danışanınız yok.” göster.

## Kabul
Deneme satırına dokununca E20 açılır. Geri dönünce aynı sekme seçili kalır ve liste yenilenir.

## Görsel referans

![04_Yemekler](../Visual/04_Yemekler.png)

### Flutter referansı · clinician_panel.dart

Aşağıdaki kesitteki değerler ve koşullar bağlayıcıdır. İlgili bileşene uygula.

```dart
                    heading(
                      tab == 4
                          ? 'Mesaj gönder'
                          : diet
                          ? 'Aktif Danışanlarım'
                          : 'Kayıtlı Hastalarım',
                      d.patients.length,
                    ),
                    if (d.patients.isEmpty)
                      empty(
                        diet
                            ? 'Henüz onaylı danışanınız yok.'
                            : 'Henüz onaylı hastanız yok.',
                      ),
                    for (final p in d.patients)
                      if (tab == 0)
                        patientCard(p)
                      else
                        tile(
                          ListTile(
                            leading: avatar(p),
                            title: Text(p['username']),
                            trailing: const Icon(Icons.chevron_right),
                            onTap: () => open(p, tab),
                          ),
                        ),
                  ],
```
