import 'package:material_ui/material_ui.dart';

class _StrokePoint {
  final Offset offset;
  final Color color;
  final double strokeWidth;

  _StrokePoint(this.offset, this.color, this.strokeWidth);
}

class GameRoomScreen extends StatefulWidget {
  const GameRoomScreen({super.key});

  @override
  State<GameRoomScreen> createState() => _GameRoomScreenState();
}

class _GameRoomScreenState extends State<GameRoomScreen> {
  final List<_StrokePoint?> _points = [];
  final List<String> _words = ['AVOKADO', 'STETESKOP', 'KOŞU BANDI', 'BROKOLİ', 'SU ŞİŞESİ'];
  final List<String> _guesses = ['Sistem: Oda #104 aktif. Sıra sizde!'];
  final _guessController = TextEditingController();

  int _wordIndex = 0;
  Color _selectedColor = Colors.teal;
  double _strokeWidth = 4.0;

  @override
  void dispose() {
    _guessController.dispose();
    super.dispose();
  }

  void _sendGuess() {
    final text = _guessController.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _guesses.add('Sen: $text');
      if (text.toUpperCase() == _words[_wordIndex]) {
        _guesses.add('🎉 Doğru bildiniz! Kelime: ${_words[_wordIndex]}');
        _wordIndex = (_wordIndex + 1) % _words.length;
        _points.clear();
      }
      _guessController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Çizim Odası'),
        actions: [
          TextButton.icon(
            onPressed: () {
              setState(() {
                _wordIndex = (_wordIndex + 1) % _words.length;
                _points.clear();
              });
            },
            icon: const Icon(Icons.refresh),
            label: const Text('Yeni Kelime'),
          ),
        ],
      ),
      body: Column(
        children: [
          // Üst Bilgi ve Araç Çubuğu
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Chip(
                  avatar: const Icon(Icons.lightbulb_outline, size: 18),
                  label: Text(
                    _words[_wordIndex],
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                Row(
                  children: [
                    _colorOption(Colors.teal),
                    _colorOption(Colors.red),
                    _colorOption(Colors.blue),
                    _colorOption(Colors.orange),
                    _colorOption(Colors.black),
                    IconButton(
                      icon: const Icon(Icons.delete_sweep_outlined),
                      tooltip: 'Temizle',
                      onPressed: () => setState(() => _points.clear()),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Fırça Kalınlığı Kaydırıcısı
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                const Icon(Icons.brush, size: 18),
                Expanded(
                  child: Slider(
                    min: 2.0,
                    max: 12.0,
                    value: _strokeWidth,
                    onChanged: (val) => setState(() => _strokeWidth = val),
                  ),
                ),
                Text('${_strokeWidth.round()} px'),
              ],
            ),
          ),

          // Çizim Tahtası (Canvas)
          Expanded(
            flex: 3,
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey.shade300, width: 1.5),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: GestureDetector(
                  onPanUpdate: (details) {
                    setState(() {
                      _points.add(_StrokePoint(details.localPosition, _selectedColor, _strokeWidth));
                    });
                  },
                  onPanEnd: (_) => setState(() => _points.add(null)),
                  child: CustomPaint(
                    size: Size.infinite,
                    painter: _DrawingBoardPainter(_points),
                  ),
                ),
              ),
            ),
          ),

          // Alt Tahmin ve Oda Akışı
          Expanded(
            flex: 2,
            child: Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    itemCount: _guesses.length,
                    itemBuilder: (context, index) => Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Text(_guesses[index], style: const TextStyle(fontSize: 13)),
                    ),
                  ),
                ),
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(12, 4, 12, 10),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _guessController,
                            onSubmitted: (_) => _sendGuess(),
                            decoration: InputDecoration(
                              hintText: 'Tahmin veya mesaj yaz...',
                              isDense: true,
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        FilledButton(onPressed: _sendGuess, child: const Text('Gönder')),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _colorOption(Color color) {
    final isSelected = _selectedColor == color;
    return GestureDetector(
      onTap: () => setState(() => _selectedColor = color),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 3),
        width: 22,
        height: 22,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(
            color: isSelected ? Colors.amber.shade700 : Colors.grey.shade400,
            width: isSelected ? 2.5 : 1,
          ),
        ),
      ),
    );
  }
}

class _DrawingBoardPainter extends CustomPainter {
  final List<_StrokePoint?> points;
  _DrawingBoardPainter(this.points);

  @override
  void paint(Canvas canvas, Size size) {
    for (int i = 0; i < points.length - 1; i++) {
      final p1 = points[i];
      final p2 = points[i + 1];
      if (p1 != null && p2 != null) {
        final paint = Paint()
          ..color = p1.color
          ..strokeCap = StrokeCap.round
          ..strokeWidth = p1.strokeWidth;
        canvas.drawLine(p1.offset, p2.offset, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DrawingBoardPainter oldDelegate) => true;
}