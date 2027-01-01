# Hasta paneli • durum ve iş kuralları

Panelin tab değeri başlangıçta 0. 1 ve 2 haftalık listelerdir. 3 hem gelen kutusunu hem paneli yeniler. 4 push ile oyun açar, tab değişmez. Yeni takvim görünümü bugünü seçer. Yerel gün değişince seçimi ve verileri yenile. Uygulama görünürken yaklaşık 10 saniyelik yenilemeyi sürdür. Kaydetme sırasında eski yenileme sonucunu uygulama.

Planları yerel gün, haftanın günü ve tarih aralığıyla süz. Haftayı pazartesiden pazara yedi ayrı yerel tarih ile kur. Bugünkü ilerleme işaretli satır / o günkü satır. Boş listede oran hesaplama. Kullanıcı ilk işarete bastığında başka yazma başlatma. Başarılı yanıtla yalnız ilgili anahtarı değiştir. Hatada aynı durumu ve “Durum kaydedilemedi. Tekrar deneyin.” bildirimini koru.


### Flutter referansı · patient_repository.dart

Aşağıdaki kesitteki değerler ve koşullar bağlayıcıdır. İlgili bileşene uygula.

```dart
String localDay(DateTime day) => day.toIso8601String().split('T').first;
bool scheduledOn(RecordData plan, DateTime day) {
  final date = localDay(day);
  return plan['archived_at'] == null &&
      (plan['day'] == 0 || plan['day'] == day.weekday) &&
      (plan['start_date'] == null || date.compareTo(plan['start_date']) >= 0) &&
      (plan['end_date'] == null || date.compareTo(plan['end_date']) <= 0);
}

class PatientData {
  final List<RecordData> team, meds, meals;
  final Set<String> completed;
  final RecordData profile;
  PatientData(this.team, this.meds, this.meals, this.completed, this.profile);
  static String key(bool med, int id, DateTime date) =>
      '$med/$id/${localDay(date)}';
}
```

### Flutter referansı · patient_dashboard.dart

Aşağıdaki kesitteki değerler ve koşullar bağlayıcıdır. İlgili bileşene uygula.

```dart
  void select(int index) {
    if (index == 3) {
      inbox.fetch();
      refresh();
    }
    if (index == 4) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const GameRoomScreen()),
      );
      return;
    }
    setState(() => tab = index);
  }

  Future<void> mark(PatientData d, bool med, int id, bool value) async {
    if (saving) return;
    if (!DateUtils.isSameDay(today, DateTime.now())) {
      await refresh();
      return;
    }
    invalidateRefresh();
    final date = today;
    setState(() => saving = true);
    try {
      await repo.mark(med, id, date, value);
      if (!mounted) return;
      final key = PatientData.key(med, id, date);
      if (value) {
        d.completed.add(key);
      } else {
        d.completed.remove(key);
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Durum kaydedilemedi. Tekrar deneyin.')),
        );
      }
    } finally {
      if (mounted) setState(() => saving = false);
    }
  }

```
