import '../visible_refresh.dart';

import 'package:material_ui/material_ui.dart';

import '../../repositories/message_repository.dart';

class PatientMessagesScreen extends StatefulWidget {
  final RecordData expert;
  final MessageRepository messages;
  const PatientMessagesScreen({
    super.key,
    required this.expert,
    required this.messages,
  });
  @override
  State<PatientMessagesScreen> createState() => _PatientMessagesScreenState();
}

class _PatientMessagesScreenState extends State<PatientMessagesScreen>
    with VisibleRefresh<PatientMessagesScreen> {
  @override
  void initState() {
    super.initState();
    poll(
      () => !busy,
      () => widget.messages.conversation(peer),
      (value) => history = Future.value(value),
    );
  }

  final input = TextEditingController();
  int get peer => widget.expert['id'];
  late Future<List<RecordData>> history = widget.messages.conversation(peer);
  String? key;
  bool busy = false;
  void refresh() {
    invalidateRefresh();
    setState(() {
      history = widget.messages.conversation(peer);
    });
  }

  Future<void> send() async {
    final message = input.text.trim();
    if (busy || message.isEmpty) return;
    setState(() => busy = true);
    key ??= widget.messages.messageId();
    try {
      await widget.messages.send(peer, message, key!);
      if (!mounted) return;
      key = null;
      input.clear();
      refresh();
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Gönderilemedi. Bağlantınızı kontrol edip tekrar deneyin.',
            ),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  @override
  void dispose() {
    input.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text(widget.expert['username']),
      actions: [
        IconButton(
          tooltip: 'Yenile',
          onPressed: refresh,
          icon: const Icon(Icons.refresh),
        ),
      ],
    ),
    body: SafeArea(
      child: Column(
        children: [
          Expanded(
            child: FutureBuilder<List<RecordData>>(
              future: history,
              builder: (context, s) {
                if (!s.hasData && s.connectionState != ConnectionState.done) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (!s.hasData) {
                  return Center(
                    child: TextButton(
                      onPressed: refresh,
                      child: const Text('Mesajlar yüklenemedi. Tekrar dene'),
                    ),
                  );
                }
                if (s.requireData.isEmpty) {
                  return const Center(child: Text('Henüz mesaj yok.'));
                }
                return ListView.builder(
                  reverse: true,
                  itemCount: s.requireData.length,
                  itemBuilder: (context, i) {
                    final row = s.requireData[i];
                    final mine = row['sender_id'] != peer;
                    final time = DateTime.parse(row['sent_at']).toLocal();
                    return Align(
                      alignment: mine
                          ? Alignment.centerRight
                          : Alignment.centerLeft,
                      child: Container(
                        constraints: BoxConstraints(
                          maxWidth: MediaQuery.sizeOf(context).width * .78,
                        ),
                        padding: const EdgeInsets.all(12),
                        margin: const EdgeInsets.symmetric(
                          vertical: 5,
                          horizontal: 12,
                        ),
                        decoration: BoxDecoration(
                          color: mine ? const Color(0xffc9f5ea) : Colors.white,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(row['content']),
                            Text(
                              '${time.day}.${time.month} · ${TimeOfDay.fromDateTime(time).format(context)}',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: input,
                    enabled: !busy,
                    minLines: 1,
                    maxLines: 3,
                    onChanged: (_) => key = null,
                    decoration: const InputDecoration(
                      hintText: 'Mesaj yazın',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                IconButton(
                  tooltip: 'Gönder',
                  onPressed: busy ? null : send,
                  icon: const Icon(Icons.send),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
