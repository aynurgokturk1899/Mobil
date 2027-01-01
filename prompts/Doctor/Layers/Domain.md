# İş kuralları ve gezinme

İlk sekme 0. Her seçimde veri yenilenir. Sekme 4 ayrıca gelen kutusunu çeker. Aynı sekmeye dönünce doğru başlık ve seçimi koru. Hasta kartından open(p,2) ilaç, open(p,3) yemek, open(p,4) konuşma açar. Ayrıntıdan geri dönerken paneli yeniden yükle.

Onaylar ekranında tek approving kimliği tut. İşlem bitene kadar diğer onayları da kapat. Onay hasta bağlantısını günceller. Uzman hesabına rol vermez. İlaç formunda değişiklik başarılıysa true döndür ve yalnız ilgili çizelgeyi yenile.

Yerel tarih biçimi gg.aa.yyyy. Saatli kayıtta “ · SS:dd” ekle. Gün 0 Her gün, 1 Pazartesi, 7 Pazar. Başka sayı kabul etme. Taslak alanlarının baş ve son boşluklarını kırp. İlaç adı ve doz zorunlu. Açıklama ile bitiş isteğe bağlı. Yeni kayıtta saat 09:00, başlangıç yerel bugün. Bitiş başlangıçla aynı olabilir. Tarihleri YYYY-MM-DD ve saati HH:mm sakla.


### Flutter referansı · clinician_panel.dart

Aşağıdaki kesitteki değerler ve koşullar bağlayıcıdır. İlgili bileşene uygula.

```dart
  Future<void> refresh() async {
    final next = widget.repository.load();
    setState(() {
      data = next;
    });
    try {
      await next;
    } catch (_) {
      /* FutureBuilder renders the retry action. */
    }
  }

  void select(int index) {
    if (index == 4) inbox.fetch();
    setState(() => tab = index);
    refresh();
  }

  Future<void> approve(int patient) async {
    if (approving != null) return;
    setState(() => approving = patient);
    try {
      await widget.repository.approve(patient);
      if (mounted) await refresh();
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('İstek onaylanamadı. Listeyi yenileyin.'),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => approving = null);
    }
  }

  Future<void> open(RecordData patient, int page) async {
    await Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (_) => page == 4
            ? PatientMessagesScreen(
                expert: patient,
                messages: widget.repository,
                inbox: inbox,
              )
            : ClinicianPatientPage(
                patient: patient,
                repository: widget.repository,
                page: page,
              ),
      ),
    );
    if (mounted) await refresh();
  }

```

### Flutter referansı · clinician_patient_page.dart

Aşağıdaki kesitteki değerler ve koşullar bağlayıcıdır. İlgili bileşene uygula.

```dart
String dateLabel(String value) {
  final dt = DateTime.parse(value).toLocal();
  String pad(int n) => n.toString().padLeft(2, '0');
  return '${pad(dt.day)}.${pad(dt.month)}.${dt.year}${value.length > 10 ? ' · ${pad(dt.hour)}:${pad(dt.minute)}' : ''}';
}
```
