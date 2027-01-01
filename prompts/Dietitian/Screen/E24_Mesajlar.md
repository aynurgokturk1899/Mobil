# E24 · Mesajlar

[Diyetisyen dizini](../README.md) · [Ortak görünüm](../Rules/01_Gorunum.md) · [Bileşenler](../Layers/Presentation.md) · [Örnek veriler](../Quality/01_Ornek_Veriler.md)

## Görev
`lib/screens/expert/clinician_panel.dart` içindeki diyetisyen görünümünü gerçek Flutter bileşenleriyle üret. Son sekme veya Hasta Mesajları sayacı.

## Yerleşim
“Mesaj gönder” başlığı, yeşil çizgi ve onaylı kişi sayısı. Altta danışan seçimi. y228'de turuncu çizgi ve “Gelen Mesajlar” sayısı. Gönderim listesi ile gelen listesini ayrı tut.

## İçerik ve durum
Gelen kartında avatar, ad, içerik ve yerel tarih. Alt metin en fazla üç satır ve üç nokta. Sağda Yanıtla simgesi ve kişi rozeti. Sadece onaylı danışanla eşleşen satırı aç.

## Kabul
Satır ve Yanıtla aynı E31 konuşmasını açar. Gelen kayıt yoksa “Henüz mesaj yok.”. Yeni konuşma için üst kişi listesi erişilebilir kalır.

## Görsel referans

![17_Mesajlar](../Visual/17_Mesajlar.png)

### Flutter referansı · clinician_panel.dart

Aşağıdaki kesitteki değerler ve koşullar bağlayıcıdır. İlgili bileşene uygula.

```dart
                  ],
                  if (tab == 0 || tab == 4) ...[
                    heading('Gelen Mesajlar', incoming.length, color: _amber),
                    if (incoming.isEmpty) empty('Henüz mesaj yok.'),
                    for (final m in incoming)
                      if (byId[m['sender_id']] case final RecordData p)
                        tile(
                          ListTile(
                            leading: avatar(p),
                            title: Text(p['username']),
                            subtitle: Text(
                              '${m['content']}\n${dateLabel(m['sent_at'])}',
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                            ),
                            trailing: IconButton(
                              tooltip: 'Yanıtla',
                              icon: MessageBadge(
                                inbox,
                                Icons.reply,
                                peer: p['id'],
                              ),
                              onPressed: () => open(p, 4),
                            ),
                            onTap: () => open(p, 4),
                          ),
                        ),
                  ],
                ],
              ),
            ),
          ),
        );
```
