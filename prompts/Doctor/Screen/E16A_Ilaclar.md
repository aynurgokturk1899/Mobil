# E16A · İlaçlar sekmesi

[Doktor dizini](../README.md) · [Ortak görünüm](../Rules/01_Gorunum.md) · [Bileşenler](../Layers/Presentation.md) · [Örnek veriler](../Quality/01_Ornek_Veriler.md)

## Görev
`lib/screens/expert/clinician_panel.dart` içindeki doktor görünümünü gerçek Flutter bileşenleriyle üret. Alt çubuk sıra 2, medication_outlined. Başlık “İlaç Yönetimi”.

## Yerleşim
Turkuaz çizgili “Kayıtlı Hastalarım” yanında sayı. İlk beyaz satır x16 y136, 358 × 56 dp. Solda açık mavi baş harf avatarı, x88 hasta adı, sağda chevron_right.

## İçerik ve durum
Onaylı hastaları kullanıcı adına göre sırala. Bu listede sağlık notu, reçete veya arama kutusu gösterme. Boşsa “Henüz onaylı hastanız yok.”.

## Kabul
Deneme satırı E17 açar. Geri dönünce İlaçlar seçili kalır. Bekleyen kişi onaylanana kadar görünmemeli.

## Görsel referans

![04_Ilaclar](../Visual/04_Ilaclar.png)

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
