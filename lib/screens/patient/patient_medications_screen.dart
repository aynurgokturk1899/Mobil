import 'package:material_ui/material_ui.dart';
import '../../models/medication_model.dart';

class PatientMedicationsScreen extends StatefulWidget {
  final List<MedicationModel> medications;
  final VoidCallback onUpdate;

  const PatientMedicationsScreen({
    super.key,
    required this.medications,
    required this.onUpdate,
  });

  @override
  State<PatientMedicationsScreen> createState() => _PatientMedicationsScreenState();
}

class _PatientMedicationsScreenState extends State<PatientMedicationsScreen> {
  String _filter = 'Tümü'; // Tümü, Bekleyen, Alınan

  @override
  Widget build(BuildContext context) {
    final filteredList = widget.medications.where((m) {
      if (_filter == 'Bekleyen') return !m.isTaken;
      if (_filter == 'Alınan') return m.isTaken;
      return true;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('İlaç Takvimim')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: SegmentedButton<String>(
              segments: const [
                ButtonSegment(value: 'Tümü', label: Text('Tümü')),
                ButtonSegment(value: 'Bekleyen', label: Text('Bekleyen')),
                ButtonSegment(value: 'Alınan', label: Text('Alınan')),
              ],
              selected: {_filter},
              onSelectionChanged: (sel) => setState(() => _filter = sel.first),
            ),
          ),
          Expanded(
            child: filteredList.isEmpty
                ? const Center(child: Text('Bu kategoride ilaç bulunmuyor.'))
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: filteredList.length,
                    itemBuilder: (context, index) {
                      final med = filteredList[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        child: CheckboxListTile(
                          value: med.isTaken,
                          onChanged: (val) {
                            setState(() => med.isTaken = val ?? false);
                            widget.onUpdate();
                          },
                          secondary: CircleAvatar(
                            backgroundColor: med.isTaken
                                ? Colors.green.withValues(alpha: 0.15)
                                : Colors.teal.withValues(alpha: 0.15),
                            child: Icon(
                              med.isTaken ? Icons.check_circle : Icons.medication_liquid,
                              color: med.isTaken ? Colors.green : Colors.teal,
                            ),
                          ),
                          title: Text(
                            med.name,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              decoration: med.isTaken ? TextDecoration.lineThrough : null,
                            ),
                          ),
                          subtitle: Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: Text(
                              'Doz: ${med.dosage}  •  Saat: ${med.time}\nTalimat: ${med.instruction}',
                            ),
                          ),
                          isThreeLine: true,
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}