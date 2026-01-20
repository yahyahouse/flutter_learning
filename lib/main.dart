import 'package:flutter/material.dart';

void main() {
  runApp(const JawirApp());
}

class JawirApp extends StatelessWidget {
  const JawirApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Seberapa Jawir',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        scaffoldBackgroundColor: Colors.grey.shade50,
        useMaterial3: true,
      ),
      home: const JawirQuestionnairePage(),
    );
  }
}

class JawirQuestionnairePage extends StatefulWidget {
  const JawirQuestionnairePage({super.key});

  @override
  State<JawirQuestionnairePage> createState() => _JawirQuestionnairePageState();
}

class _JawirQuestionnairePageState extends State<JawirQuestionnairePage> {
  static const List<QuestionData> _questions = [
    QuestionData(
      prompt: 'Tempat makanan favorit?',
      options: [
        OptionData(text: 'Warteg', points: 10),
        OptionData(text: 'Family Mart', points: 10),
        OptionData(text: 'Mie Ayam', points: 5),
        OptionData(text: 'KFC', points: 0),
      ],
    ),
    QuestionData(
      prompt: 'Artis Jawir Kesukaan?',
      options: [
        OptionData(text: 'Billie Eilish', points: 5),
        OptionData(text: 'Eminem', points: 0),
        OptionData(text: 'Ariana Grande', points: 0),
        OptionData(text: 'Denny Caknan', points: 10),
      ],
    ),
    QuestionData(
      prompt: 'Transport jawir andalan kamu?',
      options: [
        OptionData(text: 'Motor kopling', points: 10),
        OptionData(text: 'Motor matic', points: 7),
        OptionData(text: 'Sepeda', points: 4),
        OptionData(text: 'Jalan kaki', points: 1),
      ],
    ),
    QuestionData(
      prompt: 'Diajak nongkrong dadakan, reaksi pertama?',
      options: [
        OptionData(text: 'Gas langsung tanpa mikir', points: 10),
        OptionData(text: 'Cek jadwal sebentar lalu gas', points: 7),
        OptionData(text: 'Lihat nanti kalau sempat', points: 4),
        OptionData(text: 'Skip, mending rebahan', points: 1),
      ],
    ),
    QuestionData(
      prompt: 'Gaya outfit jawir sehari-hari?',
      options: [
        OptionData(text: 'Hoodie + celana kargo', points: 10),
        OptionData(text: 'Kaos polos + jeans', points: 10),
        OptionData(text: 'Kemeja rapi', points: 4),
        OptionData(text: 'Piyama kemana-mana', points: 1),
      ],
    ),
    QuestionData(
      prompt: 'Deadline mepet, senjata andalan?',
      options: [
        OptionData(text: 'Ngoprek sampai tuntas', points: 1),
        OptionData(text: 'Cari template cepat', points: 3),
        OptionData(text: 'Tunda sambil mikir', points: 9),
        OptionData(text: 'Pasrah dan tidur', points: 10),
      ],
    ),
    QuestionData(
      prompt: 'Meme favorit versi jawir?',
      options: [
        OptionData(text: 'Meme lokal absurd', points: 10),
        OptionData(text: 'Meme import dank', points: 7),
        OptionData(text: 'Template lama 2012', points: 4),
        OptionData(text: 'Tidak mengikuti meme', points: 1),
      ],
    ),
    QuestionData(
      prompt: 'Spot nongkrong pilihan?',
      options: [
        OptionData(text: 'Angkringan / warkop pinggir jalan', points: 10),
        OptionData(text: 'Warkop wifi 24 jam', points: 7),
        OptionData(text: 'Mall / kafe branded', points: 4),
        OptionData(text: 'Di rumah saja', points: 10),
      ],
    ),
    QuestionData(
      prompt: 'Kalau sinyal hilang, apa langkah jawir kamu?',
      options: [
        OptionData(text: 'Reset router', points: 5),
        OptionData(text: 'Pindah provider / tether HP', points: 5),
        OptionData(text: 'Nunggu sambil santai', points: 1),
        OptionData(text: 'Marah-marah ke semesta + post di grup', points: 10),
      ],
    ),
    QuestionData(
      prompt:
          'Siapa yang paling sering kamu tag buat diajak gas project dadakan?',
      options: [
        OptionData(text: 'Circle jawir inti', points: 10),
        OptionData(text: 'Teman kampus/kantor', points: 7),
        OptionData(text: 'Grup random', points: 4),
        OptionData(text: 'Tidak ada, jalan sendiri', points: 1),
      ],
    ),
  ];

  final List<int?> _selectedOptions = List<int?>.filled(
    _questions.length,
    null,
    growable: false,
  );

  int get _maxScore =>
      _questions.fold(0, (sum, question) => sum + question.maxPoints);

  void _onSelect(int questionIndex, int optionIndex) {
    setState(() {
      _selectedOptions[questionIndex] = optionIndex;
    });
  }

  void _calculateScore() {
    if (_selectedOptions.contains(null)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Lengkapi semua jawaban dulu, ya.')),
      );
      return;
    }

    final total = _selectedOptions.asMap().entries.fold<int>(
      0,
      (sum, entry) => sum + _questions[entry.key].options[entry.value!].points,
    );

    final descriptor = _describeScore(total, _maxScore);

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ResultPage(
          score: total,
          maxScore: _maxScore,
          descriptor: descriptor,
        ),
      ),
    );
  }

  ResultDescriptor _describeScore(int score, int maxScore) {
    final ratio = score / maxScore;
    if (ratio >= 0.85) {
      return const ResultDescriptor(
        title: 'Jawir Paripurna',
        subtitle: 'Anda memimpin, gesit, dan jadi inspirasi bagi semua jawir',
        color: Colors.teal,
        accent: Colors.greenAccent,
        emoji: '🚀',
      );
    } else if (ratio >= 0.65) {
      return const ResultDescriptor(
        title: 'Jawir Solid',
        subtitle: 'Inisiatif bagus, teruskan konsistensi kejawiran anda',
        color: Colors.blue,
        accent: Colors.lightBlueAccent,
        emoji: '⚡',
      );
    } else if (ratio >= 0.45) {
      return const ResultDescriptor(
        title: 'Jawir Menengah',
        subtitle:
            'Masih bisa digenjot dengan eksperimen lebih sering dengan kejawiran',
        color: Colors.orange,
        accent: Colors.deepOrangeAccent,
        emoji: '🔥',
      );
    }
    return const ResultDescriptor(
      title: 'Jawir Pemula',
      subtitle: 'anda kurang jawir, silahkan belajar kejawiran terlebih dahulu',
      color: Colors.grey,
      accent: Colors.blueGrey,
      emoji: '🌱',
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Kuisioner: Seberapa Jawir Anda?'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _HeaderCard(colorScheme: colorScheme),
            const SizedBox(height: 16),
            ..._questions
                .asMap()
                .entries
                .map(
                  (entry) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: QuestionCard(
                      index: entry.key + 1,
                      question: entry.value,
                      highlightColor: colorScheme.primary,
                      selectedIndex: _selectedOptions[entry.key],
                      onOptionSelected: (optionIndex) =>
                          _onSelect(entry.key, optionIndex),
                    ),
                  ),
                )
                .toList(),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: _calculateScore,
              icon: const Icon(Icons.check_circle_outline),
              label: const Text('Hitung Nilai Jawir'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
                textStyle: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HeaderCard extends StatelessWidget {
  const _HeaderCard({required this.colorScheme});

  final ColorScheme colorScheme;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            colorScheme.primary.withOpacity(0.12),
            colorScheme.secondary.withOpacity(0.12),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colorScheme.primary.withOpacity(0.2)),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Static Check',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: colorScheme.primary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Pilih salah satu jawaban (multiple choice) untuk setiap pertanyaan. Nilai paling maju berarti semakin jawir.',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: Colors.grey.shade800),
          ),
        ],
      ),
    );
  }
}

class QuestionCard extends StatelessWidget {
  const QuestionCard({
    super.key,
    required this.index,
    required this.question,
    required this.highlightColor,
    required this.selectedIndex,
    required this.onOptionSelected,
  });

  final int index;
  final QuestionData question;
  final Color highlightColor;
  final int? selectedIndex;
  final ValueChanged<int> onOptionSelected;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 16,
                  backgroundColor: highlightColor.withOpacity(0.12),
                  child: Text(
                    '$index',
                    style: TextStyle(
                      color: highlightColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    question.prompt,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Column(
              children: question.options
                  .asMap()
                  .entries
                  .map(
                    (entry) => _OptionRow(
                      label: String.fromCharCode(65 + entry.key),
                      text: entry.value.text,
                      selected: selectedIndex == entry.key,
                      color: highlightColor,
                      onTap: () => onOptionSelected(entry.key),
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class _OptionRow extends StatelessWidget {
  const _OptionRow({
    required this.label,
    required this.text,
    required this.color,
    required this.onTap,
    required this.selected,
  });

  final String label;
  final String text;
  final Color color;
  final VoidCallback onTap;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: selected ? color.withOpacity(0.12) : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: selected ? color.withOpacity(0.4) : Colors.grey.shade200,
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 14,
                backgroundColor: color.withOpacity(0.1),
                child: Text(
                  label,
                  style: TextStyle(color: color, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  text,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: selected ? FontWeight.w600 : null,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class QuestionData {
  const QuestionData({required this.prompt, required this.options});

  final String prompt;
  final List<OptionData> options;

  int get maxPoints => options.fold<int>(
    0,
    (max, option) => option.points > max ? option.points : max,
  );
}

class OptionData {
  const OptionData({required this.text, required this.points});

  final String text;
  final int points;
}

class ResultDescriptor {
  const ResultDescriptor({
    required this.title,
    required this.subtitle,
    required this.color,
    required this.accent,
    required this.emoji,
  });

  final String title;
  final String subtitle;
  final Color color;
  final Color accent;
  final String emoji;
}

class ResultPage extends StatelessWidget {
  const ResultPage({
    super.key,
    required this.score,
    required this.maxScore,
    required this.descriptor,
  });

  final int score;
  final int maxScore;
  final ResultDescriptor descriptor;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              descriptor.color.withOpacity(0.15),
              descriptor.accent.withOpacity(0.15),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 0.8, end: 1),
                duration: const Duration(milliseconds: 600),
                curve: Curves.easeOutBack,
                builder: (context, value, child) {
                  final opacity = value.clamp(0.0, 1.0);
                  return Transform.scale(
                    scale: value,
                    child: AnimatedOpacity(
                      duration: const Duration(milliseconds: 600),
                      opacity: opacity,
                      child: child,
                    ),
                  );
                },
                child: _ResultHero(
                  score: score,
                  maxScore: maxScore,
                  descriptor: descriptor,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ResultHero extends StatelessWidget {
  const _ResultHero({
    required this.score,
    required this.maxScore,
    required this.descriptor,
  });

  final int score;
  final int maxScore;
  final ResultDescriptor descriptor;

  @override
  Widget build(BuildContext context) {
    final ratio = score / maxScore;
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      elevation: 6,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(descriptor.emoji, style: const TextStyle(fontSize: 48)),
            const SizedBox(height: 12),
            Text(
              descriptor.title,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: descriptor.color,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              descriptor.subtitle,
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: ratio),
              duration: const Duration(milliseconds: 800),
              curve: Curves.easeOutCubic,
              builder: (context, value, _) {
                return Column(
                  children: [
                    LinearProgressIndicator(
                      value: value,
                      color: descriptor.color,
                      backgroundColor: descriptor.color.withOpacity(0.15),
                      minHeight: 10,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      '${(value * maxScore).round()} / $maxScore',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () => Navigator.of(context).pop(),
              icon: const Icon(Icons.refresh),
              label: const Text('Kembali'),
              style: ElevatedButton.styleFrom(
                backgroundColor: descriptor.color,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
                textStyle: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
