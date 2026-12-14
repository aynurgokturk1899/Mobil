import 'package:material_ui/material_ui.dart';
import '../../models/medication_model.dart';

class AssignMedicationScreen extends StatefulWidget {
  final String patientName;
  final List<MedicationModel> medications;

  const AssignMedicationScreen({
    super.key,
    required this.patientName,
    required this.medications,
  });

  @override
  State<AssignMedicationScreen> createState() => _AssignMedicationScreenState();
}

class _AssignMedicationScreenState extends State<AssignMedicationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _dosageController = TextEditingController();
  final _timeController = TextEditingController(text: '09:00');
  final _instructionController = TextEditingController(text: 'Tok karnına');

  @override
  void dispose() {
    _nameController.dispose();
    _dosageController.dispose();
    _timeController.dispose();
    _instructionController.dispose();
    super.dispose();
  }

  void _addMedication() {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      widget.medications.add(
        MedicationModel(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          name: _nameController.text.trim(),
          dosage: _dosageController.text.trim(),
          time: _timeController.text.trim(),
          instruction: _instructionController.text.trim(),
        ),
      );
      _nameController.clear();
      _dosageController.clear();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('İlaç hastanın takvimine eklendi.'),
        backgroundColor: Colors.teal,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('${widget.patientName} - İlaç Planı')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Yeni İlaç Ekle',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _nameController,
                      decoration: const InputDecoration(
                        labelText: 'İlaç Adı (Örn: Parol 500 mg)',
                        border: OutlineInputBorder(),
                      ),
                      validator: (v) => (v == null || v.trim().isEmpty) ? 'İlaç adı zorunlu' : null,
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: _dosageController,
                            decoration: const InputDecoration(
                              labelText: 'Doz (Örn: 1 Tablet)',
                              border: OutlineInputBorder(),
                            ),
                            validator: (v) => (v == null || v.trim().isEmpty) ? 'Doz zorunlu' : null,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: TextFormField(
                            controller: _timeController,
                            decoration: const InputDecoration(
                              labelText: 'Saat (Örn: 13:30)',
                              border: OutlineInputBorder(),
                            ),
                            validator: (v) => (v == null || v.trim().isEmpty) ? 'Saat zorunlu' : null,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _instructionController,
                      decoration: const InputDecoration(
                        labelText: 'Kullanım Talimatı',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 16),
                    FilledButton.icon(
                      onPressed: _addMedication,
                      icon: const Icon(Icons.add),
                      label: const Text('İlaç Takvimine Ekle'),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Tanımlı İlaçlar (${widget.medications.length})',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          ...widget.medications.map(
            (med) => Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                leading: const CircleAvatar(child: Icon(Icons.medication)),
                title: Text(med.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text('${med.dosage} • Saat ${med.time} (${med.instruction})'),
                trailing: IconButton(
                  icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                  onPressed: () => setState(() => widget.medications.remove(med)),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}