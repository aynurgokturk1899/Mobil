import 'package:material_ui/material_ui.dart';

import '../../repositories/clinician_repository.dart';
import '../../repositories/care_repository.dart';
import '../patient/patient_messages_screen.dart';
import '../visible_refresh.dart';

class CareContacts extends StatefulWidget {
  const CareContacts(this.repo, {super.key});
  final ClinicianRepository repo;
  @override
  State<CareContacts> createState() => _ContactsState();
}

class _ContactsState extends State<CareContacts>
    with VisibleRefresh<CareContacts> {
  late var data = widget.repo.contacts();
  @override
  void initState() {
    super.initState();
    poll(() => true, widget.repo.contacts, (v) => data = Future.value(v));
  }

  void reload() {
    invalidateRefresh();
    setState(() => data = widget.repo.contacts());
  }

  Future<void> open(RecordData row) async {
    final title = "${row['peer_name']} • Hasta: ${row['patient_name']}";
    await Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (_) => PatientMessagesScreen(
          expert: {'id': row['peer_id'], 'username': title},
          messages: CareRepository(widget.repo.sender, row['patient_id']),
          inbox: null,
        ),
      ),
    );
    if (mounted) reload();
  }

  @override
  Widget build(BuildContext context) => FutureBuilder(
    future: data,
    builder: (context, s) {
      if (s.hasError) {
        return TextButton(
          onPressed: reload,
          child: const Text('Ortak hastalar yüklenemedi. Tekrar dene'),
        );
      }
      if (!s.hasData) return const LinearProgressIndicator();
      final rows = s.requireData;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Text(
              widget.repo.dietitian
                  ? 'Ortak hastalarımın doktorları'
                  : 'Ortak hastalarımın diyetisyenleri',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          if (rows.isEmpty) const Text('Onaylı ortak hasta yok.'),
          for (final r in rows)
            Card(
              child: ListTile(
                leading: const Icon(Icons.forum_outlined),
                title: Text(r['peer_name']),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Hasta: ${r['patient_name']}"),
                    if (r['last_message'] != null)
                      Text(
                        "Gelen: ${r['last_message']}",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                  ],
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => open(r),
              ),
            ),
        ],
      );
    },
  );
}
