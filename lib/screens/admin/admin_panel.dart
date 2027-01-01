import 'package:material_ui/material_ui.dart';

import '../../repositories/admin_repository.dart';
import 'patient_directory.dart';

class AdminPanel extends StatefulWidget {
  const AdminPanel({
    super.key,
    required this.logout,
    this.repository = const AdminRepository(),
  });
  final VoidCallback logout;
  final AdminRepository repository;
  @override
  State<AdminPanel> createState() => _AdminPanelState();
}

class _AdminPanelState extends State<AdminPanel> {
  static const navy = Color(0xff10192c);
  static const teal = Color(0xff00796b);
  late Future<List<Application>> data = widget.repository.list();
  bool history = false;
  bool saving = false;

  Future<void> reload() async {
    final next = widget.repository.list();
    setState(() {
      data = next;
    });
    try {
      await next;
    } catch (_) {
      /* FutureBuilder shows the retry action. */
    }
  }

  Future<void> decide(Application item, bool approve) async {
    if (saving) return;
    final choice = approve ? 'Onayla' : 'Reddet';
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(
          approve ? 'Uzman yetkisi verilsin mi?' : 'Başvuru reddedilsin mi?',
        ),
        content: Text(
          '${item.name} · ${item.title}\n${item.email}\n${item.institution}\n\n${approve ? 'Yalnızca kimliğini ve görevini doğruladığınız başvuruları onaylayın.' : 'Bu hesaba uzman yetkisi verilmeyecek.'}',
        ),
        actions: [
          IconButton(
            tooltip: 'Kayıtlı hastalar',
            icon: const Icon(Icons.people_outline),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute<void>(
                builder: (_) => PatientDirectory(widget.repository),
              ),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Vazgeç'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(choice),
          ),
        ],
      ),
    );
    if (!mounted || confirmed != true || saving) return;
    setState(() => saving = true);
    try {
      await widget.repository.review(item.id, approve);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              approve ? 'Başvuru onaylandı.' : 'Başvuru reddedildi.',
            ),
          ),
        );
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Karar doğrulanamadı. Güncel listeyi kontrol edin.'),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => saving = false);
        await reload();
      }
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xfff3f6fa),
    appBar: AppBar(
      backgroundColor: navy,
      foregroundColor: Colors.white,
      title: const Text('Yönetici Paneli'),
      actions: [
        IconButton(
          tooltip: 'Kayıtlı hastalar',
          icon: const Icon(Icons.people_outline),
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute<void>(
              builder: (_) => PatientDirectory(widget.repository),
            ),
          ),
        ),
        IconButton(
          onPressed: saving ? null : reload,
          tooltip: 'Yenile',
          icon: const Icon(Icons.refresh),
        ),
        IconButton(
          onPressed: saving ? null : widget.logout,
          tooltip: 'Çıkış yap',
          icon: const Icon(Icons.logout),
        ),
      ],
    ),
    body: SafeArea(
      child: FutureBuilder<List<Application>>(
        future: data,
        builder: (context, s) {
          if (s.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!s.hasData) {
            return Center(
              child: TextButton.icon(
                onPressed: reload,
                icon: const Icon(Icons.refresh),
                label: const Text('Başvurular yüklenemedi. Tekrar dene'),
              ),
            );
          }
          final all = s.requireData;
          final pending = all.where((a) => a.status == 'PENDING').toList();
          final rows = history
              ? all.where((a) => a.status != 'PENDING').toList()
              : pending;
          return Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 680),
              child: RefreshIndicator(
                onRefresh: reload,
                child: ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.all(16),
                  children: [
                    const SizedBox(height: 6),
                    Text(
                      'Uzman başvuruları',
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(color: navy, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: navy,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Row(
                        children: [
                          for (final role in ['DOCTOR', 'DIETITIAN'])
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Icon(
                                    role == 'DOCTOR'
                                        ? Icons.medical_services_outlined
                                        : Icons.restaurant_outlined,
                                    color: const Color(0xff62dfd7),
                                  ),
                                  const SizedBox(height: 10),
                                  Text(
                                    role == 'DOCTOR' ? 'Doktor' : 'Diyetisyen',
                                    style: const TextStyle(
                                      color: Colors.white70,
                                    ),
                                  ),
                                  Text(
                                    '${pending.where((a) => a.role == role).length} bekliyor',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 17,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                    SegmentedButton<bool>(
                      segments: const [
                        ButtonSegment(value: false, label: Text('Bekleyenler')),
                        ButtonSegment(value: true, label: Text('Geçmiş')),
                      ],
                      selected: {history},
                      onSelectionChanged: saving
                          ? null
                          : (v) => setState(() => history = v.first),
                    ),
                    const SizedBox(height: 14),
                    if (saving) const LinearProgressIndicator(),
                    if (rows.isEmpty)
                      Padding(
                        padding: const EdgeInsets.all(24),
                        child: Text(
                          history
                              ? 'Henüz karar verilmedi.'
                              : 'Bekleyen başvuru yok.',
                          textAlign: TextAlign.center,
                        ),
                      ),
                    for (final a in rows)
                      Card(
                        color: Colors.white,
                        margin: const EdgeInsets.only(bottom: 14),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Text(
                                a.title,
                                style: const TextStyle(
                                  color: teal,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                a.name,
                                style: Theme.of(context).textTheme.titleLarge,
                              ),
                              Text(a.email),
                              const SizedBox(height: 10),
                              Text(a.institution),
                              Text(
                                '${a.date.day}.${a.date.month}.${a.date.year}',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                              const Divider(height: 26),
                              if (history)
                                Text(
                                  a.status == 'APPROVED'
                                      ? 'Onaylandı'
                                      : 'Reddedildi',
                                  style: TextStyle(
                                    color: a.status == 'APPROVED'
                                        ? teal
                                        : Colors.red.shade800,
                                    fontWeight: FontWeight.bold,
                                  ),
                                )
                              else
                                Row(
                                  children: [
                                    Expanded(
                                      child: OutlinedButton(
                                        onPressed: saving
                                            ? null
                                            : () => decide(a, false),
                                        child: const Text('Reddet'),
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: FilledButton(
                                        onPressed: saving
                                            ? null
                                            : () => decide(a, true),
                                        child: const Text('Onayla'),
                                      ),
                                    ),
                                  ],
                                ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    ),
  );
}
