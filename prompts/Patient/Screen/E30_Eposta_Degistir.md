# E30 · E-postayı değiştir • AlertDialog

[Hasta paketi](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Ortak bileşenler](../Layers/Presentation.md)

## Görev ve giriş
Mevcut Flutter görünümünü yeniden üret. [E05](E05_Hasta_Profili_Duzenle.md) Giriş e-postası kartından aç. Arka formu ve kaydırma konumunu koru.

Kaynak bileşenler `lib/screens/patient/patient_profile.dart`.

## Yerleşim
Ekranı karart. Ortada açık Material diyaloğu. Başlık “E-postayı değiştir”. Tek alan “Yeni e-posta”. Klavye açıkken eylemleri erişilebilir tut.

Solda Vazgeç, sağda Doğrulama iste. Aynı adres veya geçersiz biçimde “Farklı ve geçerli bir adres girin” hatasını göster.

## Eylemler ve görsel durumlar
Sadece yeni adres için doğrulama iste. Başarı mesajı “Değişiklik istendi. Mevcut ve yeni adresinize gelen doğrulama bağlantılarını kontrol edin.”. Kullanıcı kaydının e-posta alanını doğrudan güncelleme.

## Ölçü ve örnek durum
Referansta diyalog x55 y310, 280 × 224. Girdi alt çizgili. Vazgeç metin düğmesi, Doğrulama iste koyu dolgulu kapsül.

## Kabul testi
Vazgeç ağ isteği oluşturmaz. Başarısız işlemde “E-posta değişikliği başlatılamadı. Tekrar deneyin.” mesajı görünür.

390 × 844 dp örneğiyle karşılaştır. Sonra 320 dp genişlikte ve 1,3 yazı ölçeğinde dene. Yatay taşma, erişilemeyen eylem veya içeriği örten alt çubuk bırakma.

## Görsel referans

![09_Eposta](../Visual/09_Eposta.png)

### Flutter referansı · patient_profile.dart

Aşağıdaki kesitteki değerler ve koşullar bağlayıcıdır. İlgili bileşene uygula.

```dart
  Future<void> changeEmail() async {
    String email = '';
    final key = GlobalKey<FormState>();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('E-postayı değiştir'),
        content: Form(
          key: key,
          child: TextFormField(
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(labelText: 'Yeni e-posta'),
            onChanged: (v) => email = v.trim(),
            validator: (_) =>
                !RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email) ||
                    email.toLowerCase() == widget.user.email.toLowerCase()
                ? 'Farklı ve geçerli bir adres girin'
                : null,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Vazgeç'),
          ),
          FilledButton(
            onPressed: () {
              if (key.currentState!.validate()) Navigator.pop(ctx, true);
            },
            child: const Text('Doğrulama iste'),
          ),
        ],
      ),
    );
    if (!mounted || confirmed != true) return;
    setState(() => saving = true);
    var message =
        'Değişiklik istendi. Mevcut ve yeni adresinize gelen doğrulama bağlantılarını kontrol edin.';
    try {
      await widget.repo.requestEmail(email);
    } catch (_) {
      message = 'E-posta değişikliği başlatılamadı. Tekrar deneyin.';
    }
    if (!mounted) return;
    setState(() => saving = false);
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

```
