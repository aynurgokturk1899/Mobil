# E16B · İlaçlar sekmesi

[Diyetisyen dizini](../README.md) · [Ortak görünüm](../Rules/01_Gorunum.md) · [Bileşenler](../Layers/Presentation.md) · [Örnek veriler](../Quality/01_Ornek_Veriler.md)

## Görev
`lib/screens/expert/clinician_panel.dart` içindeki diyetisyen görünümünü gerçek Flutter bileşenleriyle üret. Alt çubuk sıra 3, medication_outlined. Üst başlık “İlaç Planları”.

## Yerleşim
Aktif Danışanlarım ve sayı. E16A ile aynı avatar, ad ve sağ ok. Bekleyen kişiler görünmez.

## İçerik ve durum
Liste boşsa “Henüz onaylı danışanınız yok.” göster. Onay sonrasında geri dönünce güncel kişiler görünür.

## Kabul
Satır page 3 olarak E21 açar. Yemek formuna geçmez. Geri dönünce İlaçlar seçili kalır.

## Görsel referans

![15_Ilaclar](../Visual/15_Ilaclar.png)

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
