import '../message_inbox.dart';
import '../visible_refresh.dart';

import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../models/user_model.dart';
import '../auth/contact_fields.dart';
import '../../repositories/clinician_repository.dart';
import '../../repositories/patient_repository.dart';
import '../../repositories/message_repository.dart';
import 'patient_messages_screen.dart';
import 'patient_schedule.dart';

import 'game_room_screen.dart';
import 'gokturk_chat.dart';

part 'patient_profile.dart';

const _teal = Color(0xff10534f);

class PatientDashboard extends StatefulWidget {
  const PatientDashboard({
    super.key,
    required this.user,
    required this.onLogout,
    this.repository,
  });
  final UserModel user;
  final VoidCallback onLogout;
  final PatientRepository? repository;
  @override
  State<PatientDashboard> createState() => _PatientDashboardState();
}

class _PatientDashboardState extends State<PatientDashboard>
    with WidgetsBindingObserver, VisibleRefresh<PatientDashboard> {
  late final repo = widget.repository ?? PatientRepository(widget.user.id);
  DateTime today = DateTime.now();
  late Future<PatientData> data = repo.load(today);
  Timer? midnight;
  int tab = 0;
  bool saving = false;
  @override
  void initState() {
    super.initState();
    inbox.addListener(inboxChanged);
    inbox.start(notifications);
    WidgetsBinding.instance.addObserver(this);
    poll(
      () => !saving && tab != 3 && DateUtils.isSameDay(today, DateTime.now()),
      () => repo.load(today),
      (value) => data = Future.value(value),
    );
    resetTimer();
  }

  void inboxChanged() {
    if (mounted) setState(() {});
  }

  void resetTimer() {
    midnight?.cancel();
    midnight = Timer(
      DateTime(
        today.year,
        today.month,
        today.day + 1,
      ).difference(DateTime.now()),
      refresh,
    );
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed &&
        !DateUtils.isSameDay(today, DateTime.now())) {
      refresh();
    }
  }

  @override
  void dispose() {
    midnight?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    inbox.dispose();
    super.dispose();
  }

  Future<void> refresh() async {
    invalidateRefresh();
    today = DateTime.now();
    resetTimer();
    final next = repo.load(today);
    setState(() {
      data = next;
    });
    try {
      await next;
    } catch (_) {
      /* Render retry in FutureBuilder. */
    }
  }

  void select(int index) {
    if (index == 3) {
      inbox.fetch();
      refresh();
    }
    if (index == 4) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => GameRoomScreen(patientId: widget.user.id)),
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

  late final inbox = Inbox(MessageRepository(widget.user.id));
  void notifications() {
    if (mounted) showInbox(context, inbox, chat);
  }

  void chat(RecordData expert) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PatientMessagesScreen(
          expert: expert,
          messages: inbox.repo,
          inbox: inbox,
        ),
      ),
    );
  }

  Future<void> profile(RecordData p) async {
    final saved = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => _PatientProfile(repo, widget.user, p)),
    );
    if (!mounted || saved != true) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Profil güncellendi.')));
    await refresh();
  }

  Widget specialist(bool doctor, List<RecordData> team) {
    final color = doctor ? const Color(0xff1d55af) : const Color(0xff15703b);
    final experts = team.where(
      (e) => e['role'] == (doctor ? 'DOCTOR' : 'DIETITIAN'),
    );
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: doctor ? const Color(0xffe5efff) : const Color(0xffdff9e9),
        borderRadius: BorderRadius.circular(18),
        border: Border(left: BorderSide(color: color, width: 3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Icon(
            doctor ? Icons.medical_services_outlined : Icons.eco_outlined,
            color: color,
          ),
          const SizedBox(height: 8),
          Text(
            doctor ? 'Sorumlu Doktor' : 'Sorumlu Diyetisyen',
            style: TextStyle(
              fontSize: 13,
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
          if (experts.isEmpty)
            const Padding(
              padding: EdgeInsets.only(top: 8),
              child: Text('Bağlantı yok'),
            ),
          for (final e in experts) ...[
            const SizedBox(height: 6),
            Text(
              '${doctor ? "Dr." : "Dyt."} ${e['username']}',
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.bold,
                fontSize: 17,
              ),
            ),
            if (e['hospital'] != null)
              Text(e['hospital'], style: const TextStyle(fontSize: 13)),
            if (e['approved'] == true)
              Align(
                child: TextButton(
                  onPressed: () => chat(e),
                  child: const Text('Mesaj yaz'),
                ),
              )
            else
              const Text('Onay bekliyor'),
          ],
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xffeffbf8),
    appBar: AppBar(
      backgroundColor: _teal,
      foregroundColor: Colors.white,
      title: const Text('Hasta Portalı'),
      actions: [
        IconButton(
          tooltip: 'Bildirimler',
          onPressed: notifications,
          icon: MessageBadge(inbox, Icons.notifications_none_rounded),
        ),
        IconButton(
          tooltip: 'GöktürkAI',
          icon: const Icon(Icons.auto_awesome),
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => GokturkChat(patientId: widget.user.id),
            ),
          ),
        ),
        IconButton(
          tooltip: 'Çıkış yap',
          onPressed: widget.onLogout,
          icon: const Icon(Icons.logout),
        ),
      ],
    ),
    bottomNavigationBar: NavigationBarTheme(
      data: const NavigationBarThemeData(
        backgroundColor: _teal,
        indicatorColor: Color(0xff327570),
        iconTheme: WidgetStatePropertyAll(IconThemeData(color: Colors.white)),
        labelTextStyle: WidgetStatePropertyAll(
          TextStyle(color: Colors.white, fontSize: 11),
        ),
      ),
      child: NavigationBar(
        height: 70,
        selectedIndex: tab,
        onDestinationSelected: select,
        destinations: [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            label: 'Ana Sayfa',
          ),
          NavigationDestination(
            icon: Icon(Icons.medication_outlined),
            label: 'İlaçlarım',
          ),
          NavigationDestination(
            icon: Icon(Icons.restaurant),
            label: 'Yemekler',
          ),
          NavigationDestination(
            icon: MessageBadge(inbox, Icons.chat_outlined),
            label: 'Mesajlar',
          ),
          NavigationDestination(
            icon: Icon(Icons.sports_esports_outlined),
            label: 'Oyun',
          ),
        ],
      ),
    ),
    body: SafeArea(
      child: FutureBuilder<PatientData>(
        future: data,
        builder: (context, s) {
          if (!s.hasData && s.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!s.hasData) {
            return Center(
              child: TextButton.icon(
                onPressed: refresh,
                icon: const Icon(Icons.refresh),
                label: const Text('Özet yüklenemedi. Tekrar dene'),
              ),
            );
          }
          final d = s.requireData;
          inbox.names = {
            for (final e in d.team)
              if (e["approved"] == true)
                e["id"] as int: e["username"] as String,
          };
          return RefreshIndicator(
            onRefresh: refresh,
            child: Align(
              alignment: Alignment.topCenter,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 780),
                child: ListView(
                  key: ValueKey(tab),
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.all(16),
                  children: [
                    if (tab == 0) ...[
                      Card(
                        color: Colors.white,
                        elevation: 0,
                        margin: EdgeInsets.zero,
                        child: ListTile(
                          contentPadding: const EdgeInsets.all(14),
                          onTap: () => profile(d.profile),
                          title: Text(
                            'Merhaba, ${d.profile["username"] ?? widget.user.fullName}',
                            style: const TextStyle(
                              fontFamily: 'serif',
                              fontWeight: FontWeight.bold,
                              fontSize: 23,
                              color: _teal,
                            ),
                          ),
                          subtitle: Text(
                            '${planDays[today.weekday]} · Bugünkü sağlık özetiniz',
                          ),
                          trailing: IconButton(
                            tooltip: 'Profili aç',
                            onPressed: () => profile(d.profile),
                            icon: const Icon(
                              Icons.account_circle_outlined,
                              color: _teal,
                              size: 32,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      LayoutBuilder(
                        builder: (context, size) {
                          final cards = [
                            specialist(true, d.team),
                            specialist(false, d.team),
                          ];
                          if (size.maxWidth < 310 ||
                              MediaQuery.textScalerOf(context).scale(14) > 18) {
                            return Column(
                              children: [
                                cards.first,
                                const SizedBox(height: 10),
                                cards.last,
                              ],
                            );
                          }
                          return Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(child: cards.first),
                              const SizedBox(width: 10),
                              Expanded(child: cards.last),
                            ],
                          );
                        },
                      ),
                    ],
                    if (tab == 3) ...[
                      Text(
                        'Mesajlarım',
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 12),
                      if (!d.team.any((e) => e['approved'] == true))
                        const Text(
                          'Mesaj göndermek için uzmanınızın bağlantı isteğini onaylaması gerekir.',
                        ),
                      for (final e in d.team)
                        if (e['approved'] == true)
                          ConversationPreview(inbox, e, () => chat(e)),
                    ],
                    for (final index in [1, 2])
                      if (tab == 0 || tab == index)
                        PatientSchedule(
                          medication: index == 1,
                          data: d,
                          today: today,
                          summary: tab == 0,
                          expand: () => select(index),
                          saving: saving,
                          onMark: (med, id, value) => mark(d, med, id, value),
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
