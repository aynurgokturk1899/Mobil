import 'package:flutter/services.dart' show Clipboard, ClipboardData;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:material_ui/material_ui.dart';

typedef Ask = Future<String> Function(
  String question,
  List<List<String>> history,
);

Future<String> askLocal(String question, List<List<String>> history) async {
  final client = HttpClient()..findProxy = (_) => 'DIRECT';
  Future<String> request() async {
    final body = utf8.encode(
      jsonEncode({'question': question, 'history': history}),
    );
    final req = await client.postUrl(Uri.parse('http://127.0.0.1:8765/ask'));
    req.followRedirects = false;
    req.headers.contentType = ContentType.json;
    req.headers.set('X-Local-Chat', '1');
    req.contentLength = body.length;
    req.add(body);
    final response = await req.close();
    if (response.statusCode != 200) {
      throw const HttpException('Yanıt alınamadı');
    }
    final text = (await utf8.decoder.bind(response).join()).trim();
    if (text.isEmpty) throw const FormatException();
    return text;
  }

  try {
    return await request().timeout(const Duration(minutes: 2));
  } finally {
    client.close(force: true);
  }
}

class Conversation {
  Conversation();
  bool star = false;
  DateTime date = DateTime.now();
  final turns = <List<String>>[];
  String get title => turns.isEmpty ? 'Yeni sohbet' : turns.first.first;
  Conversation.from(Map<String, dynamic> data) {
    star = data['star'];
    date = DateTime.parse(data['date']);
    for (final pair in data['turns']) {
      turns.add(List<String>.from(pair));
    }
  }
  Map<String, dynamic> toJson() => {
    'date': date.toIso8601String(),
    'star': star,
    'turns': turns,
  };
}

class GokturkChat extends StatefulWidget {
  const GokturkChat({super.key, required this.patientId, this.ask = askLocal});
  final int patientId;
  final Ask ask;
  @override
  State<GokturkChat> createState() => _GokturkChatState();
}

const bg = Color(0xff0e1414),
    panel = Color(0xff1b2626),
    mint = Color(0xff69d7c5),
    muted = Color(0xffacbdbc);

class _GokturkChatState extends State<GokturkChat> {
  static const storage = FlutterSecureStorage();
  String get archiveKey => 'gokturk.v1.${widget.patientId}';
  final input = TextEditingController();
  final scroll = ScrollController();
  final threads = <Conversation>[];
  Conversation current = Conversation();
  String? pending, error;
  bool loading = true, failed = false, saving = false;
  bool get busy => pending != null || saving;
  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    try {
      final raw = await storage.read(key: archiveKey);
      final saved = raw == null
          ? <Conversation>[]
          : [for (final data in jsonDecode(raw)) Conversation.from(data)];
      if (!mounted) return;
      threads.addAll(saved);
      if (threads.isNotEmpty) current = threads.first;
    } catch (_) {
      failed = true;
    }
    if (mounted) setState(() => loading = false);
  }

  Future<bool> save() async {
    setState(() => saving = true);
    try {
      await storage.write(key: archiveKey, value: jsonEncode(threads));
      return true;
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Değişiklik cihaza kaydedilemedi.')),
        );
      }
      return false;
    } finally {
      if (mounted) setState(() => saving = false);
    }
  }

  @override
  void dispose() {
    input.dispose();
    scroll.dispose();
    super.dispose();
  }

  void open(Conversation chat) {
    if (busy) return;
    if (scroll.hasClients) scroll.jumpTo(0);
    setState(() {
      current = chat;
      input.clear();
      error = null;
    });
  }

  Future<void> history() async {
    FocusScope.of(context).unfocus();
    final picked = await Navigator.push<Conversation>(
      context,
      MaterialPageRoute(builder: (_) => _Archive(threads)),
    );
    if (mounted && picked != null) open(picked);
  }

  Future<void> remove() async {
    final yes = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Sohbet silinsin mi?'),
        content: const Text('Bu konuşma cihazdan kalıcı olarak silinecek.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c, false),
            child: const Text('Vazgeç'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(c, true),
            child: const Text('Sil'),
          ),
        ],
      ),
    );
    if (!mounted || yes != true || busy) return;
    final i = threads.indexOf(current);
    threads.removeAt(i);
    if (await save()) {
      if (mounted) open(Conversation());
    } else {
      threads.insert(i, current);
    }
  }

  Future<void> send() async {
    final q = input.text.trim();
    if (busy || q.isEmpty) return;
    if (q.runes.length > 300) {
      setState(() => error = 'Sorunu 300 karaktere kısalt.');
      return;
    }
    setState(() {
      pending = q;
      error = null;
      input.clear();
    });
    if (scroll.hasClients) scroll.jumpTo(0);
    try {
      final contextTurns = current.turns.reversed
          .take(3)
          .map((p) => [p.first, String.fromCharCodes(p.last.runes.take(1000))])
          .toList()
          .reversed
          .toList();
      final answer = await widget.ask(q, contextTurns);
      if (!mounted) return;
      current.turns.add([q, answer]);
      current.date = DateTime.now();
      threads.remove(current);
      threads.insert(0, current);
      pending = null;
      await save();
    } catch (_) {
      if (!mounted) return;
      input.text = q;
      setState(() {
        pending = null;
        error =
            'Yanıt alınamadı. GöktürkAI bağlantısını kontrol edip tekrar dene.';
      });
    }
  }

  Widget question(String q) => Align(
    alignment: Alignment.centerRight,
    child: Container(
      constraints: BoxConstraints(
        maxWidth: MediaQuery.sizeOf(context).width * .78,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xff164e47),
        borderRadius: BorderRadius.circular(18),
      ),
      child: SelectableText(q, style: const TextStyle(height: 1.45)),
    ),
  );
  Widget answer(String a) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          const Icon(Icons.auto_awesome, color: mint, size: 17),
          const SizedBox(width: 8),
          const Text(
            'GöktürkAI',
            style: TextStyle(color: mint, fontWeight: FontWeight.bold),
          ),
          const Spacer(),
          IconButton(
            tooltip: 'Yanıtı kopyala',
            icon: const Icon(Icons.copy_rounded, size: 17, color: muted),
            onPressed: () async {
              await Clipboard.setData(ClipboardData(text: a));
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Yanıt kopyalandı'),
                    duration: Duration(seconds: 1),
                  ),
                );
              }
            },
          ),
        ],
      ),
      SelectableText(a, style: const TextStyle(height: 1.55, fontSize: 16)),
      const SizedBox(height: 26),
    ],
  );
  Widget welcome() => Center(
    child: SingleChildScrollView(
      padding: const EdgeInsets.all(22),
      child: Column(
        children: [
          const Icon(Icons.auto_awesome, size: 38, color: mint),
          const SizedBox(height: 14),
          const Text(
            'Bugün nasıl yardımcı olabilirim?',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 23, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 12),
          const Text(
            'Sohbetlerin bu cihazda saklanır. Sorun ve son üç mesaj çifti bilgisayarındaki GöktürkAI’a iletilir.',
            textAlign: TextAlign.center,
            style: TextStyle(color: muted, height: 1.45),
          ),
          const SizedBox(height: 24),
          for (final item in [
            (Icons.medication_outlined, 'İlaçlarımı nerede görürüm?'),
            (Icons.restaurant_rounded, 'Beslenme programım nerede?'),
            (Icons.forum_outlined, 'Doktoruma nasıl mesaj yazarım?'),
          ])
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                tileColor: panel,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                leading: Icon(item.$1, color: mint, size: 20),
                trailing: const Icon(Icons.north_west, size: 16, color: muted),
                title: Text(item.$2, style: const TextStyle(fontSize: 14)),
                onTap: () {
                  input.text = item.$2;
                  input.selection = TextSelection.collapsed(
                    offset: input.text.length,
                  );
                },
              ),
            ),
        ],
      ),
    ),
  );

  @override
  Widget build(BuildContext context) => Theme(
    data: _theme,
    child: Scaffold(
      appBar: AppBar(
        title: const Text('GöktürkAI'),
        actions: [
          if (current.turns.isNotEmpty) ...[
            IconButton(
              tooltip: 'Favori',
              onPressed: busy
                  ? null
                  : () async {
                      current.star = !current.star;
                      if (!await save() && mounted) {
                        setState(() => current.star = !current.star);
                      }
                    },
              icon: Icon(
                current.star ? Icons.star : Icons.star_border,
                color: mint,
              ),
            ),
            IconButton(
              tooltip: 'Sohbeti sil',
              onPressed: busy ? null : remove,
              icon: const Icon(Icons.delete_outline, size: 21),
            ),
          ],
        ],
      ),
      body: SafeArea(
        child: loading
            ? const Center(child: CircularProgressIndicator())
            : failed
            ? Center(
                child: TextButton.icon(
                  onPressed: () {
                    setState(() {
                      failed = false;
                      loading = true;
                    });
                    load();
                  },
                  icon: const Icon(Icons.refresh),
                  label: const Text('Arşiv açılamadı. Tekrar dene'),
                ),
              )
            : Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(14, 0, 14, 8),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextButton.icon(
                            onPressed: busy ? null : history,
                            icon: const Icon(Icons.history, size: 20),
                            label: const Text('Sohbetler'),
                          ),
                        ),
                        Expanded(
                          child: FilledButton.icon(
                            onPressed: busy ? null : () => open(Conversation()),
                            icon: const Icon(Icons.add, size: 19),
                            label: const Text('Yeni sohbet'),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Divider(height: 1),
                  if (current.turns.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 10, 16, 4),
                      child: Text(
                        current.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(color: muted),
                      ),
                    ),
                  Expanded(
                    child: current.turns.isEmpty && pending == null
                        ? welcome()
                        : ListView.builder(
                            reverse: true,
                            controller: scroll,
                            padding: const EdgeInsets.all(16),
                            itemCount:
                                current.turns.length +
                                (pending == null ? 0 : 1),
                            itemBuilder: (context, i) {
                              if (pending != null && i == 0) {
                                return Column(
                                  children: [
                                    question(pending!),
                                    const SizedBox(height: 16),
                                    const LinearProgressIndicator(),
                                    const Text('Yanıt hazırlanıyor…'),
                                  ],
                                );
                              }
                              final pair =
                                  current.turns[current.turns.length -
                                      1 -
                                      i +
                                      (pending == null ? 0 : 1)];
                              return Column(
                                children: [
                                  question(pair.first),
                                  answer(pair.last),
                                ],
                              );
                            },
                          ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: TextField(
                            controller: input,
                            enabled: !busy,
                            maxLength: 300,
                            maxLines: 3,
                            minLines: 1,
                            decoration: InputDecoration(
                              hintText: 'GöktürkAI’a sor…',
                              counterText: '',
                              filled: true,
                              fillColor: panel,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(22),
                                borderSide: BorderSide.none,
                              ),
                              errorText: error,
                              errorMaxLines: 3,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        IconButton.filled(
                          tooltip: 'Gönder',
                          onPressed: busy ? null : send,
                          icon: const Icon(Icons.arrow_upward),
                        ),
                      ],
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.all(8),
                    child: Text(
                      'Yanıtlar hatalı olabilir. Tanı ve tedavi için uzmanına danış.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: muted, fontSize: 11),
                    ),
                  ),
                ],
              ),
      ),
    ),
  );
}

final _theme = ThemeData.dark().copyWith(
  scaffoldBackgroundColor: bg,
  colorScheme: const ColorScheme.dark(
    primary: mint,
    onPrimary: bg,
    surface: bg,
  ),
  appBarTheme: const AppBarTheme(
    backgroundColor: bg,
    foregroundColor: Colors.white,
  ),
);

class _Archive extends StatefulWidget {
  final List<Conversation> threads;
  const _Archive(this.threads);
  @override
  State<_Archive> createState() => _ArchiveState();
}

class _ArchiveState extends State<_Archive> {
  String query = '';
  String fold(String s) =>
      s.replaceAll('İ', 'i').replaceAll('I', 'ı').toLowerCase();
  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final groups = <String, List<Conversation>>{
      'Favoriler': [],
      'Bugün': [],
      'Dün': [],
      'Daha önce': [],
    };
    for (final t in widget.threads) {
      if (!t.turns.any((pair) => pair.any((s) => fold(s).contains(query)))) {
        continue;
      }
      final group = t.star
          ? 'Favoriler'
          : DateUtils.isSameDay(now, t.date)
          ? 'Bugün'
          : DateUtils.isSameDay(
              DateTime(now.year, now.month, now.day - 1),
              t.date,
            )
          ? 'Dün'
          : 'Daha önce';
      groups[group]!.add(t);
    }
    return Theme(
      data: _theme,
      child: Scaffold(
        appBar: AppBar(title: const Text('Sohbetler')),
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(14),
                child: TextField(
                  onChanged: (s) => setState(() => query = fold(s.trim())),
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.search),
                    hintText: 'Sohbetlerde ara',
                    filled: true,
                    fillColor: panel,
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  children: [
                    if (groups.values.every((g) => g.isEmpty))
                      Center(
                        child: Text(
                          query.isEmpty
                              ? 'Henüz kaydedilmiş sohbet yok.'
                              : 'Eşleşen sohbet yok.',
                        ),
                      ),
                    for (final group in groups.entries)
                      if (group.value.isNotEmpty) ...[
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          child: Text(
                            group.key,
                            style: const TextStyle(
                              color: mint,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        for (final t in group.value)
                          ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: Icon(
                              t.star ? Icons.star : Icons.chat_bubble_outline,
                              color: t.star ? mint : muted,
                              size: 20,
                            ),
                            title: Text(
                              t.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            subtitle: Text(
                              '${t.date.day}.${t.date.month}.${t.date.year}  ·  ${t.turns.length} yanıt',
                            ),
                            trailing: const Icon(Icons.chevron_right),
                            onTap: () => Navigator.pop(context, t),
                          ),
                      ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
