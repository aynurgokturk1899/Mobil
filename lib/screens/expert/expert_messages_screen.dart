import 'package:material_ui/material_ui.dart';

class ExpertMessagesScreen extends StatefulWidget {
  final String patientName;

  const ExpertMessagesScreen({super.key, required this.patientName});

  @override
  State<ExpertMessagesScreen> createState() => _ExpertMessagesScreenState();
}

class _ExpertMessagesScreenState extends State<ExpertMessagesScreen> {
  final _controller = TextEditingController();
  late final List _messages;

  @override
  void initState() {
    super.initState();
    _messages = [
      {
        'text': 'Merhaba hocam, bugünkü programımı tamamladım.',
        'isExpert': false,
        'time': '11:20',
      },
      {
        'text': 'Harika, düzenli takibe devam edelim. Herhangi bir yan etki veya şikayetin var mı?',
        'isExpert': true,
        'time': '11:25',
      },
    ];
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _sendReply() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;

    final now = TimeOfDay.now();
    final timeStr = '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';

    setState(() {
      _messages.add({'text': text, 'isExpert': true, 'time': timeStr});
      _controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: Text('${widget.patientName} ile Mesajlaşma')),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final m = _messages[index];
                final isExpert = m['isExpert'] as bool;
                return Align(
                  alignment: isExpert ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    constraints: const BoxConstraints(maxWidth: 280),
                    decoration: BoxDecoration(
                      color: isExpert ? colors.primary : colors.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          m['text'] as String,
                          style: TextStyle(color: isExpert ? Colors.white : colors.onSurface),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          m['time'] as String,
                          style: TextStyle(
                            fontSize: 10,
                            color: isExpert ? Colors.white70 : colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      onSubmitted: (_) => _sendReply(),
                      decoration: InputDecoration(
                        hintText: 'Hastaya yanıt yaz...',
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(24)),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton.filled(
                    onPressed: _sendReply,
                    icon: const Icon(Icons.send_rounded),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}