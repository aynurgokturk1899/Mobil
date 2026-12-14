import 'package:material_ui/material_ui.dart';

class PatientMessagesScreen extends StatefulWidget {
  const PatientMessagesScreen({super.key});

  @override
  State<PatientMessagesScreen> createState() => _PatientMessagesScreenState();
}

class _PatientMessagesScreenState extends State<PatientMessagesScreen> {
  String _selectedExpert = 'Dr. Ahmet Yılmaz';
  final _msgController = TextEditingController();

final Map<String, List > _conversations = {    'Dr. Ahmet Yılmaz': [
      {'text': 'Merhaba Aynur, D-Vitamini ve Magnezyum takvimini güncelledim.', 'isMe': false, 'time': '10:15'},
      {'text': 'Teşekkür ederim hocam, sabah dozunu aldım.', 'isMe': true, 'time': '10:22'},
    ],
    'Dyt. Elif Kaya': [
      {'text': 'Ara öğünlerdeki mandalina ve badem porsiyonunu aksatmayalım.', 'isMe': false, 'time': '11:40'},
      {'text': 'Tamamdır hocam, listeye uyuyorum.', 'isMe': true, 'time': '11:45'},
    ],
  };

  @override
  void dispose() {
    _msgController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    final text = _msgController.text.trim();
    if (text.isEmpty) return;

    final now = TimeOfDay.now();
    final timeStr = '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';

    setState(() {
      _conversations[_selectedExpert]!.add({
        'text': text,
        'isMe': true,
        'time': timeStr,
      });
      _msgController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final currentMessages = _conversations[_selectedExpert]!;

    return Scaffold(
      appBar: AppBar(title: const Text('Uzman Danışma')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: SegmentedButton<String>(
              segments: const [
                ButtonSegment(
                  value: 'Dr. Ahmet Yılmaz',
                  label: Text('Doktor'),
                  icon: Icon(Icons.medical_services_outlined),
                ),
                ButtonSegment(
                  value: 'Dyt. Elif Kaya',
                  label: Text('Diyetisyen'),
                  icon: Icon(Icons.restaurant_menu),
                ),
              ],
              selected: {_selectedExpert},
              onSelectionChanged: (sel) => setState(() => _selectedExpert = sel.first),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              itemCount: currentMessages.length,
              itemBuilder: (context, index) {
                final msg = currentMessages[index];
                final isMe = msg['isMe'] as bool;
                return Align(
                  alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    constraints: const BoxConstraints(maxWidth: 280),
                    decoration: BoxDecoration(
                      color: isMe ? colors.primary : colors.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          msg['text'],
                          style: TextStyle(color: isMe ? Colors.white : colors.onSurface),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          msg['time'],
                          style: TextStyle(
                            fontSize: 10,
                            color: isMe ? Colors.white70 : colors.onSurfaceVariant,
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
                      controller: _msgController,
                      onSubmitted: (_) => _sendMessage(),
                      decoration: InputDecoration(
                        hintText: '$_selectedExpert kişisine yaz...',
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(24)),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton.filled(
                    onPressed: _sendMessage,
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