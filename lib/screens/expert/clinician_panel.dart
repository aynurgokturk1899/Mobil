import '../message_inbox.dart';
import '../patient/patient_messages_screen.dart';

import 'package:material_ui/material_ui.dart';

import '../../models/user_model.dart';
import '../../repositories/clinician_repository.dart';
import 'clinician_patient_page.dart';
import 'care_contacts.dart';

const _navy = Color(0xff10192c);
const _cyan = Color(0xff00c6df);
const _amber = Color(0xffeb930a);

class ClinicianPanel extends StatefulWidget {
  const ClinicianPanel({
    super.key,
    required this.user,
    required this.logout,
    required this.repository,
  });
  final UserModel user;
  final VoidCallback logout;
  final ClinicianRepository repository;
  @override
  State<ClinicianPanel> createState() => _ClinicianPanelState();
}

class _ClinicianPanelState extends State<ClinicianPanel> {
  late final inbox = Inbox(widget.repository);
  @override
  void initState() {
    super.initState();
    inbox.addListener(inboxChanged);
    inbox.start(notifications);
  }

  void inboxChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    inbox.dispose();
    super.dispose();
  }

  void notifications() {
    if (mounted) showInbox(context, inbox, (p) => open(p, 4));
  }

  bool get diet => widget.repository.dietitian;
  Color get bar => diet ? const Color(0xff14532d) : _navy;
  int tab = 0;
  int? approving;
  late Future<ClinicianData> data = widget.repository.load();
  List<String> get titles => diet
      ? const [
          'Diyetisyen Paneli',
          'Onay İstekleri',
          'Yemek Çizelgesi',
          'İlaç Planları',
          'Mesajlar',
        ]
      : const [
          'Doktor Paneli',
          'Onay İstekleri',
          'İlaç Yönetimi',
          'Yemek Planları',
          'Mesajlar',
        ];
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

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: diet ? const Color(0xfff4fbf6) : const Color(0xfff4f7fb),
    appBar: AppBar(
      backgroundColor: bar,
      foregroundColor: Colors.white,
      title: Text(
        titles[tab],
        style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
      ),
      actions: [
        IconButton(
          tooltip: 'Bildirimler',
          onPressed: notifications,
          icon: MessageBadge(inbox, Icons.notifications_none_rounded),
        ),
        IconButton(
          onPressed: refresh,
          tooltip: 'Yenile',
          icon: const Icon(Icons.refresh),
        ),
        IconButton(
          onPressed: widget.logout,
          tooltip: 'Çıkış yap',
          icon: const Icon(Icons.logout),
        ),
      ],
    ),
    bottomNavigationBar: NavigationBarTheme(
      data: NavigationBarThemeData(
        backgroundColor: bar,
        indicatorColor: diet
            ? const Color(0xff16834a)
            : const Color(0xff123e53),
        iconTheme: WidgetStateProperty.resolveWith(
          (s) => IconThemeData(
            color: s.contains(WidgetState.selected)
                ? (diet ? Colors.white : _cyan)
                : Colors.white70,
          ),
        ),
        labelTextStyle: WidgetStateProperty.resolveWith(
          (s) => TextStyle(
            fontSize: 11,
            color: s.contains(WidgetState.selected)
                ? (diet ? Colors.white : _cyan)
                : Colors.white70,
          ),
        ),
      ),
      child: NavigationBar(
        height: 70,
        selectedIndex: tab,
        onDestinationSelected: select,
        destinations: [
          NavigationDestination(
            icon: Icon(diet ? Icons.home_outlined : Icons.grid_view_rounded),
            label: diet ? 'Ana Sayfa' : 'Panel',
          ),
          NavigationDestination(
            icon: Icon(Icons.how_to_reg_outlined),
            label: 'Onaylar',
          ),
          NavigationDestination(
            icon: Icon(
              diet ? Icons.restaurant_outlined : Icons.medication_outlined,
            ),
            label: diet ? 'Yemekler' : 'İlaçlar',
          ),
          NavigationDestination(
            icon: Icon(
              diet ? Icons.medication_outlined : Icons.restaurant_outlined,
            ),
            label: diet ? 'İlaçlar' : 'Yemekler',
          ),
          NavigationDestination(
            icon: MessageBadge(inbox, Icons.mail_outline),
            label: 'Mesajlar',
          ),
        ],
      ),
    ),
    body: FutureBuilder<ClinicianData>(
      future: data,
      builder: (context, s) {
        if (s.connectionState != ConnectionState.done) {
          return const Center(child: CircularProgressIndicator());
        }
        if (!s.hasData) {
          return Center(
            child: TextButton.icon(
              onPressed: refresh,
              icon: const Icon(Icons.refresh),
              label: const Text('Panel yüklenemedi. Tekrar dene'),
            ),
          );
        }
        final d = s.requireData;
        final incoming = inbox.loaded ? inbox.threads : d.incoming;
        inbox.names = {
          for (final p in d.patients) p["id"] as int: p["username"] as String,
        };
        final byId = {for (final p in d.patients) p['id']: p};
        final name = widget.user.fullName.replaceFirst(
          RegExp(r'^(?:Dyt|Dr)\.?\s+', caseSensitive: false),
          '',
        );
        return RefreshIndicator(
          onRefresh: refresh,
          child: Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: ListView(
                key: ValueKey(tab),
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(16, 20, 16, 30),
                children: [
                  if (tab == 0) ...[
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: diet
                                ? const Color(0xff14964b)
                                : const Color(0xff087caa),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Icon(
                            diet
                                ? Icons.spa_outlined
                                : Icons.medical_services_outlined,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Hoş geldiniz',
                                style: TextStyle(color: Color(0xff51637c)),
                              ),
                              Text(
                                diet ? 'Dyt. $name' : 'Dr. $name',
                                style: const TextStyle(
                                  fontFamily: 'serif',
                                  fontWeight: FontWeight.bold,
                                  color: _navy,
                                  fontSize: 25,
                                ),
                              ),
                              if (widget.user.specializationOrNote != null)
                                Text(widget.user.specializationOrNote!),
                            ],
                          ),
                        ),
                      ],
                    ),
                    if (diet)
                      const Padding(
                        padding: EdgeInsets.only(top: 14),
                        child: Row(
                          children: [
                            Icon(
                              Icons.check_circle,
                              size: 16,
                              color: Color(0xff13803e),
                            ),
                            SizedBox(width: 7),
                            Expanded(
                              child: Text(
                                'Danışan listesi güncellendi',
                                style: TextStyle(
                                  color: Color(0xff14633c),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    const SizedBox(height: 20),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        metric(
                          1,
                          diet ? Icons.hourglass_top : Icons.task_alt,
                          'Onay Bekleyenler',
                          '${d.requests.length} yeni istek',
                          diet ? const Color(0xffaa5100) : _navy,
                          diet
                              ? const Color(0xffcc7200)
                              : const Color(0xff213755),
                        ),
                        const SizedBox(width: 10),
                        metric(
                          4,
                          Icons.mail_outline,
                          'Hasta Mesajları',
                          '${incoming.length} mesaj',
                          diet
                              ? const Color(0xff13803e)
                              : const Color(0xffa54a05),
                          diet
                              ? const Color(0xff008166)
                              : const Color(0xffc06a04),
                        ),
                      ],
                    ),
                  ],
                  if (tab == 1) ...[
                    heading('Onay Bekleyenler', d.requests.length),
                    if (d.requests.isEmpty)
                      empty('Bekleyen bağlantı isteği yok.'),
                    for (final r in d.requests)
                      tile(
                        ListTile(
                          title: Text(r['username']),
                          subtitle: Text(dateLabel(r['requested_at'])),
                          trailing: FilledButton(
                            onPressed: approving == null
                                ? () => approve(r['id'])
                                : null,
                            child: Text(approving == r['id'] ? '…' : 'Onayla'),
                          ),
                        ),
                      ),
                  ] else ...[
                    if (tab == 4)
                      CareContacts(widget.repository, key: ObjectKey(data)),
                    heading(
                      tab == 4
                          ? 'Mesaj gönder'
                          : diet
                          ? 'Aktif Danışanlarım'
                          : 'Kayıtlı Hastalarım',
                      d.patients.length,
                    ),
                    if (d.patients.isEmpty)
                      empty(
                        diet
                            ? 'Henüz onaylı danışanınız yok.'
                            : 'Henüz onaylı hastanız yok.',
                      ),
                    for (final p in d.patients)
                      if (tab == 0)
                        patientCard(p)
                      else
                        tile(
                          ListTile(
                            leading: avatar(p),
                            title: Text(p['username']),
                            trailing: const Icon(Icons.chevron_right),
                            onTap: () => open(p, tab),
                          ),
                        ),
                  ],
                  if (tab == 0 || tab == 4) ...[
                    heading('Gelen Mesajlar', incoming.length, color: _amber),
                    if (incoming.isEmpty) empty('Henüz mesaj yok.'),
                    for (final m in incoming)
                      if (byId[m['sender_id']] case final RecordData p)
                        tile(
                          ListTile(
                            leading: avatar(p),
                            title: Text(p['username']),
                            subtitle: Text(
                              '${m['content']}\n${dateLabel(m['sent_at'])}',
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                            ),
                            trailing: IconButton(
                              tooltip: 'Yanıtla',
                              icon: MessageBadge(
                                inbox,
                                Icons.reply,
                                peer: p['id'],
                              ),
                              onPressed: () => open(p, 4),
                            ),
                            onTap: () => open(p, 4),
                          ),
                        ),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    ),
  );
  Widget metric(
    int index,
    IconData icon,
    String title,
    String value,
    Color start,
    Color end,
  ) => Expanded(
    child: Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [start, end]),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: () => select(index),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  icon,
                  color: index == 1 ? const Color(0xff69e3a3) : Colors.white,
                ),
                const SizedBox(height: 14),
                Text(
                  title,
                  style: const TextStyle(color: Colors.white, fontSize: 13),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
  Widget heading(String title, int count, {Color color = _cyan}) => Padding(
    padding: const EdgeInsets.only(top: 24, bottom: 12),
    child: Row(
      children: [
        Container(
          height: 20,
          width: 4,
          color: diet && color == _cyan ? const Color(0xff14964b) : color,
        ),
        const SizedBox(width: 9),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: _navy,
            ),
          ),
        ),
        Text('$count', style: const TextStyle(fontWeight: FontWeight.bold)),
      ],
    ),
  );
  Widget tile(Widget child) => Card(
    color: Colors.white,
    elevation: 0,
    margin: const EdgeInsets.only(bottom: 10),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
      side: const BorderSide(color: Color(0xffe0e7ef)),
    ),
    child: child,
  );
  Widget empty(String text) =>
      tile(Padding(padding: const EdgeInsets.all(18), child: Text(text)));
  Widget avatar(RecordData p) => CircleAvatar(
    backgroundColor: diet ? const Color(0xffd6f9e5) : const Color(0xffdceafe),
    foregroundColor: diet ? bar : const Color(0xff2053ad),
    child: Text((p['username'] as String).characters.first.toUpperCase()),
  );
  Widget patientCard(RecordData p) => tile(
    Padding(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              avatar(p),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  p['username'],
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              IconButton(
                tooltip: 'Mesaj gönder',
                onPressed: () => open(p, 4),
                icon: const Icon(Icons.mail_outline, color: Color(0xff2256ac)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            p['health_info'] ?? 'Sağlık notu girilmemiş',
            style: TextStyle(
              color: p['health_info'] == null
                  ? Colors.blueGrey
                  : const Color(0xffa52943),
            ),
          ),
          if (p['email'] != null) Text(p['email']),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: [
              for (final label in [
                if (p['height'] != null) "${p['height']} cm",
                if (p['weight'] != null) "${p['weight']} kg",
                if (p['gender'] != null) p['gender'],
                if (p['birth_date'] != null) dateLabel(p['birth_date']),
              ])
                Chip(
                  label: Text(label),
                  visualDensity: VisualDensity.compact,
                  backgroundColor: const Color(0xffeef7fa),
                  side: BorderSide.none,
                ),
            ],
          ),
          const Divider(),
          Wrap(
            children: [
              TextButton.icon(
                onPressed: () => open(p, 2),
                icon: Icon(diet ? Icons.restaurant : Icons.medication_outlined),
                label: Text(diet ? 'Yemek Çizelgesi' : 'İlaç Yönetimi'),
              ),
              TextButton.icon(
                onPressed: () => open(p, 3),
                icon: Icon(diet ? Icons.medication_outlined : Icons.restaurant),
                label: Text(diet ? 'İlaç Planları' : 'Yemek Planı'),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}
