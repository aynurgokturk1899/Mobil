import 'package:material_ui/material_ui.dart';
import '../../models/user_model.dart';
import '../../models/medication_model.dart';
import '../../models/meal_model.dart';
import 'patient_medications_screen.dart';
import 'patient_meals_screen.dart';
import 'patient_messages_screen.dart';
import 'game_room_screen.dart';

class PatientDashboard extends StatefulWidget {
  final UserModel user;
  final VoidCallback onLogout;

  const PatientDashboard({
    super.key,
    required this.user,
    required this.onLogout,
  });

  @override
  State<PatientDashboard> createState() => _PatientDashboardState();
}

class _PatientDashboardState extends State<PatientDashboard> {
  // Örnek hasta ilaç listesi (MedicationSchedule karşılığı)
  final List<MedicationModel> _medications = [
    MedicationModel(
      id: '1',
      name: 'D-Vitamini 1000 IU',
      dosage: '2 Damla',
      time: '09:30',
      instruction: 'Kahvaltıdan sonra',
      isTaken: true,
    ),
    MedicationModel(
      id: '2',
      name: 'B12 Kompleks',
      dosage: '1 Tablet',
      time: '14:00',
      instruction: 'Öğle yemeği ile',
    ),
    MedicationModel(
      id: '3',
      name: 'Magnezyum Sitrat',
      dosage: '1 Kapsül',
      time: '21:30',
      instruction: 'Uyumadan 1 saat önce',
    ),
  ];

  // Örnek hasta diyet listesi (MealSchedule karşılığı)
  final List<MealModel> _meals = [
    MealModel(
      id: '1',
      mealType: 'Kahvaltı',
      description: '2 haşlanmış yumurta, 3 tam ceviz, yeşillik, 1 dilim tam buğday ekmeği',
      calories: 410,
      timeRange: '08:00 - 09:30',
      isCompleted: true,
    ),
    MealModel(
      id: '2',
      mealType: 'Öğle Yemeği',
      description: 'Izgara tavuk göğsü, bol limonlu mevsim salata, 4 kaşık bulgur pilavı',
      calories: 520,
      timeRange: '12:30 - 13:30',
    ),
    MealModel(
      id: '3',
      mealType: 'Ara Öğün',
      description: '2 adet mandalina ve 6 adet çiğ badem',
      calories: 165,
      timeRange: '16:00 - 16:30',
    ),
    MealModel(
      id: '4',
      mealType: 'Akşam Yemeği',
      description: 'Zeytinyağlı kabak yemeği ve 1 kase ev yoğurdu',
      calories: 360,
      timeRange: '19:00 - 20:00',
    ),
  ];

  void _showModuleInfo(String title) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$title ekranı yakında aktif edilecek.'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    final int takenMeds = _medications.where((m) => m.isTaken).length;
    final int doneMeals = _meals.where((m) => m.isCompleted).length;
    final int totalTasks = _medications.length + _meals.length;
    final int completedTasks = takenMeds + doneMeals;
    final double progress = totalTasks == 0 ? 0 : completedTasks / totalTasks;

    final pendingMeds = _medications.where((m) => !m.isTaken).toList();
    final pendingMeals = _meals.where((m) => !m.isCompleted).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Hasta Ana Sayfası'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none_rounded),
            tooltip: 'Bildirimler',
            onPressed: () => _showModuleInfo('Bildirimler'),
          ),
          IconButton(
            icon: const Icon(Icons.logout_rounded),
            tooltip: 'Çıkış Yap',
            onPressed: widget.onLogout,
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          setState(() {});
        },
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // 1. Karşılama ve Günlük İlerleme Kartı
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [colors.primary, colors.tertiary],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 24,
                        backgroundColor: Colors.white.withValues(alpha: 0.2),
                        child: Text(
                          widget.user.fullName.isNotEmpty
                              ? widget.user.fullName[0].toUpperCase()
                              : 'H',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Merhaba, ${widget.user.fullName}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              widget.user.specializationOrNote ?? 'Günlük sağlık takibiniz aktif',
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.9),
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Günlük Hedef Tamamlama',
                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
                      ),
                      Text(
                        '%${(progress * 100).round()}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 8,
                      backgroundColor: Colors.white.withValues(alpha: 0.25),
                      valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // 2. İlaç ve Öğün Durum Özet Kartları
            Row(
              children: [
                Expanded(
                  child: _SummaryStatCard(
                    title: 'İlaçlarım',
                    countText: '$takenMeds / ${_medications.length}',
                    subtitle: 'Alınan doz',
                    icon: Icons.medication_rounded,
                    accentColor: Colors.teal,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _SummaryStatCard(
                    title: 'Öğünlerim',
                    countText: '$doneMeals / ${_meals.length}',
                    subtitle: 'Tamamlanan öğün',
                    icon: Icons.restaurant_menu_rounded,
                    accentColor: Colors.orange,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // 3. Modül Hızlı Erişim Menüsü
            Text(
              'Hızlı İşlemler',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 2.3,
              children: [
                _QuickActionTile(
                  icon: Icons.medication_liquid_outlined,
                  label: 'İlaç Takvimi',
                  color: Colors.teal,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => PatientMedicationsScreen(
                        medications: _medications,
                        onUpdate: () => setState(() {}),
                      ),
                    ),
                  ),
                ),
                _QuickActionTile(
                  icon: Icons.local_dining_outlined,
                  label: 'Diyet Listesi',
                  color: Colors.orange,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => PatientMealsScreen(
                        meals: _meals,
                        onUpdate: () => setState(() {}),
                      ),
                    ),
                  ),
                ),
                _QuickActionTile(
                  icon: Icons.chat_bubble_outline_rounded,
                  label: 'Uzmana Mesaj',
                  color: Colors.indigo,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const PatientMessagesScreen()),
                  ),
                ),
                _QuickActionTile(
                  icon: Icons.brush_outlined,
                  label: 'Çizim Odası',
                  color: Colors.purple,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const GameRoomScreen()),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // 4. Sıradaki İlaçlar
            Text(
              'Sıradaki İlaçlar (${pendingMeds.length})',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            if (pendingMeds.isEmpty)
              const Card(
                child: ListTile(
                  leading: Icon(Icons.check_circle, color: Colors.green),
                  title: Text('Bugünkü tüm ilaçlarınızı aldınız!'),
                ),
              )
            else
              ...pendingMeds.map(
                (med) => Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.teal.withValues(alpha: 0.12),
                      child: const Icon(Icons.alarm, color: Colors.teal),
                    ),
                    title: Text(med.name, style: const TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: Text('${med.dosage} • Saat ${med.time} (${med.instruction})'),
                    trailing: FilledButton.tonal(
                      onPressed: () => setState(() => med.isTaken = true),
                      child: const Text('Aldım'),
                    ),
                  ),
                ),
              ),

            const SizedBox(height: 16),

            // 5. Sıradaki Öğünler
            Text(
              'Sıradaki Öğünler (${pendingMeals.length})',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            if (pendingMeals.isEmpty)
              const Card(
                child: ListTile(
                  leading: Icon(Icons.check_circle, color: Colors.green),
                  title: Text('Bugünkü tüm öğünlerinizi tamamladınız!'),
                ),
              )
            else
              ...pendingMeals.map(
                (meal) => Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.orange.withValues(alpha: 0.12),
                      child: const Icon(Icons.restaurant, color: Colors.deepOrange),
                    ),
                    title: Text(
                      '${meal.mealType} (${meal.calories} kcal)',
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text('${meal.timeRange}\n${meal.description}'),
                    isThreeLine: true,
                    trailing: FilledButton.tonal(
                      onPressed: () => setState(() => meal.isCompleted = true),
                      child: const Text('Yedim'),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _SummaryStatCard extends StatelessWidget {
  final String title;
  final String countText;
  final String subtitle;
  final IconData icon;
  final Color accentColor;

  const _SummaryStatCard({
    required this.title,
    required this.countText,
    required this.subtitle,
    required this.icon,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
                Icon(icon, color: accentColor, size: 22),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              countText,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: accentColor,
                  ),
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              style: TextStyle(
                fontSize: 12,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickActionTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _QuickActionTile({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Ink(
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: color.withValues(alpha: 0.25)),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Row(
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}