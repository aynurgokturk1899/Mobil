# E20 · Danışanın yemek çizelgesi

[Diyetisyen dizini](../README.md) · [Ortak görünüm](../Rules/01_Gorunum.md) · [Bileşenler](../Layers/Presentation.md) · [Örnek veriler](../Quality/01_Ornek_Veriler.md)

## Görev
`lib/screens/expert/clinician_patient_page.dart` içindeki diyetisyen görünümünü gerçek Flutter bileşenleriyle üret. E16A satırı veya E23 Yemek Çizelgesi → page 2. Alt navigasyon görünmez.

## Yerleşim
Üstte açık tema yüzeyi, geri oku, danışan adı Deneme, sağda Yenile. İkinci satırda x16 “Yemek Çizelgesi”, sağda x238 y64 artı simgeli “Yeni öğün”. Boşken kalan alan ortasında “Aktif plan yok.”.

## İçerik ve durum
Dolu örnek kart x16 y128. Başlık Kahvaltı. Ayrı satırlarda Her gün · 1 porsiyon, 07:00 – 09:00, Test satırı 1, Test satırı 2, 350 kcal. Boş isteğe bağlı alanlar yer tutmasın. Kendi kaydında altta ortalanan Düzenle ve Arşivle.

## Kabul
Yeni öğün D01, Düzenle D06, Arşivle D07 açar. Arşiv sonrası son satır kaybolmalı, Yeni öğün görünmeye devam etmeli. Hata ve boş durumu ayır.

## Görsel referans

![05_Bos_Cizelge](../Visual/05_Bos_Cizelge.png)

![12_Cizelge](../Visual/12_Cizelge.png)

![22_Arsiv_Sonrasi](../Visual/22_Arsiv_Sonrasi.png)

### Flutter referansı · clinician_patient_page.dart

Aşağıdaki kesitteki değerler ve koşullar bağlayıcıdır. İlgili bileşene uygula.

```dart
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text(widget.patient['username']),
      actions: [
        IconButton(
          onPressed: refresh,
          tooltip: 'Yenile',
          icon: const Icon(Icons.refresh),
        ),
      ],
    ),
    body: SafeArea(
      child: Column(
        children: [
          ListTile(
            title: Text(
              chat
                  ? 'Mesajlar'
                  : medication
                  ? (diet ? 'İlaç Planları' : 'İlaç Yönetimi')
                  : (diet ? 'Yemek Çizelgesi' : 'Yemek Planı'),
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            trailing: editable
                ? FilledButton.icon(
                    onPressed: () => edit(),
                    icon: const Icon(Icons.add),
                    label: Text(diet ? 'Yeni öğün' : 'Yeni plan'),
                  )
                : null,
          ),
          Expanded(
            child: FutureBuilder<List<RecordData>>(
              future: data,
              builder: (context, s) {
                if (!s.hasData && s.connectionState != ConnectionState.done) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (!s.hasData) {
                  return Center(
                    child: TextButton(
                      onPressed: refresh,
                      child: const Text('Yüklenemedi. Tekrar dene'),
                    ),
                  );
                }
                if (s.requireData.isEmpty) {
                  return Center(
                    child: Text(chat ? 'Henüz mesaj yok.' : 'Aktif plan yok.'),
                  );
                }
                return ListView.builder(
                  reverse: chat,
                  padding: const EdgeInsets.all(12),
```
