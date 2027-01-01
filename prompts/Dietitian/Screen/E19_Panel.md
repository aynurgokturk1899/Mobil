# E19 · Diyetisyen Paneli

[Diyetisyen dizini](../README.md) · [Ortak görünüm](../Rules/01_Gorunum.md) · [Bileşenler](../Layers/Presentation.md) · [Örnek veriler](../Quality/01_Ornek_Veriler.md)

## Görev
`lib/screens/expert/clinician_panel.dart` içindeki diyetisyen görünümünü gerçek Flutter bileşenleriyle üret. Onaylı diyetisyen oturumu veya Ana Sayfa sekmesi. Başlangıç tab 0.

## Yerleşim
İlk satırda #14964B, 16 dp köşeli ve 12 dp iç paylı kare içinde beyaz spa_outlined. 12 dp sonra “Hoş geldiniz” #51637C, altına 25 sp serif kalın #10192C “Dyt. Test”. Baştaki Dr veya Dyt unvanını kaldırıp Dyt. önekini yalnız bir kez yaz. Varsa uzmanlık notunu ekle. 14 dp sonra 16 dp #13803E onay simgesi, 7 dp aralık ve #14633C w600 “Danışan listesi güncellendi”.

## İçerik ve durum
20 dp sonra y186'da iki sayaç. Ardından y327'de Aktif Danışanlarım ve sayı, E23 kartları, turuncu Gelen Mesajlar başlığı ve E24 satırları. 390 dp testinde ilk kart x16 y361, genişlik 358. Başlangıçta bir danışan ve bir istek vardır.

## Kabul
Onay Bekleyenler E22, Hasta Mesajları E24, zil E06 açar. Yenile sekmeyi değiştirmez. Onay sonrası 0 yeni istek ve 2 danışan görünür. Gelen kutusu okunsa da mesaj sayısı 1 kalabilir.

## Görsel referans

![01_Panel](../Visual/01_Panel.png)

![20_Onay_Sonrasi](../Visual/20_Onay_Sonrasi.png)

### Flutter referansı · clinician_panel.dart

Aşağıdaki kesitteki değerler ve koşullar bağlayıcıdır. İlgili bileşene uygula.

```dart
                  if (tab == 0) ...[
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: diet
                                ? const Color(0xff14964b)
                                : const Color(0xff087caa),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Icon(
                            diet
                                ? Icons.spa_outlined
                                : Icons.medical_services_outlined,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Hoş geldiniz',
                                style: TextStyle(color: Color(0xff51637c)),
                              ),
                              Text(
                                diet ? 'Dyt. $name' : 'Dr. $name',
                                style: const TextStyle(
                                  fontFamily: 'serif',
                                  fontWeight: FontWeight.bold,
                                  color: _navy,
                                  fontSize: 25,
                                ),
                              ),
                              if (widget.user.specializationOrNote != null)
                                Text(widget.user.specializationOrNote!),
                            ],
                          ),
                        ),
                      ],
                    ),
                    if (diet)
                      const Padding(
                        padding: EdgeInsets.only(top: 14),
                        child: Row(
                          children: [
                            Icon(
                              Icons.check_circle,
                              size: 16,
                              color: Color(0xff13803e),
                            ),
                            SizedBox(width: 7),
                            Expanded(
                              child: Text(
                                'Danışan listesi güncellendi',
                                style: TextStyle(
                                  color: Color(0xff14633c),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    const SizedBox(height: 20),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        metric(
                          1,
                          diet ? Icons.hourglass_top : Icons.task_alt,
                          'Onay Bekleyenler',
                          '${d.requests.length} yeni istek',
                          diet ? const Color(0xffaa5100) : _navy,
                          diet
                              ? const Color(0xffcc7200)
                              : const Color(0xff213755),
                        ),
                        const SizedBox(width: 10),
                        metric(
                          4,
                          Icons.mail_outline,
                          'Hasta Mesajları',
                          '${incoming.length} mesaj',
                          diet
                              ? const Color(0xff13803e)
                              : const Color(0xffa54a05),
                          diet
                              ? const Color(0xff008166)
                              : const Color(0xffc06a04),
                        ),
                      ],
                    ),
```
