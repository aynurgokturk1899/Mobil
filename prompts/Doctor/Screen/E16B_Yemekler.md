# E16B · Yemekler sekmesi

[Doktor dizini](../README.md) · [Ortak görünüm](../Rules/01_Gorunum.md) · [Bileşenler](../Layers/Presentation.md) · [Örnek veriler](../Quality/01_Ornek_Veriler.md)

## Görev
`lib/screens/expert/clinician_panel.dart` içindeki doktor görünümünü gerçek Flutter bileşenleriyle üret. Alt çubuk sıra 3, restaurant_outlined. Başlık “Yemek Planları”.

## Yerleşim
Turkuaz çizgili Kayıtlı Hastalarım ve sayı. E16A ile aynı hasta satırı düzeni. Renk ve avatarlar doktor paletinde kalır.

## İçerik ve durum
Onaylı hastaları listele. Boşsa “Henüz onaylı hastanız yok.” göster. Satırdaki ok ayrıntıya gider.

## Kabul
Hasta seçimi page 3 ile E18 açar. Geri dönünce Yemekler seçili kalır.

## Görsel referans

![15_Yemekler](../Visual/15_Yemekler.png)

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
