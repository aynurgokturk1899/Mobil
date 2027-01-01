# D03 · Saat seçimi

[Doktor dizini](../README.md) · [Ortak görünüm](../Rules/01_Gorunum.md) · [Bileşenler](../Layers/Presentation.md) · [Örnek veriler](../Quality/01_Ornek_Veriler.md)

## Görev
`lib/screens/expert/clinician_patient_page.dart` içindeki doktor görünümünü gerçek Flutter bileşenleriyle üret. Saat satırına dokun. Seçici başlangıç saati mevcut period değeridir.

## Yerleşim
Material showTimePicker kullan. Ekranı karart, ortada yuvarlatılmış diyalog. 390 dp örneğinde x16 y164. Üstte büyük saat ve dakika, altta kadran, sol altta klavye simgesi, sağda iptal ve onay.

## İçerik ve durum
Test ortamında 9:00 AM gösterilir. Material düğme metinleri ve 12/24 saat düzeni uygulama yerelleştirmesini izlesin. Form satırında iki basamaklı 24 saat HH:mm biçimi kullan.

## Kabul
İptal önceki saati korur. Örnek 9:05 seçimi 09:05 görünmeli. Başka form alanına yazma.

## Görsel referans

![09_Saat](../Visual/09_Saat.png)

## Uygulama ayrıntıları

Saati iki basamaklı saat ve dakika şeklinde göster. Seçim iptalinde ilk değer korunmalı.
