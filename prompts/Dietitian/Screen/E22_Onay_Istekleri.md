# E22 · Onay İstekleri

[Diyetisyen dizini](../README.md) · [Ortak görünüm](../Rules/01_Gorunum.md) · [Bileşenler](../Layers/Presentation.md) · [Örnek veriler](../Quality/01_Ornek_Veriler.md)

## Görev
`lib/screens/expert/clinician_panel.dart` içindeki diyetisyen görünümünü gerçek Flutter bileşenleriyle üret. Onaylar veya E19'daki sol sayaç. Alt seçim 1.

## Yerleşim
Üst çubuk Onay İstekleri. y102'de yeşil çizgili Onay Bekleyenler, sağ uçta sayı. Altında y136'da beyaz kart. Sol üstte Yeni hasta, altında 12.12.2026 · 15:30. Sağda 40 dp yüksekliğinde dolgulu Onayla kapsülü. Profil bilgisi ve ret düğmesi ekleme.

## İçerik ve durum
Onay süresince seçilen düğme “…” olur, diğer istekler de kilitlenir. Başarı sonrası aynı sekmede sayı 0 ve “Bekleyen bağlantı isteği yok.” kartı. Hata “İstek onaylanamadı. Listeyi yenileyin.”.

## Kabul
Aynı satıra hızlı çift dokunmada tek güncelleme bekle. Ana Sayfa'ya dönünce yeni danışan görünmeli. Yönetici uzman başvurusu akışını açma.

## Görsel referans

![03_Onaylar](../Visual/03_Onaylar.png)

![19_Bos_Onaylar](../Visual/19_Bos_Onaylar.png)

### Flutter referansı · clinician_panel.dart

Aşağıdaki kesitteki değerler ve koşullar bağlayıcıdır. İlgili bileşene uygula.

```dart
                  ],
                  if (tab == 1) ...[
                    heading('Onay Bekleyenler', d.requests.length),
                    if (d.requests.isEmpty)
                      empty('Bekleyen bağlantı isteği yok.'),
                    for (final r in d.requests)
                      tile(
                        ListTile(
                          title: Text(r['username']),
                          subtitle: Text(dateLabel(r['requested_at'])),
                          trailing: FilledButton(
                            onPressed: approving == null
                                ? () => approve(r['id'])
                                : null,
                            child: Text(approving == r['id'] ? '…' : 'Onayla'),
                          ),
                        ),
                      ),
                  ] else ...[
```
