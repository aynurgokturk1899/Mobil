# D02 · Gün seçimi

[Diyetisyen dizini](../README.md) · [Ortak görünüm](../Rules/01_Gorunum.md) · [Bileşenler](../Layers/Presentation.md) · [Örnek veriler](../Quality/01_Ornek_Veriler.md)

## Görev
`lib/screens/expert/meal_plan_form.dart` içindeki diyetisyen görünümünü gerçek Flutter bileşenleriyle üret. D01 veya D06 içinde Gün alanına dokun.

## Yerleşim
DropdownButtonFormField kullan. İlk değer “Her gün”. Açık menü örnekte y120 civarında başlar, yatayda ekranı kaplar, seçili satır koyulaşır. Satırlar 48 dp.

## İçerik ve durum
Her gün, Pazartesi, Salı, Çarşamba, Perşembe, Cuma, Cumartesi, Pazar sırasını 0–7 ile eşleştir. Metin girişine izin verme.

## Kabul
Pazar seçiminde kayıt alanı day=7 olmalı. Dışarı dokunup kapatmak önceki seçimi ve metinleri korur.

## Görsel referans

![21_Gun](../Visual/21_Gun.png)

### Flutter referansı · meal_plan_form.dart

Aşağıdaki kesitteki değerler ve koşullar bağlayıcıdır. İlgili bileşene uygula.

```dart
                widget.patient['username'],
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 20),
              DropdownButtonFormField<int>(
                initialValue: day,
                decoration: const InputDecoration(
                  labelText: 'Gün',
                  border: OutlineInputBorder(),
                ),
                items: [
                  for (final e in planDays.indexed)
                    DropdownMenuItem(value: e.$1, child: Text(e.$2)),
                ],
                onChanged: busy ? null : (v) => day = v ?? 0,
              ),
              for (final e in fields.entries) ...[
```
