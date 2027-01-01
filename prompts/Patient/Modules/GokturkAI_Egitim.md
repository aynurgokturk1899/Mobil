# GöktürkAI · Eğitim, yönlendirme ve telefon bağlantısı

[Hasta sohbeti](GokturkAI.md) · [Ekran](../Screen/E32_GokturkAI.md) · [Arşiv](../Screen/E33_GokturkAI_Arsiv.md)

## P-H-AI.1 · Eğitim verisi

Projenin yerel masaüstü çalışma alanındaki local_ai/examples.json, altı menüye ait 96 farklı Türkçe soru içerir. Her grubun menu alanı hedefi, questions alanı farklı soruları, answer alanı eğitim yanıtını taşır. Ek test sorularını eğitime katma. Gerçek hasta konuşmalarını örnek veri olarak kullanma.

|Hedef|Mobil karşılık|
|---|---|
|İlaçlarım|Alt menüde İlaçlarım|
|Yemek Çizelgem|Yemekler sekmesi|
|Mesajlarım|Mesajlar, onaylı uzman ve Mesaj yaz|
|Sağlık Oyunu|Oyun sekmesi|
|Çıkış Yap|Hasta panelinde sağ üst simge|
|Sağlık Asistanım|İlaçlarım veya Yemekler içindeki gün seçimi|

## P-H-AI.2 · Menü adaptörü

assistant.py içinde Qwen2.5-0.5B-Instruct tabanını kullan. Soru ve yanıt çiftlerini 42 tohumu ile karıştır. LoRA için q_proj ve v_proj, 12–23 katmanları, sıra 8 ve alfa 16 kullan. İlk menü eğitimi dört dönem, AdamW öğrenme oranı 0,00065. Var olan adaptörü genişletme iki dönem ve 0,00025. extension.json içinde 12 soruluk menü deneyinde 10 eşleşmeden 12 eşleşmeye geçilmiştir. Bu sonuç genel sohbet doğruluğunu ölçmez.

## P-H-AI.3 · Çalışma zamanı

Telefonda Python modeli çalıştırma. USB bağlantısında ADB ile cihazın 8765 portunu bilgisayardaki 8766 köprüsüne yönlendir. Bilgisayarda tool/start_gokturk.py ve tool/gokturk_bridge.py akışına uy. GOKTURK_ROOT verilmezse masaüstünde jakarta2-main beklenir. POST /ask, X-Local-Chat başlığı 1, question ve history alanları kullanılır. Son üç soru ve yanıt çifti dışında profil, oturum anahtarı ve hasta kayıtlarını taşıma.

Önce güvenlik denetimini uygula. Menü yönlendirmesinde tek ve tutarlı hedefi mobil açıklamaya çevir. Bilinen soruda adaptör kullanılamıyorsa normalleştirilmiş soru eşlemesine dön. Genel sohbette bilgisayarın 8765 portundaki masaüstü servisini kullan. Masaüstü çalışma zamanı Qwen3-4B-Instruct-2507 Q4_K_M ve llama.cpp kullanır. Menü adaptörüyle genel sohbet modelini birbirine karıştırma.

## P-H-AI.4 · Eksik bağımlılıklar ve kabul

Bu prompt paketinde ağırlıklar, özgün eğitim verisi ve masaüstü çalışma ortamı yoktur. Bunlar olmadan birebir yanıt üretildiğini iddia etme. Görsel test için sabit yanıt kullan. Üretimde servis yoksa soruyu girişte koru ve bağlantı hatasını göster. 301 karakteri, ikinci eşzamanlı gönderimi, arşiv ayrımını ve son üç çift sınırını kontrol et. Otomatik plan değişikliği yapma.
