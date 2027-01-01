# Görsel ölçüler ve yazı düzeni

Tüm örneklerde 390 × 844 dp, DPR 1, yazı ölçeği 1 ve sistem boşluğu 0 kullan. Üretimde SafeArea payını bir kez ekle. Referansların sol üstü başlangıç noktasıdır. Sütunları dar cihazda daralt ve uzun sayfaları kaydır. Görseldeki pikselleri dokunma alanı olarak kullanma.

## Ortak tasarım değerleri

Önce ekrana özel ölçüleri, ardından rolün Rules belgesini uygula. Aşağıdaki değerler yalnız özel değer belirtilmeyen bileşenler için sabit başlangıç değerleridir. Bir PNG yazı tipi boyutunu tek başına kesin olarak vermez.

| Alan | Yazı ve simge | Yerleşim |
|---|---|---|
| Giriş ve kayıt | Roboto 16 sp alan, 12 sp hata, 28 sp giriş, 22 sp kayıt başlığı | 24 dp dış kenar, alanlar arası 16 dp, 12 dp düğme yarıçapı |
| Hasta | 19 sp üst başlık, 16 sp bölüm, 14 sp gövde, 12 sp açıklama | 56 dp üst, 70 dp alt çubuk, 16 dp yatay alan, 12 dp kart arası |
| Doktor ve diyetisyen | 19 sp kalın üst başlık, 16 sp bölüm, 14 sp gövde, 12 sp tarih | 56 dp üst, 70 dp alt çubuk, simge merkezleri 48 dp aralıklı |
| Ortak hasta kartı | 16 sp ad, 14 sp hasta ve önizleme | 16 dp yatay iç pay, solda 24 dp forum simgesi, sağda ok, 1 satır önizleme |
| Yönetici | 24 sp bölüm, 17 sp kalın sayı, 22 sp aday adı, 12 sp tarih | İçerik en fazla 680 dp, 16 dp kenar, 18 dp sayaç dolgusu ve yarıçapı |
| GöktürkAI | 20 sp çubuk, 14 sp mesaj, 12 sp yardımcı metin | 16 dp yatay boşluk, 12 dp satır arası, giriş alt güvenli alanda |
| Çizelim | 16 sp kalın düğme, 22 sp arşiv, 24 sp final | 20 dp dış, 18 dp kart içi, 24 dp kart yarıçapı, 54 dp eylem yüksekliği |

## Ölçüm anahtarı

Her satırda ekran adı bağlı promptu açar. Yatay bantlar, x=25 ile x=364 arasında en az 250 pikseli aynı renkte olan ve en az 6 satır süren ilk altı dolgu aralığıdır. Bunlar y başlangıcı ve sonu dahil gerçek PNG ölçüleridir. Görselde belirgin bant yoksa bağlı ekranın düzenini kullan. Renkler için [piksel dizinine](00_Kabul_ve_Renk_Dizini.md) bak.

## Giriş ve kayıt

| Görsel | Ekran promptu | Yatay bantlar (dp) |
|---|---|---|
| [01_Giris](Auth/Visual/01_Giris.png) | [A01_Giris](Auth/Screen/A01_Giris.md) | 0–165 #F4FBF8, 347–377 #F4FBF8, 386–409 #F4FBF8, 412–435 #F4FBF8, 445–464 #F4FBF8, 467–481 #F4FBF8 |
| [02_Hata](Auth/Visual/02_Hata.png) | [A02_Giris_Hatalari](Auth/Screen/A02_Giris_Hatalari.md) | 0–145 #F4FBF8, 327–357 #F4FBF8, 366–389 #F4FBF8, 392–415 #F4FBF8, 425–444 #F4FBF8, 447–481 #F4FBF8 |
| [03_Kayit](Auth/Visual/03_Kayit.png) | [A03_Kayit](Auth/Screen/A03_Kayit.md) | 0–55 #148354, 56–79 #F4FBF8, 195–218 #F4FBF8, 220–273 #F4FBF8, 275–307 #F4FBF8, 318–338 #F4FBF8 |
| [04_Rol](Auth/Visual/04_Rol.png) | [A04_Rol](Auth/Screen/A04_Rol.md) | 0–39 #128155, 40–47 #F4FBF8, 48–95 #D6DCDA, 96–199 #F4FBF8, 209–214 #F4FBF8, 216–231 #F4FBF8 |
| [05_Kurum](Auth/Visual/05_Kurum.png) | [A05_Kurum](Auth/Screen/A05_Kurum.md) | 0–55 #128155, 56–65 #F4FBF8, 67–120 #F4FBF8, 122–137 #F4FBF8, 139–192 #F4FBF8, 194–209 #F4FBF8 |
| [06_Dogrulama](Auth/Visual/06_Dogrulama.png) | [A06_Dogrulama](Auth/Screen/A06_Dogrulama.md) | 0–55 #128155, 56–85 #F4FBF8, 87–140 #F4FBF8, 142–150 #F4FBF8, 158–177 #F4FBF8, 179–232 #F4FBF8 |
| [07_Profil](Auth/Visual/07_Profil.png) | [A07_Profil](Auth/Screen/A07_Profil.md) | 0–24 #F4FBF8, 26–154 #F4FBF8, 156–210 #F4FBF8, 212–220 #F4FBF8, 228–247 #F4FBF8, 249–272 #F4FBF8 |

## Hasta

| Görsel | Ekran promptu | Yatay bantlar (dp) |
|---|---|---|
| [01_Hasta_Portali](Patient/Visual/01_Hasta_Portali.png) | [E04_Hasta_Profil_Karti](Patient/Screen/E04_Hasta_Profil_Karti.md) · [E07_Hasta_Portali](Patient/Screen/E07_Hasta_Portali.md) | 0–24 #10534F, 26–33 #10534F, 35–55 #10534F, 56–71 #EFFBF8, 72–108 #FFFFFF, 119–135 #FFFFFF |
| [02_Profil](Patient/Visual/02_Profil.png) | [E05_Hasta_Profili_Duzenle](Patient/Screen/E05_Hasta_Profili_Duzenle.md) | 0–23 #10534F, 26–33 #10534F, 35–55 #10534F, 56–71 #F1F8F6, 72–97 #FFFFFF, 106–129 #FFFFFF |
| [03_Ilaclarim](Patient/Visual/03_Ilaclarim.png) | [E08_Ilaclarim](Patient/Screen/E08_Ilaclarim.md) | 0–24 #10534F, 26–33 #10534F, 35–55 #10534F, 56–71 #EFFBF8, 72–97 #FFFFFF, 100–105 #FFFFFF |
| [04_Yemekler](Patient/Visual/04_Yemekler.png) | [E09_Yemek_Cizelgem](Patient/Screen/E09_Yemek_Cizelgem.md) | 0–24 #10534F, 26–33 #10534F, 35–55 #10534F, 56–71 #EFFBF8, 72–96 #FFFFFF, 109–163 #FFFFFF |
| [05_Mesajlar](Patient/Visual/05_Mesajlar.png) | [E12_Hasta_Mesaj_Listesi](Patient/Screen/E12_Hasta_Mesaj_Listesi.md) | 0–23 #10534F, 26–33 #10534F, 35–55 #10534F, 56–115 #EFFBF8, 116–148 #FFFFFF, 154–166 #FFFFFF |
| [06_GokturkAI](Patient/Visual/06_GokturkAI.png) | [E32_GokturkAI](Patient/Screen/E32_GokturkAI.md) | 0–59 #0E1414, 100–111 #0E1414, 113–320 #0E1414, 335–361 #0E1414, 370–381 #0E1414, 390–418 #0E1414 |
| [07_Oyun](Patient/Visual/07_Oyun.png) | [E13_Oyun_Lobisi](Patient/Screen/E13_Oyun_Lobisi.md) | 0–108 #16192F, 134–145 #16192F, 170–200 #16192F, 207–215 #16192F, 222–231 #16192F, 238–262 #16192F |
| [08_Kelime](Patient/Visual/08_Kelime.png) | [E35_Oyun_Kelime_Secimi](Patient/Screen/E35_Oyun_Kelime_Secimi.md) | 0–26 #16192F, 35–349 #16192F, 364–390 #16192F, 399–421 #16192F, 477–485 #16192F, 487–539 #242B4A |
| [09_Eposta](Patient/Visual/09_Eposta.png) | [E30_Eposta_Degistir](Patient/Screen/E30_Eposta_Degistir.md) | 0–23 #0B3836, 26–33 #0B3836, 35–55 #0B3836, 56–71 #A4A8A7, 72–97 #ADADAD, 106–129 #ADADAD |
| [10_Arsiv](Patient/Visual/10_Arsiv.png) | [E33_GokturkAI_Arsiv](Patient/Screen/E33_GokturkAI_Arsiv.md) | 0–69 #0E1414, 71–124 #1B2626, 126–146 #0E1414, 155–843 #0E1414 |
| [11_Gecmis](Patient/Visual/11_Gecmis.png) | [E14_Tur_Gecmisi](Patient/Screen/E14_Tur_Gecmisi.md) | 0–187 #0F1120, 189–247 #242B4A, 250–273 #242B4A, 289–544 #242B4A, 554–609 #242B4A, 618–672 #242B4A |
| [12_Tuval](Patient/Visual/12_Tuval.png) | [E36_Oyun_Tuval](Patient/Screen/E36_Oyun_Tuval.md) | 0–26 #16192F, 35–107 #16192F, 112–121 #16192F, 122–479 #FFFFFF, 480–496 #16192F, 527–554 #16192F |
| [13_Bildirimler](Patient/Visual/13_Bildirimler.png) | [E06_Bildirimler_Alt_Paneli](Patient/Screen/E06_Bildirimler_Alt_Paneli.md) | 0–23 #0B3836, 26–33 #0B3836, 35–55 #0B3836, 56–115 #A2AAA8, 116–148 #ADADAD, 154–166 #ADADAD |
| [14_Konusma](Patient/Visual/14_Konusma.png) | [E31_Uzmanla_Konusma](Patient/Screen/E31_Uzmanla_Konusma.md) | 0–55 #1658AC, 56–569 #EFF4FB, 651–659 #EFF4FB, 741–763 #EFF4FB, 764–775 #FFFFFF, 776–800 #EFF4FB |
| [15_Isaretli](Patient/Visual/15_Isaretli.png) | [E08_Ilaclarim](Patient/Screen/E08_Ilaclarim.md) | 0–24 #10534F, 26–33 #10534F, 35–55 #10534F, 56–71 #EFFBF8, 72–97 #FFFFFF, 100–105 #FFFFFF |
| [16_Diger_Gun](Patient/Visual/16_Diger_Gun.png) | [E08_Ilaclarim](Patient/Screen/E08_Ilaclarim.md) | 0–24 #10534F, 26–33 #10534F, 35–55 #10534F, 56–71 #EFFBF8, 72–98 #FFFFFF, 110–159 #FFFFFF |
| [17_Davet](Patient/Visual/17_Davet.png) | [E34_Oyun_Davet](Patient/Screen/E34_Oyun_Davet.md) | 0–138 #16192F, 150–244 #16192F, 253–262 #16192F, 317–336 #16192F, 339–405 #202640, 440–474 #202640 |
| [18_Sonuc](Patient/Visual/18_Sonuc.png) | [E37_Oyun_Sonuc](Patient/Screen/E37_Oyun_Sonuc.md) | 0–237 #16192F, 239–265 #202640, 275–303 #202640, 306–414 #202640, 416–449 #16192F, 457–503 #16192F |
| [19_Bos_Gecmis](Patient/Visual/19_Bos_Gecmis.png) | [E38_Bos_Gecmis](Patient/Screen/E38_Bos_Gecmis.md) | 0–108 #0F1120, 134–145 #0F1120, 170–187 #0F1120, 189–247 #242B4A, 250–273 #242B4A, 282–317 #242B4A |
| [20_Bekleme](Patient/Visual/20_Bekleme.png) | [E39_Bekleme](Patient/Screen/E39_Bekleme.md) | 0–25 #16192F, 36–274 #16192F, 277–303 #202640, 313–369 #202640, 372–451 #202640, 454–480 #16192F |
| [21_Tahmin](Patient/Visual/21_Tahmin.png) | [E40_Tahmin](Patient/Screen/E40_Tahmin.md) | 0–25 #16192F, 36–88 #16192F, 93–130 #16192F, 131–488 #FFFFFF, 489–498 #16192F, 500–553 #242B4A |

## Doktor

| Görsel | Ekran promptu | Yatay bantlar (dp) |
|---|---|---|
| [01_Panel](Doctor/Visual/01_Panel.png) | [E15_Panel](Doctor/Screen/E15_Panel.md) · [E15A_Sayaclar](Doctor/Screen/E15A_Sayaclar.md) · [E23_Hasta_Karti](Doctor/Screen/E23_Hasta_Karti.md) | 0–24 #10192C, 27–32 #10192C, 35–55 #10192C, 56–151 #F4F7FB, 267–299 #F4F7FB, 309–326 #F4F7FB |
| [02_Bildirimler](Doctor/Visual/02_Bildirimler.png) | [E06_Bildirimler](Doctor/Screen/E06_Bildirimler.md) | 0–23 #0B111E, 35–55 #0B111E, 56–151 #A6A8AA, 267–299 #A6A8AA, 309–326 #A6A8AA, 328–360 #ADADAD |
| [03_Onaylar](Doctor/Visual/03_Onaylar.png) | [E22_Onay_Istekleri](Doctor/Screen/E22_Onay_Istekleri.md) | 0–23 #10192C, 35–55 #10192C, 56–108 #F4F7FB, 118–135 #F4F7FB, 137–156 #FFFFFF, 168–176 #FFFFFF |
| [04_Ilaclar](Doctor/Visual/04_Ilaclar.png) | [E16A_Ilaclar](Doctor/Screen/E16A_Ilaclar.md) | 0–23 #10192C, 27–32 #10192C, 35–55 #10192C, 56–108 #F4F7FB, 118–135 #F4F7FB, 137–190 #FFFFFF |
| [05_Bos_Plan](Doctor/Visual/05_Bos_Plan.png) | [E17_Ilac_Yonetimi](Doctor/Screen/E17_Ilac_Yonetimi.md) | 0–63 #F4FBF8, 104–843 #F4FBF8 |
| [06_Yeni_Plan](Doctor/Visual/06_Yeni_Plan.png) | [D01_Yeni_Ilac_Plani](Doctor/Screen/D01_Yeni_Ilac_Plani.md) | 0–162 #F4FBF8, 164–218 #F4FBF8, 220–244 #F4FBF8, 254–274 #F4FBF8, 276–330 #F4FBF8, 332–503 #F4FBF8 |
| [07_Zorunlu](Doctor/Visual/07_Zorunlu.png) | [D08_Form_Hatalari](Doctor/Screen/D08_Form_Hatalari.md) | 0–162 #F4FBF8, 164–238 #F4FBF8, 240–284 #F4FBF8, 294–314 #F4FBF8, 316–370 #F4FBF8, 372–543 #F4FBF8 |
| [08_Gun](Doctor/Visual/08_Gun.png) | [D02_Gun](Doctor/Screen/D02_Gun.md) | 0–162 #F4FBF8, 164–218 #F4FBF8, 220–244 #F4FBF8, 254–279 #F4FBF8, 280–327 #D6DCDA, 328–671 #F4FBF8 |
| [09_Saat](Doctor/Visual/09_Saat.png) | [D03_Saat](Doctor/Screen/D03_Saat.md) | 0–162 #A6AAA8, 164–227 #E3EAE7, 308–355 #E3EAE7, 596–679 #E3EAE7, 680–843 #A6AAA8 |
| [10_Baslangic](Doctor/Visual/10_Baslangic.png) | [D04_Baslangic](Doctor/Screen/D04_Baslangic.md) | 0–137 #A6AAA8, 138–256 #E3EAE7, 258–520 #E3EAE7, 522–529 #E3EAE7, 531–568 #E3EAE7, 570–577 #E3EAE7 |
| [11_Dolu_Form](Doctor/Visual/11_Dolu_Form.png) | [D01_Yeni_Ilac_Plani](Doctor/Screen/D01_Yeni_Ilac_Plani.md) | 0–162 #F4FBF8, 164–218 #F4FBF8, 220–273 #F4FBF8, 276–330 #F4FBF8, 332–503 #F4FBF8, 504–543 #006A61 |
| [12_Plan](Doctor/Visual/12_Plan.png) | [E17_Ilac_Yonetimi](Doctor/Screen/E17_Ilac_Yonetimi.md) | 0–63 #F4FBF8, 104–126 #F4FBF8, 128–275 #EFF5F2, 277–843 #F4FBF8 |
| [13_Duzenle](Doctor/Visual/13_Duzenle.png) | [D06_Ilac_Duzenle](Doctor/Screen/D06_Ilac_Duzenle.md) | 0–162 #F4FBF8, 164–218 #F4FBF8, 220–274 #F4FBF8, 276–330 #F4FBF8, 332–503 #F4FBF8, 504–543 #006A61 |
| [14_Arsivle](Doctor/Visual/14_Arsivle.png) | [D07_Arsiv](Doctor/Screen/D07_Arsiv.md) | 0–63 #A6AAA8, 104–126 #A6AAA8, 128–275 #A2A6A4, 277–327 #A6AAA8, 332–358 #E3EAE7, 376–447 #E3EAE7 |
| [15_Yemekler](Doctor/Visual/15_Yemekler.png) | [E16B_Yemekler](Doctor/Screen/E16B_Yemekler.md) | 0–23 #10192C, 35–55 #10192C, 56–108 #F4F7FB, 118–135 #F4F7FB, 137–190 #FFFFFF, 192–773 #F4F7FB |
| [16_Yemek_Plani](Doctor/Visual/16_Yemek_Plani.png) | [E18_Yemek_Plani](Doctor/Screen/E18_Yemek_Plani.md) | 0–126 #F4FBF8, 128–267 #EFF5F2, 269–843 #F4FBF8 |
| [17_Mesajlar](Doctor/Visual/17_Mesajlar.png) | [E24_Mesajlar](Doctor/Screen/E24_Mesajlar.md) | 0–55 #10192C, 56–94 #F4F7FB, 104–122 #F4F7FB, 124–182 #EFF5F2, 191–203 #EFF5F2, 205–210 #F4F7FB |
| [18_Sohbet](Doctor/Visual/18_Sohbet.png) | [E31_Hasta_Sohbeti](Doctor/Screen/E31_Hasta_Sohbeti.md) | 0–26 #1658AC, 28–55 #1658AC, 56–569 #EFF4FB, 651–659 #EFF4FB, 741–763 #EFF4FB, 764–775 #FFFFFF |
| [19_Bos_Onaylar](Doctor/Visual/19_Bos_Onaylar.png) | [E22_Onay_Istekleri](Doctor/Screen/E22_Onay_Istekleri.md) | 0–23 #10192C, 35–55 #10192C, 56–108 #F4F7FB, 118–135 #F4F7FB, 137–160 #FFFFFF, 169–190 #FFFFFF |
| [20_Onay_Sonrasi](Doctor/Visual/20_Onay_Sonrasi.png) | [E15_Panel](Doctor/Screen/E15_Panel.md) · [E23_Hasta_Karti](Doctor/Screen/E23_Hasta_Karti.md) | 0–23 #10192C, 35–55 #10192C, 56–151 #F4F7FB, 267–299 #F4F7FB, 309–326 #F4F7FB, 328–360 #FFFFFF |
| [21_Bitis](Doctor/Visual/21_Bitis.png) | [D05_Bitis](Doctor/Screen/D05_Bitis.md) | 0–137 #A6AAA8, 138–256 #E3EAE7, 258–520 #E3EAE7, 522–529 #E3EAE7, 531–568 #E3EAE7, 570–577 #E3EAE7 |
| [22_Arsiv_Sonrasi](Doctor/Visual/22_Arsiv_Sonrasi.png) | [D07_Arsiv](Doctor/Screen/D07_Arsiv.md) · [E17_Ilac_Yonetimi](Doctor/Screen/E17_Ilac_Yonetimi.md) | 0–63 #F4FBF8, 104–843 #F4FBF8 |
| [23_Tarih_Hatasi](Doctor/Visual/23_Tarih_Hatasi.png) | [D08_Form_Hatalari](Doctor/Screen/D08_Form_Hatalari.md) | 0–162 #F4FBF8, 164–218 #F4FBF8, 220–274 #F4FBF8, 276–330 #F4FBF8, 332–475 #F4FBF8, 477–506 #F4FBF8 |

## Diyetisyen

| Görsel | Ekran promptu | Yatay bantlar (dp) |
|---|---|---|
| [01_Panel](Dietitian/Visual/01_Panel.png) | [E19_Panel](Dietitian/Screen/E19_Panel.md) · [E19A_Sayaclar](Dietitian/Screen/E19A_Sayaclar.md) · [E23_Danisan_Karti](Dietitian/Screen/E23_Danisan_Karti.md) | 0–23 #14532D, 35–55 #14532D, 56–109 #F4FBF6, 111–119 #F4FBF6, 121–152 #F4FBF6, 162–185 #F4FBF6 |
| [02_Bildirimler](Dietitian/Visual/02_Bildirimler.png) | [E06_Bildirimler](Dietitian/Screen/E06_Bildirimler.md) | 0–23 #0E381F, 35–55 #0E381F, 56–109 #A6AAA7, 111–119 #A6AAA7, 121–152 #A6AAA7, 162–185 #A6AAA7 |
| [03_Onaylar](Dietitian/Visual/03_Onaylar.png) | [E22_Onay_Istekleri](Dietitian/Screen/E22_Onay_Istekleri.md) | 0–23 #14532D, 35–55 #14532D, 56–108 #F4FBF6, 118–135 #F4FBF6, 137–156 #FFFFFF, 168–176 #FFFFFF |
| [04_Yemekler](Dietitian/Visual/04_Yemekler.png) | [E16A_Yemekler](Dietitian/Screen/E16A_Yemekler.md) | 0–23 #14532D, 36–55 #14532D, 56–107 #F4FBF6, 119–135 #F4FBF6, 137–190 #FFFFFF, 192–773 #F4FBF6 |
| [05_Bos_Cizelge](Dietitian/Visual/05_Bos_Cizelge.png) | [E20_Yemek_Cizelgesi](Dietitian/Screen/E20_Yemek_Cizelgesi.md) | 0–63 #F4FBF8, 104–843 #F4FBF8 |
| [06_Yeni_Ogun](Dietitian/Visual/06_Yeni_Ogun.png) | [D01_Yeni_Ogun](Dietitian/Screen/D01_Yeni_Ogun.md) | 0–55 #14532D, 56–123 #F4FBF8, 125–178 #F4FBF8, 180–195 #F4FBF8, 197–250 #FFFFFF, 252–267 #F4FBF8 |
| [07_Zorunlu_Alanlar](Dietitian/Visual/07_Zorunlu_Alanlar.png) | [D08_Form_Hatalari](Dietitian/Screen/D08_Form_Hatalari.md) | 0–55 #14532D, 56–123 #F4FBF8, 125–178 #F4FBF8, 180–195 #F4FBF8, 197–250 #FFFFFF, 252–287 #F4FBF8 |
| [08_Ogun_Adi](Dietitian/Visual/08_Ogun_Adi.png) | [D03_Ogun_Adi](Dietitian/Screen/D03_Ogun_Adi.md) | 0–55 #14532D, 56–123 #F4FBF8, 125–178 #F4FBF8, 180–195 #F4FBF8, 518–532 #FFFFFF, 542–586 #FFFFFF |
| [09_Porsiyon](Dietitian/Visual/09_Porsiyon.png) | [D04_Porsiyon](Dietitian/Screen/D04_Porsiyon.md) | 0–55 #14532D, 56–123 #F4FBF8, 125–178 #F4FBF8, 180–195 #F4FBF8, 197–250 #FFFFFF, 252–267 #F4FBF8 |
| [10_Saat](Dietitian/Visual/10_Saat.png) | [D05_Saat_Araligi](Dietitian/Screen/D05_Saat_Araligi.md) | 0–55 #14532D, 56–123 #F4FBF8, 125–178 #F4FBF8, 180–195 #F4FBF8, 197–250 #FFFFFF, 252–267 #F4FBF8 |
| [11_Dolu_Form](Dietitian/Visual/11_Dolu_Form.png) | [D01_Yeni_Ogun](Dietitian/Screen/D01_Yeni_Ogun.md) | 0–55 #14532D, 56–123 #F4FBF8, 125–178 #F4FBF8, 180–195 #F4FBF8, 197–250 #FFFFFF, 252–267 #F4FBF8 |
| [12_Cizelge](Dietitian/Visual/12_Cizelge.png) | [E20_Yemek_Cizelgesi](Dietitian/Screen/E20_Yemek_Cizelgesi.md) | 0–63 #F4FBF8, 104–126 #F4FBF8, 128–315 #EFF5F2, 317–843 #F4FBF8 |
| [13_Duzenle](Dietitian/Visual/13_Duzenle.png) | [D06_Ogun_Duzenle](Dietitian/Screen/D06_Ogun_Duzenle.md) | 0–33 #14532D, 35–55 #14532D, 56–123 #F4FBF8, 125–178 #F4FBF8, 180–195 #F4FBF8, 197–250 #FFFFFF |
| [14_Arsivle](Dietitian/Visual/14_Arsivle.png) | [D07_Arsiv_Onayi](Dietitian/Screen/D07_Arsiv_Onayi.md) | 0–63 #A6AAA8, 104–126 #A6AAA8, 128–315 #A2A6A4, 317–327 #A6AAA8, 332–358 #E3EAE7, 376–406 #E3EAE7 |
| [15_Ilaclar](Dietitian/Visual/15_Ilaclar.png) | [E16B_Ilaclar](Dietitian/Screen/E16B_Ilaclar.md) | 0–24 #14532D, 27–32 #14532D, 35–55 #14532D, 56–107 #F4FBF6, 119–135 #F4FBF6, 137–190 #FFFFFF |
| [16_Ilac_Plani](Dietitian/Visual/16_Ilac_Plani.png) | [E21_Ilac_Plani](Dietitian/Screen/E21_Ilac_Plani.md) | 0–126 #F4FBF8, 128–207 #EFF5F2, 209–843 #F4FBF8 |
| [17_Mesajlar](Dietitian/Visual/17_Mesajlar.png) | [E24_Mesajlar](Dietitian/Screen/E24_Mesajlar.md) | 0–55 #14532D, 56–94 #F4FBF6, 104–122 #F4FBF6, 124–182 #EFF5F2, 191–203 #EFF5F2, 205–210 #F4FBF6 |
| [18_Sohbet](Dietitian/Visual/18_Sohbet.png) | [E31_Danisan_Sohbeti](Dietitian/Screen/E31_Danisan_Sohbeti.md) | 0–26 #1658AC, 28–55 #1658AC, 56–569 #EFF4FB, 651–659 #EFF4FB, 741–763 #EFF4FB, 764–775 #FFFFFF |
| [19_Bos_Onaylar](Dietitian/Visual/19_Bos_Onaylar.png) | [E22_Onay_Istekleri](Dietitian/Screen/E22_Onay_Istekleri.md) | 0–23 #14532D, 35–55 #14532D, 56–108 #F4FBF6, 118–135 #F4FBF6, 137–160 #FFFFFF, 169–190 #FFFFFF |
| [20_Onay_Sonrasi](Dietitian/Visual/20_Onay_Sonrasi.png) | [E19_Panel](Dietitian/Screen/E19_Panel.md) · [E23_Danisan_Karti](Dietitian/Screen/E23_Danisan_Karti.md) | 0–23 #14532D, 35–55 #14532D, 56–109 #F4FBF6, 111–119 #F4FBF6, 121–152 #F4FBF6, 162–185 #F4FBF6 |
| [21_Gun](Dietitian/Visual/21_Gun.png) | [D02_Gun](Dietitian/Screen/D02_Gun.md) | 0–55 #14532D, 56–127 #F4FBF8, 128–175 #D6DCDA, 176–519 #F4FBF8, 542–586 #FFFFFF, 588–596 #F4FBF8 |
| [22_Arsiv_Sonrasi](Dietitian/Visual/22_Arsiv_Sonrasi.png) | [D07_Arsiv_Onayi](Dietitian/Screen/D07_Arsiv_Onayi.md) · [E20_Yemek_Cizelgesi](Dietitian/Screen/E20_Yemek_Cizelgesi.md) | 0–63 #F4FBF8, 104–843 #F4FBF8 |
| [23_Kalori_Hatasi](Dietitian/Visual/23_Kalori_Hatasi.png) | [D08_Form_Hatalari](Dietitian/Screen/D08_Form_Hatalari.md) | 0–33 #14532D, 35–55 #14532D, 56–123 #F4FBF8, 125–178 #F4FBF8, 180–195 #F4FBF8, 197–250 #FFFFFF |

## Yönetici

| Görsel | Ekran promptu | Yatay bantlar (dp) |
|---|---|---|
| [01_Panel](Admin/Visual/01_Panel.png) | [E25_Panel](Admin/Screen/E25_Panel.md) · [E25A_Sayaclar](Admin/Screen/E25A_Sayaclar.md) · [E25B_Basvuru_Karti](Admin/Screen/E25B_Basvuru_Karti.md) | 0–23 #10192C, 35–55 #10192C, 56–88 #F3F6FA, 103–125 #F3F6FA, 126–205 #10192C, 216–239 #10192C |
| [02_Ret](Admin/Visual/02_Ret.png) | [D01_Reddet](Admin/Screen/D01_Reddet.md) | 0–23 #0B111E, 35–55 #0B111E, 56–88 #A5A7AA, 103–125 #A5A7AA, 126–205 #0B111E, 216–239 #0B111E |
| [03_Onay](Admin/Visual/03_Onay.png) | [D02_Onayla](Admin/Screen/D02_Onayla.md) | 0–23 #0B111E, 35–55 #0B111E, 56–88 #A5A7AA, 103–125 #A5A7AA, 126–205 #0B111E, 216–239 #0B111E |
| [04_Sonuc](Admin/Visual/04_Sonuc.png) | [D03_Karar_Sonucu](Admin/Screen/D03_Karar_Sonucu.md) | 0–23 #10192C, 35–55 #10192C, 56–88 #F3F6FA, 103–125 #F3F6FA, 126–205 #10192C, 216–239 #10192C |
| [05_Bos](Admin/Visual/05_Bos.png) | [E25C_Bos_Liste](Admin/Screen/E25C_Bos_Liste.md) | 0–23 #10192C, 35–55 #10192C, 56–88 #F3F6FA, 103–125 #F3F6FA, 126–205 #10192C, 216–239 #10192C |
| [06_Gecmis](Admin/Visual/06_Gecmis.png) | [E25D_Gecmis](Admin/Screen/E25D_Gecmis.md) | 0–23 #10192C, 35–55 #10192C, 56–88 #F3F6FA, 103–125 #F3F6FA, 126–205 #10192C, 216–239 #10192C |
| [07_Hastalar](Admin/Visual/07_Hastalar.png) | [E26A_Uzman_Baglantilari](Admin/Screen/E26A_Uzman_Baglantilari.md) · [Kayitli_Hastalar](Admin/Screen/Kayitli_Hastalar.md) | 0–23 #F4FBF8, 26–33 #F4FBF8, 35–126 #F4FBF8, 128–204 #F4FBF8, 207–238 #F4FBF8, 241–308 #F4FBF8 |
| [08_Arama](Admin/Visual/08_Arama.png) | [E26B_Arama](Admin/Screen/E26B_Arama.md) | 0–23 #F4FBF8, 26–33 #F4FBF8, 35–125 #F4FBF8, 128–204 #F4FBF8, 213–843 #F4FBF8 |
| [09_Sonucsuz](Admin/Visual/09_Sonucsuz.png) | [E26C_Sonuc_Yok](Admin/Screen/E26C_Sonuc_Yok.md) | 0–23 #F4FBF8, 26–33 #F4FBF8, 35–125 #F4FBF8, 128–843 #F4FBF8 |
| [10_Dizin_Hata](Admin/Visual/10_Dizin_Hata.png) | [E26D_Dizin_Hatasi](Admin/Screen/E26D_Dizin_Hatasi.md) | 0–23 #F4FBF8, 26–33 #F4FBF8, 35–125 #F4FBF8, 128–490 #F4FBF8, 499–843 #F4FBF8 |
| [11_Panel_Hata](Admin/Visual/11_Panel_Hata.png) | [E25E_Panel_Hatasi](Admin/Screen/E25E_Panel_Hatasi.md) | 0–23 #10192C, 35–55 #10192C, 56–446 #F3F6FA, 455–843 #F3F6FA |
