import 'package:material_ui/material_ui.dart';

import '../../repositories/admin_repository.dart';

class PatientDirectory extends StatefulWidget {
  const PatientDirectory(this.repo, {super.key});
  final AdminRepository repo;
  @override
  State<PatientDirectory> createState() => _DirectoryState();
}

class _DirectoryState extends State<PatientDirectory> {
  late var data = widget.repo.patients();
  String query = '';
  String normalize(String s) =>
      s.replaceAll('İ', 'i').replaceAll('I', 'ı').toLowerCase();
  String experts(List rows, String role) {
    final matches = rows
        .where((e) => e['role'] == role)
        .map(
          (e) =>
              "${e['name']} · ${e['approved'] == true ? 'Onaylı' : 'Onay bekliyor'}",
        );
    return matches.isEmpty ? 'Atanmamış' : matches.join(', ');
  }

  Future<void> reload() async {
    final next = widget.repo.patients();
    setState(() {
      data = next;
    });
    try {
      await next;
    } catch (_) {
      // FutureBuilder displays the retry action even for immediate failures.
    }
  }
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('Kayıtlı hastalar'),
      actions: [
        IconButton(
          onPressed: reload,
          icon: const Icon(Icons.refresh),
          tooltip: 'Yenile',
        ),
      ],
    ),
    body: SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: const InputDecoration(
                labelText: 'Hasta adıyla ara',
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (v) => setState(() => query = normalize(v.trim())),
            ),
          ),
          Expanded(
            child: FutureBuilder(
              future: data,
              builder: (context, s) {
                if (s.hasError) {
                  return Center(
                    child: TextButton(
                      onPressed: reload,
                      child: const Text('Hastalar yüklenemedi. Tekrar dene'),
                    ),
                  );
                }
                if (s.connectionState != ConnectionState.done) {
                  return const Center(child: CircularProgressIndicator());
                }
                final rows = s.requireData
                    .where((p) => normalize(p['patient_name']).contains(query))
                    .toList();
                if (rows.isEmpty) {
                  return const Center(child: Text('Hasta bulunamadı.'));
                }
                return ListView.separated(
                  itemCount: rows.length,
                  separatorBuilder: (_, _) => const Divider(),
                  itemBuilder: (_, i) {
                    final p = rows[i];
                    return ListTile(
                      isThreeLine: true,
                      title: Text(p['patient_name']),
                      subtitle: Text(
                        "Doktor: ${experts(p['experts'], 'DOCTOR')}\nDiyetisyen: ${experts(p['experts'], 'DIETITIAN')}",
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    ),
  );
}
