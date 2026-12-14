import 'package:material_ui/material_ui.dart';
import '../../models/user_model.dart';
import '../../models/medication_model.dart';
import '../../models/meal_model.dart';
import 'assign_medication_screen.dart';
import 'assign_meal_screen.dart';
import 'expert_messages_screen.dart';

class ExpertDashboard extends StatefulWidget {
  final UserModel user;
  final VoidCallback onLogout;

  const ExpertDashboard({
    super.key,
    required this.user,
    required this.onLogout,
  });

  @override
  State<ExpertDashboard> createState() => _ExpertDashboardState();
}

class _ExpertDashboardState extends State<ExpertDashboard> {
  int _tabIndex = 0;

 final _patients = [
    {
      'name': 'Aynur Göktürk',
      'note': 'Genel Takip • D Vitamini ve Dengeli Beslenme',
      'meds': [
        MedicationModel(
          id: '1',
          name: 'D-Vitamini 1000 IU',
          dosage: '2 Damla',
          time: '09:30',
          instruction: 'Kahvaltıdan sonra',
        ),
      ],
      'meals': [
        MealModel(
          id: '1',
          mealType: 'Kahvaltı',
          description: '2 haşlanmış yumurta, ceviz, tam buğday ekmeği',
          calories: 410,
          timeRange: '08:00 - 09:30',
        ),
      ],
    },
    {
      'name': 'Mehmet Demir',
      'note': 'Demir Eksikliği ve Sporcu Beslenmesi',
      'meds': <MedicationModel>[],
      'meals': <MealModel>[],
    },
  ];

  final _pendingApprovals = [
    {'name': 'Zeynep Arslan', 'detail': 'Yeni hasta danışmanlık talebi'},
    {'name': 'Caner Yıldız', 'detail': 'Program yenileme onayı'},
  ];
  @override
  Widget build(BuildContext context) {
    final bool isDoctor = widget.user.role == UserRole.doktor;
    final Color themeColor = isDoctor ? Colors.teal : Colors.deepOrange;

    return Scaffold(
      appBar: AppBar(
        title: Text(isDoctor ? 'Doktor Paneli' : 'Diyetisyen Paneli'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout_rounded),
            tooltip: 'Çıkış Yap',
            onPressed: widget.onLogout,
          ),
        ],
      ),
      body: _tabIndex == 0 ? _buildPatientsTab(isDoctor, themeColor) : _buildApprovalsTab(),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tabIndex,
        onDestinationSelected: (idx) => setState(() => _tabIndex = idx),
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.people_outline),
            selectedIcon: Icon(Icons.people),
            label: 'Hastalarım',
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: _pendingApprovals.isNotEmpty,
              label: Text('${_pendingApprovals.length}'),
              child: const Icon(Icons.fact_check_outlined),
            ),
            selectedIcon: const Icon(Icons.fact_check),
            label: 'Onay Listesi',
          ),
        ],
      ),
    );
  }

  Widget _buildPatientsTab(bool isDoctor, Color themeColor) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: themeColor.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: themeColor.withValues(alpha: 0.3)),
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 26,
                backgroundColor: themeColor,
                child: Icon(
                  isDoctor ? Icons.medical_services : Icons.restaurant_menu,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.user.fullName,
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      widget.user.specializationOrNote ?? widget.user.role.label,
                      style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Text(
          'Takipteki Hastalar (${_patients.length})',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        ..._patients.map((patient) {
          final String pName = patient['name'] as String;
          final List<MedicationModel> pMeds = patient['meds'] as List<MedicationModel>;
          final List<MealModel> pMeals = patient['meals'] as List<MealModel>;

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(child: Text(pName[0])),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(pName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                            Text(patient['note'] as String, style: const TextStyle(fontSize: 12)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const Divider(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: FilledButton.tonalIcon(
                          onPressed: () async {
                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => isDoctor
                                    ? AssignMedicationScreen(patientName: pName, medications: pMeds)
                                    : AssignMealScreen(patientName: pName, meals: pMeals),
                              ),
                            );
                            setState(() {});
                          },
                          icon: Icon(isDoctor ? Icons.medication : Icons.local_dining, size: 18),
                          label: Text(isDoctor ? 'İlaç Yaz (${pMeds.length})' : 'Diyet Yaz (${pMeals.length})'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      OutlinedButton.icon(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ExpertMessagesScreen(patientName: pName),
                            ),
                          );
                        },
                        icon: const Icon(Icons.chat_bubble_outline, size: 18),
                        label: const Text('Mesaj'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }

  Widget _buildApprovalsTab() {
    if (_pendingApprovals.isEmpty) {
      return const Center(child: Text('Onay bekleyen kayıt bulunmuyor.'));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _pendingApprovals.length,
      itemBuilder: (context, index) {
        final item = _pendingApprovals[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 10),
          child: ListTile(
            leading: const CircleAvatar(child: Icon(Icons.person_add_alt_1)),
            title: Text(item['name']!, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(item['detail']!),
            trailing: FilledButton(
              onPressed: () {
                setState(() {
                  _patients.add({
                    'name': item['name']!,
                    'note': 'Yeni onaylanan hasta',
                    'meds': <MedicationModel>[],
                    'meals': <MealModel>[],
                  });
                  _pendingApprovals.removeAt(index);
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('${item['name']} hasta listenize eklendi.')),
                );
              },
              child: const Text('Onayla'),
            ),
          ),
        );
      },
    );
  }
}