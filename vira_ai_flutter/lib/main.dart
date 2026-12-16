import 'client.dart';
import 'screens/sign_in_screen.dart';
import 'dart:math' as math;
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:flutter_tts/flutter_tts.dart';
import 'package:audioplayers/audioplayers.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const ViraApp());
}

const featureNames = <String>[
  'AI Chat',
  'Voice Input',
  'Text to Speech',
  'Hindi Support',
  'English Support',
  'Hinglish Support',
  'Personal Memory',
  'PDF Upload',
  'Document Search',
  'AI Summaries',
  'OCR',
  'Quiz Generator',
  'Flashcards',
  'Knowledge Graph',
  'Voice Notes',
  'Reminders',
  'User Authentication',
  'Cloud Sync',
  'Smart Provider Manager',
  'Zero-Paid Mode',
  'Offline Mode',
  'Chat History',
  'Conversation Search',
  'Bookmarks',
  'Notes',
  'Task Manager',
  'Daily Planner',
  'Study Assistant',
  'Code Assistant',
  'Translation',
  'Writing Assistant',
  'Web Search',
  'File Organizer',
  'Privacy Controls',
  'VIRA Dashboard',
  'Voice Authentication',
];
const localTools = <String>{
  'Personal Memory',
  'Notes',
  'Task Manager',
  'Daily Planner',
  'Bookmarks',
  'Chat History',
};
const aiModes = <String>{
  'AI Chat',
  'AI Summaries',
  'Quiz Generator',
  'Flashcards',
  'Study Assistant',
  'Code Assistant',
  'Translation',
  'Writing Assistant',
};

class ViraApp extends StatelessWidget {
  const ViraApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'VIRA AI',
    debugShowCheckedModeBanner: false,
    theme: ThemeData.dark(useMaterial3: true).copyWith(
      scaffoldBackgroundColor: const Color(0xFF080B13),
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF31DBFF),
        brightness: Brightness.dark,
      ),
    ),
    home: const Scaffold(body: SignInScreen(child: HomeScreen())),
  );
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

const viraCyan = Color(0xFF35E4FF);
const viraPanel = Color(0xFF07192C);
const viraBorder = Color(0xFF175073);
const viraMuted = Color(0xFF88A9BE);

class _HomeScreenState extends State<HomeScreen> {
  final search = TextEditingController();
  String filter = '';
  bool showModules = false;

  @override
  void dispose() {
    search.dispose();
    super.dispose();
  }

  void openModule(String name) {
    if (name == 'VIRA Dashboard') {
      setState(() => showModules = false);
      return;
    }
    if (name == 'Voice Input' || name == 'Text to Speech') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const ViraVoiceScreen()),
      );
      return;
    }
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ModuleScreen(name: name)),
    );
  }

  Widget panel(String title, Widget child, {String? tag, double? height}) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: viraPanel,
        border: Border.all(color: viraBorder),
        borderRadius: BorderRadius.circular(13),
        boxShadow: const [BoxShadow(color: Color(0x1700DFFF), blurRadius: 22)],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      title.toUpperCase(),
                      style: const TextStyle(
                        color: viraCyan,
                        letterSpacing: 1.8,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  if (tag != null)
                    Text(
                      tag.toUpperCase(),
                      style: const TextStyle(
                        color: viraMuted,
                        fontSize: 9,
                        letterSpacing: 1,
                      ),
                    ),
                ],
              ),
            ),
            const Divider(color: Color(0xFF123550), height: 1),
            Expanded(child: child),
          ],
        ),
      ),
    );
  }

  Widget moduleButton(String name, {bool compact = false}) {
    final usable = localTools.contains(name) || aiModes.contains(name);
    return Material(
      color: const Color(0xFF0C243B),
      borderRadius: BorderRadius.circular(9),
      child: InkWell(
        borderRadius: BorderRadius.circular(9),
        onTap: () => openModule(name),
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: 12,
            vertical: compact ? 10 : 13,
          ),
          decoration: BoxDecoration(
            border: Border.all(color: const Color(0xFF1A4562)),
            borderRadius: BorderRadius.circular(9),
          ),
          child: Row(
            children: [
              Icon(
                usable ? Icons.bolt_rounded : Icons.hexagon_outlined,
                color: usable ? viraCyan : viraMuted,
                size: 17,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFFE5F7FF),
                  ),
                ),
              ),
              if (!compact)
                Text(
                  usable ? 'BETA' : 'PLANNED',
                  style: TextStyle(
                    fontSize: 9,
                    color: usable ? const Color(0xFF4EE4C2) : viraMuted,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget sidebar() {
    final names = featureNames
        .where((e) => e.toLowerCase().contains(filter.toLowerCase()))
        .toList();
    return Container(
      width: 246,
      decoration: const BoxDecoration(
        color: Color(0xFF051323),
        border: Border(right: BorderSide(color: viraBorder)),
      ),
      child: Column(
        children: [
          const SizedBox(height: 23),
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.blur_on, size: 35, color: viraCyan),
              SizedBox(width: 11),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'V I R A',
                    style: TextStyle(
                      color: viraCyan,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 3,
                    ),
                  ),
                  Text(
                    'COMMAND CENTRE',
                    style: TextStyle(
                      color: viraMuted,
                      letterSpacing: 2,
                      fontSize: 9,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 22),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 13),
            child: TextField(
              controller: search,
              onChanged: (v) => setState(() => filter = v),
              style: const TextStyle(fontSize: 12),
              decoration: InputDecoration(
                hintText: 'Search 36 modules',
                prefixIcon: const Icon(Icons.search, color: viraCyan, size: 19),
                isDense: true,
                filled: true,
                fillColor: const Color(0xFF10243B),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(9),
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Material(
            color: Colors.transparent,
            child: ListTile(
              dense: true,
              selected: !showModules,
              selectedTileColor: const Color(0xFF0D304C),
              leading: const Icon(
                Icons.space_dashboard_outlined,
                color: viraCyan,
              ),
              title: const Text(
                'Command Centre',
                style: TextStyle(fontSize: 12),
              ),
              onTap: () => setState(() => showModules = false),
            ),
          ),
          Material(
            color: Colors.transparent,
            child: ListTile(
              dense: true,
              selected: showModules,
              selectedTileColor: const Color(0xFF0D304C),
              leading: const Icon(Icons.grid_view_rounded, color: viraCyan),
              title: const Text('All Modules', style: TextStyle(fontSize: 12)),
              onTap: () => setState(() => showModules = true),
            ),
          ),
          const Divider(color: viraBorder),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.all(10),
              itemCount: names.length,
              separatorBuilder: (_, i) => const SizedBox(height: 6),
              itemBuilder: (_, i) => moduleButton(names[i], compact: true),
            ),
          ),
          const Padding(
            padding: EdgeInsets.all(15),
            child: Row(
              children: [
                Icon(Icons.circle, color: Color(0xFF4EE4C2), size: 9),
                SizedBox(width: 9),
                Text(
                  'LOCAL-FIRST / PROTOTYPE',
                  style: TextStyle(
                    color: viraMuted,
                    letterSpacing: 1,
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget core() => panel(
    'VIRA / Neural Interface',
    Stack(
      children: [
        Positioned.fill(child: CustomPaint(painter: _HudGridPainter())),
        Center(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: AspectRatio(aspectRatio: 1, child: const ViraCore()),
          ),
        ),
        const Positioned(
          left: 14,
          top: 12,
          child: Text(
            'HOLOGRAPHIC CORE // V1',
            style: TextStyle(color: viraMuted, fontSize: 9, letterSpacing: 1),
          ),
        ),
        const Positioned(
          right: 14,
          top: 12,
          child: Text(
            'LOCAL MODEL',
            style: TextStyle(
              color: Color(0xFF4EE4C2),
              fontSize: 9,
              letterSpacing: 1,
            ),
          ),
        ),
        const Positioned(
          bottom: 12,
          left: 0,
          right: 0,
          child: Center(
            child: Text(
              'VIRA  //  INTELLIGENCE INTERFACE',
              style: TextStyle(
                color: viraMuted,
                fontSize: 10,
                letterSpacing: 2,
              ),
            ),
          ),
        ),
      ],
    ),
    tag: 'ACTIVE UI',
  );

  Widget status() => panel(
    'Core Systems',
    ListView(
      padding: const EdgeInsets.all(14),
      children: const [
        _StatusRow(
          icon: Icons.memory,
          label: 'AI ENGINE',
          value: 'Ollama / local API configured',
        ),
        _StatusRow(
          icon: Icons.storage_rounded,
          label: 'LOCAL STORAGE',
          value: 'Shared preferences',
        ),
        _StatusRow(
          icon: Icons.record_voice_over_outlined,
          label: 'VOICE ENGINE',
          value: 'Voice mode / browser permission required',
        ),
        _StatusRow(
          icon: Icons.fingerprint,
          label: 'VOICE AUTH',
          value: 'Planned / not secure',
        ),
        _StatusRow(
          icon: Icons.cloud_off_outlined,
          label: 'CLOUD SYNC',
          value: 'Not connected',
        ),
        _StatusRow(
          icon: Icons.dns_outlined,
          label: 'SERVERPOD',
          value: 'Not integrated',
        ),
      ],
    ),
  );

  Widget quick() => panel(
    'Mission Controls',
    ListView(
      padding: const EdgeInsets.all(12),
      children: [
        for (final n in const [
          'AI Chat',
          'Code Assistant',
          'Study Assistant',
          'Task Manager',
          'Notes',
          'Personal Memory',
        ])
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: moduleButton(n, compact: true),
          ),
      ],
    ),
    tag: 'QUICK ACCESS',
  );

  Widget agents() => panel(
    'AI Capabilities',
    GridView.count(
      padding: const EdgeInsets.all(12),
      crossAxisCount: 2,
      mainAxisSpacing: 8,
      crossAxisSpacing: 8,
      childAspectRatio: 3.0,
      children: [
        for (final n in const [
          'AI Chat',
          'Code Assistant',
          'Study Assistant',
          'AI Summaries',
          'Translation',
          'Writing Assistant',
        ])
          moduleButton(n, compact: true),
      ],
    ),
    tag: 'OLLAMA MODES',
  );

  Widget activity() => panel(
    'Mission Timeline',
    ListView(
      padding: const EdgeInsets.all(13),
      children: const [
        _StatusRow(
          icon: Icons.check_circle_outline,
          label: 'INTERFACE ONLINE',
          value: 'Flutter web / local session',
        ),
        _StatusRow(
          icon: Icons.smart_toy_outlined,
          label: 'AI CHAT',
          value: 'Ready for manual connection test',
        ),
        _StatusRow(
          icon: Icons.tune,
          label: 'MODEL CONFIG',
          value: 'Manage in Settings',
        ),
      ],
    ),
    tag: 'CURRENT SESSION',
  );

  Widget modules() => panel(
    'Module Registry',
    GridView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: featureNames.length,
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 230,
        mainAxisExtent: 55,
        mainAxisSpacing: 9,
        crossAxisSpacing: 9,
      ),
      itemBuilder: (_, i) => moduleButton(featureNames[i]),
    ),
    tag: '36 REGISTERED',
  );

  Widget dashboard(double width) {
    if (showModules)
      return Padding(
        padding: const EdgeInsets.all(12),
        child: modules(),
      );
    if (width < 900) {
      return ListView(
        padding: const EdgeInsets.all(12),
        children: [
          SizedBox(height: 350, child: core()),
          const SizedBox(height: 12),
          SizedBox(height: 275, child: status()),
          const SizedBox(height: 12),
          SizedBox(height: 260, child: quick()),
          SizedBox(height: 280, child: activity()),
          SizedBox(height: 390, child: modules()),
        ],
      );
    }
    return LayoutBuilder(
      builder: (_, c) {
        final topH = math.max(370.0, math.min(460.0, c.maxHeight * .55));
        return ListView(
          padding: const EdgeInsets.all(12),
          children: [
            SizedBox(
              height: topH,
              child: Row(
                children: [
                  Expanded(flex: 3, child: status()),
                  const SizedBox(width: 12),
                  Expanded(flex: 6, child: core()),
                  const SizedBox(width: 12),
                  Expanded(flex: 3, child: quick()),
                ],
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 260,
              child: Row(
                children: [
                  Expanded(flex: 6, child: agents()),
                  const SizedBox(width: 12),
                  Expanded(flex: 4, child: activity()),
                ],
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(height: 340, child: modules()),
            const SizedBox(height: 12),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xFF030C18),
    appBar: AppBar(
      backgroundColor: const Color(0xFF06182A),
      title: const Text(
        'VIRA  /  COMMAND CENTRE',
        style: TextStyle(color: viraCyan, fontSize: 14, letterSpacing: 2),
      ),
      actions: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: Center(
            child: Text(
              'ÃƒÆ’Ã†â€™Ãƒâ€ Ã¢â‚¬â„¢ÃƒÆ’Ã¢â‚¬Å¡Ãƒâ€šÃ‚Â¢ÃƒÆ’Ã†â€™Ãƒâ€šÃ‚Â¢ÃƒÆ’Ã‚Â¢ÃƒÂ¢Ã¢â€šÂ¬Ã…Â¡Ãƒâ€šÃ‚Â¬ÃƒÆ’Ã‚Â¢ÃƒÂ¢Ã¢â‚¬Å¡Ã‚Â¬Ãƒâ€šÃ‚ÂÃƒÆ’Ã†â€™ÃƒÂ¢Ã¢â€šÂ¬Ã…Â¡ÃƒÆ’Ã¢â‚¬Å¡Ãƒâ€šÃ‚Â  LOCAL INTERFACE',
              style: TextStyle(color: Color(0xFF4EE4C2), fontSize: 10),
            ),
          ),
        ),
        IconButton(
          tooltip: 'Provider settings',
          icon: const Icon(Icons.settings_outlined, color: viraCyan),
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const SettingsScreen()),
          ),
        ),
      ],
    ),
    drawer: MediaQuery.sizeOf(context).width < 1050
        ? Drawer(child: sidebar())
        : null,
    body: LayoutBuilder(
      builder: (_, c) {
        final wide = c.maxWidth >= 1050;
        return Column(
          children: [
            Expanded(
              child: Row(
                children: [
                  if (wide) sidebar(),
                  Expanded(
                    child: dashboard(wide ? c.maxWidth - 246 : c.maxWidth),
                  ),
                ],
              ),
            ),
            Container(
              height: 58,
              padding: const EdgeInsets.symmetric(horizontal: 18),
              decoration: const BoxDecoration(
                color: Color(0xFF06182A),
                border: Border(top: BorderSide(color: viraBorder)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.graphic_eq, color: viraCyan),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      'VIRA  /  TEXT COMMANDS READY',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: viraCyan,
                        fontSize: 11,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const ViraVoiceScreen(),
                      ),
                    ),
                    icon: const Icon(Icons.chat_bubble_outline, size: 17),
                    label: const Text('VOICE MODE'),
                  ),
                  IconButton(
                    tooltip: 'Open VIRA Voice Mode',
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const ViraVoiceScreen(),
                      ),
                    ),
                    icon: const Icon(Icons.mic, color: viraCyan),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    ),
  );
}

class _StatusRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _StatusRow({
    required this.icon,
    required this.label,
    required this.value,
  });
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 16),
    child: Row(
      children: [
        Icon(icon, color: viraCyan, size: 19),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                value,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(color: viraMuted, fontSize: 10),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

class _HudGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = const Color(0x1420B9ED)
      ..strokeWidth = .65;
    for (double x = 0; x < size.width; x += 30) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), p);
    }
    for (double y = 0; y < size.height; y += 30) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), p);
    }
    final glow = Paint()
      ..shader =
          RadialGradient(
            colors: [viraCyan.withValues(alpha: .10), Colors.transparent],
          ).createShader(
            Rect.fromCircle(
              center: Offset(size.width / 2, size.height / 2),
              radius: size.shortestSide * .6,
            ),
          );
    canvas.drawRect(Offset.zero & size, glow);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class ViraCore extends StatefulWidget {
  const ViraCore({super.key});
  @override
  State<ViraCore> createState() => _ViraCoreState();
}

class _ViraCoreState extends State<ViraCore>
    with SingleTickerProviderStateMixin {
  late final AnimationController controller;
  @override
  void initState() {
    super.initState();
    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 16),
    )..repeat();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: controller,
    builder: (_, child) => Stack(
      fit: StackFit.expand,
      children: [
        CustomPaint(painter: _CorePainter(controller.value)),
        Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Text(
                'V I R A',
                style: TextStyle(
                  color: viraCyan,
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 5,
                ),
              ),
              SizedBox(height: 5),
              Text(
                'A I   C O R E',
                style: TextStyle(
                  color: Color(0xFF8ACEE4),
                  fontSize: 11,
                  letterSpacing: 3,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

class _CorePainter extends CustomPainter {
  final double t;
  _CorePainter(this.t);
  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width / 2, size.height / 2);
    final radius = size.shortestSide * .31;
    final faint = Paint()
      ..color = viraCyan.withValues(alpha: .13)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    for (var i = 0; i < 9; i++) {
      canvas.drawCircle(c, radius * (.45 + i * .095), faint);
    }
    final ring = Paint()
      ..color = viraCyan.withValues(alpha: .85)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round;
    for (var i = 0; i < 8; i++) {
      final r = radius * (.76 + i * .085);
      canvas.drawArc(
        Rect.fromCircle(center: c, radius: r),
        t * math.pi * 2 * (i.isEven ? 1 : -1) + i,
        .55 + i * .12,
        false,
        ring,
      );
    }
    final dot = Paint()..color = viraCyan;
    for (var i = 0; i < 24; i++) {
      final a = i * math.pi / 12 + t * math.pi * 2;
      final r = radius * (1.05 + (i % 4) * .075);
      canvas.drawCircle(
        Offset(c.dx + math.cos(a) * r, c.dy + math.sin(a) * r),
        i % 4 == 0 ? 2.5 : 1.0,
        dot,
      );
    }
    final cross = Paint()
      ..color = viraCyan.withValues(alpha: .14)
      ..strokeWidth = .8;
    canvas.drawLine(
      Offset(c.dx - radius * 1.4, c.dy),
      Offset(c.dx + radius * 1.4, c.dy),
      cross,
    );
    canvas.drawLine(
      Offset(c.dx, c.dy - radius * 1.4),
      Offset(c.dx, c.dy + radius * 1.4),
      cross,
    );
  }

  @override
  bool shouldRepaint(covariant _CorePainter oldDelegate) => oldDelegate.t != t;
}

// Voice mode: speech-to-text -> local Ollama -> text-to-speech.
// Microphone starts only after a user action. Wake-word and biometric
// voice authentication are not implemented.
class ViraVoiceScreen extends StatefulWidget {
  const ViraVoiceScreen({super.key});
  @override
  State<ViraVoiceScreen> createState() => _ViraVoiceScreenState();
}

class _ViraVoiceScreenState extends State<ViraVoiceScreen>
    with SingleTickerProviderStateMixin {
  final stt.SpeechToText speech = stt.SpeechToText();
  final FlutterTts tts = FlutterTts();
  final AudioPlayer neuralPlayer = AudioPlayer();
  static const cloudNeuralUrl = String.fromEnvironment('NEURAL_TTS_URL');
  static bool get localVoiceHost => !kIsWeb ||
      const ['localhost', '127.0.0.1', '::1'].contains(Uri.base.host);
  bool neuralVoice = localVoiceHost || cloudNeuralUrl.isNotEmpty;
  String neuralUrl = cloudNeuralUrl.isNotEmpty
      ? cloudNeuralUrl
      : (localVoiceHost ? 'http://localhost:8765' : '');
  final TextEditingController typed = TextEditingController();
  late final AnimationController pulse;
  final List<Map<String, String>> history = [];
  String state = 'READY';
  String transcript = '';
  String answer = '';
  String error = '';
  bool initialized = false;
  bool busy = false;
  bool muted = false;
  bool autoContinue = false;
  bool disposed = false;
  int requestId = 0;

  @override
  void initState() {
    super.initState();
    pulse = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 9),
    )..repeat();
    neuralPlayer.onPlayerComplete.listen((_) {
      if (!mounted || disposed) return;
      setState(() => state = 'READY');
      if (autoContinue && !muted) _startListening();
    });
    tts.setCompletionHandler(() {
      if (!mounted || disposed) return;
      setState(() => state = 'READY');
      if (autoContinue && !muted) {
        // Some browsers require another click to reactivate the microphone.
        _startListening();
      }
    });
    tts.setErrorHandler((message) {
      if (mounted)
        setState(() {
          state = 'READY';
          error = 'Speech playback: $message';
        });
    });
  }

  Future<void> _startListening() async {
    if (busy || disposed) return;
    error = '';
    try {
      if (!initialized) {
        initialized = await speech.initialize(
          onError: (e) {
            if (mounted)
              setState(() {
                state = 'READY';
                error = e.errorMsg;
              });
          },
          onStatus: (s) {
            if (!mounted || disposed) return;
            if (s == 'notListening' && state == 'LISTENING') {
              setState(() => state = 'READY');
            }
          },
        );
      }
      if (!initialized) {
        if (mounted)
          setState(
            () => error =
                'Microphone unavailable. Allow microphone access in Edge settings.',
          );
        return;
      }
      await tts.stop();
      await neuralPlayer.stop();
      if (!mounted) return;
      setState(() {
        transcript = '';
        state = 'LISTENING';
      });
      await speech.listen(
        onResult: (result) {
          if (!mounted || disposed) return;
          setState(() => transcript = result.recognizedWords);
          if (result.finalResult && result.recognizedWords.trim().isNotEmpty) {
            _send(result.recognizedWords.trim());
          }
        },
        listenOptions: stt.SpeechListenOptions(
          partialResults: true,
          listenMode: stt.ListenMode.dictation,
          cancelOnError: true,
        ),
      );
    } catch (e) {
      if (mounted)
        setState(() {
          state = 'READY';
          error = 'Microphone: $e';
        });
    }
  }

  Future<void> _send(String text) async {
    if (busy || text.trim().isEmpty || disposed) return;
    final id = ++requestId;
    if (!mounted) return;
    setState(() {
      busy = true;
      state = 'THINKING';
      transcript = text;
      error = '';
      history.add({'role': 'user', 'content': text});
    });
    try {
      if (speech.isListening) {
        try { await speech.stop(); } catch (_) { /* Keep text submission usable. */ }
      }
      if (!mounted || id != requestId) return;
      final reply = await client.ai.chat(
        '[Mode: Voice Chat] $text',
      );

      if (!mounted || id != requestId) return;
      setState(() {
        answer = reply;
        history.add({'role': 'assistant', 'content': reply});
        state = 'SPEAKING';
      });
      if (!muted && reply.isNotEmpty) {
        if (neuralVoice) {
          // Use a configured neural service, falling back to browser speech.
          try {
          if (neuralUrl.isEmpty) throw StateError('Neural voice not configured');
          final audioResponse = await http
              .post(
                Uri.parse('$neuralUrl/tts'),
                headers: {'Content-Type': 'application/json'},
                body: jsonEncode({
                  'text': reply,
                  'voice': 'bm_george',
                  'speed': 0.92,
                }),
              )
              .timeout(const Duration(seconds: 120));
          if (audioResponse.statusCode != 200) {
            throw Exception(
              'Neural voice HTTP ${audioResponse.statusCode}: '
              '${audioResponse.body}',
            );
          }
          if (!mounted || id != requestId) return;
          await neuralPlayer.play(BytesSource(audioResponse.bodyBytes));
          } catch (_) {
            if (!mounted || id != requestId) return;
            await tts.setSpeechRate(0.48);
            await tts.setVolume(1.0);
            await tts.speak(reply);
          }
        } else {
          await tts.setSpeechRate(0.48);
          await tts.setVolume(1.0);
          await tts.speak(reply);
        }
      } else if (mounted) {
        setState(() => state = 'READY');
      }
    } catch (e) {
      if (mounted && id == requestId) {
        setState(() {
          state = 'READY';
          error = 'AI or speech request failed. Please retry. If the reply is visible, tap PLAY RESPONSE.';
        });
      }
    } finally {
      if (mounted && id == requestId) setState(() => busy = false);
    }
  }

  Future<void> _replayResponse() async {
    if (busy || disposed || !mounted || answer.trim().isEmpty) return;
    setState(() {
      muted = false;
      error = '';
      state = 'SPEAKING';
    });
    try {
      // This call originates directly from a button tap, which is important
      // for browser audio activation policies.
      await tts.speak(answer);
    } catch (_) {
      if (mounted) {
        setState(() {
          state = 'READY';
          error = 'Speech playback failed. Check browser sound permissions and voices.';
        });
      }
    }
  }

  Future<void> _stop() async {
    autoContinue = false;
    ++requestId;
    await speech.stop();
    await tts.stop();
    await neuralPlayer.stop();
    if (mounted)
      setState(() {
        busy = false;
        state = 'READY';
      });
  }

  @override
  void dispose() {
    disposed = true;
    ++requestId;
    speech.cancel();
    tts.stop();
    neuralPlayer.dispose();
    typed.dispose();
    pulse.dispose();
    super.dispose();
  }

  Color get accent {
    switch (state) {
      case 'LISTENING':
        return const Color(0xFF43F1C6);
      case 'THINKING':
        return const Color(0xFFFFCB6B);
      case 'SPEAKING':
        return const Color(0xFF6AB8FF);
      default:
        return viraCyan;
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xFF020B17),
    appBar: AppBar(
      backgroundColor: const Color(0xFF071A2B),
      title: const Text(
        'VIRA  /  VOICE COMMAND',
        style: TextStyle(color: viraCyan, letterSpacing: 2, fontSize: 14),
      ),
      actions: [
        IconButton(
          tooltip: 'Stop conversation',
          onPressed: _stop,
          icon: const Icon(Icons.stop_circle_outlined, color: viraCyan),
        ),
      ],
    ),
    body: LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < 680;
        return SingleChildScrollView(
          padding: const EdgeInsets.all(18),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 940),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'NEURAL VOICE INTERFACE',
                        style: TextStyle(
                          color: viraMuted,
                          fontSize: 10,
                          letterSpacing: 2,
                        ),
                      ),
                      Text(
                        state,
                        style: TextStyle(
                          color: accent,
                          fontSize: 11,
                          letterSpacing: 2,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    height: compact ? 310 : 420,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: viraPanel,
                      border: Border.all(color: accent.withValues(alpha: .5)),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Stack(
                      children: [
                        Positioned.fill(
                          child: CustomPaint(painter: _HudGridPainter()),
                        ),
                        Center(
                          child: AnimatedBuilder(
                            animation: pulse,
                            builder: (_, __) => SizedBox.square(
                              dimension: compact ? 265 : 375,
                              child: CustomPaint(
                                painter: _VoiceOrbPainter(
                                  pulse.value,
                                  accent,
                                  state,
                                ),
                              ),
                            ),
                          ),
                        ),
                        Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'V I R A',
                                style: TextStyle(
                                  color: accent,
                                  fontSize: compact ? 29 : 39,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 7,
                                ),
                              ),
                              const SizedBox(height: 7),
                              Text(
                                state == 'LISTENING'
                                    ? 'I AM LISTENING'
                                    : state == 'THINKING'
                                    ? 'PROCESSING REQUEST'
                                    : state == 'SPEAKING'
                                    ? 'RESPONDING'
                                    : 'VOICE SYSTEM STANDBY',
                                style: const TextStyle(
                                  color: viraMuted,
                                  fontSize: 10,
                                  letterSpacing: 2,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Positioned(
                          bottom: 12,
                          left: 12,
                          right: 12,
                          child: Text(
                            'VIRA AI  /  SPEECH INTERFACE',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: viraMuted,
                              fontSize: 9,
                              letterSpacing: 2,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: viraPanel,
                      border: Border.all(color: viraBorder),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'YOU SAID',
                          style: TextStyle(
                            color: viraMuted,
                            fontSize: 10,
                            letterSpacing: 1.5,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          transcript.isEmpty
                              ? 'Tap the microphone and speak...'
                              : transcript,
                          style: const TextStyle(fontSize: 15),
                        ),
                        const Divider(color: viraBorder, height: 24),
                        const Text(
                          'VIRA RESPONSE',
                          style: TextStyle(
                            color: viraMuted,
                            fontSize: 10,
                            letterSpacing: 1.5,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          answer.isEmpty ? 'Waiting for your command.' : answer,
                          style: const TextStyle(fontSize: 15),
                        ),
                        if (error.isNotEmpty) ...[
                          const SizedBox(height: 10),
                          Text(
                            error,
                            style: const TextStyle(color: Colors.orangeAccent),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 10,
                    runSpacing: 10,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      FilledButton.icon(
                        onPressed: busy
                            ? null
                            : () async {
                                if (speech.isListening) {
                                  final spoken = transcript.trim();
                                  if (spoken.isNotEmpty) {
                                    await _send(spoken);
                                  } else {
                                    await speech.stop();
                                    if (mounted) setState(() => state = 'READY');
                                  }
                                } else {
                                  await _startListening();
                                }
                              },
                        icon: Icon(
                          speech.isListening ? Icons.check : Icons.mic,
                        ),
                        label: Text(
                          speech.isListening ? 'SEND SPEECH' : 'START TALKING',
                        ),
                      ),
                      OutlinedButton.icon(
                        onPressed: _stop,
                        icon: const Icon(Icons.stop),
                        label: const Text('STOP'),
                      ),
                      OutlinedButton.icon(
                        onPressed: () async {
                          setState(() => muted = !muted);
                          if (muted) {
                            await tts.stop();
                            await neuralPlayer.stop();
                          }
                        },
                        icon: Icon(muted ? Icons.volume_off : Icons.volume_up),
                        label: Text(muted ? 'UNMUTE' : 'MUTE'),
                      ),
                      OutlinedButton.icon(
                        onPressed: busy || answer.trim().isEmpty ? null : _replayResponse,
                        icon: const Icon(Icons.play_arrow),
                        label: const Text('PLAY RESPONSE'),
                      ),
                      FilterChip(
                        label: const Text('AUTO CONTINUE (BETA)'),
                        selected: autoContinue,
                        onSelected: (v) => setState(() => autoContinue = v),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.record_voice_over,
                        color: viraCyan,
                        size: 18,
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        'DEEP MALE NEURAL VOICE',
                        style: TextStyle(color: viraCyan, fontSize: 11),
                      ),
                      const SizedBox(width: 8),
                      Switch(
                        value: neuralVoice,
                        onChanged: neuralUrl.isEmpty ? null : (v) => setState(() => neuralVoice = v),
                      ),
                    ],
                  ),
                  if (neuralVoice)
                    const Text(
                      'Kokoro ONNX / bm_george',
                      style: TextStyle(color: viraMuted, fontSize: 10),
                    ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: typed,
                          onSubmitted: (v) {
                            typed.clear();
                            _send(v);
                          },
                          decoration: const InputDecoration(
                            labelText: 'Or type a command',
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      IconButton.filled(
                        onPressed: busy
                            ? null
                            : () {
                                final v = typed.text.trim();
                                typed.clear();
                                _send(v);
                              },
                        icon: const Icon(Icons.send),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'If automatic speech is blocked, tap PLAY RESPONSE. Public demo: messages and saved AI context may be processed by a cloud AI provider. Avoid sensitive information. Microphone requires browser permission. Wake-word activation '
                    'and voice authentication are not yet implemented. '
                    'Auto-continue depends on browser microphone policies.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: viraMuted, fontSize: 11),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    ),
  );
}

class _VoiceOrbPainter extends CustomPainter {
  final double progress;
  final Color color;
  final String mode;
  _VoiceOrbPainter(this.progress, this.color, this.mode);
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.shortestSide * .30;
    final base = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    for (int i = 0; i < 7; i++) {
      base.color = color.withValues(alpha: .10 + i * .02);
      canvas.drawCircle(center, radius * (.58 + i * .14), base);
    }
    final active = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = mode == 'LISTENING' ? 3.2 : 2.0
      ..strokeCap = StrokeCap.round
      ..color = color.withValues(alpha: .9);
    for (int i = 0; i < 7; i++) {
      final r = radius * (.82 + i * .11);
      final angle = progress * math.pi * 2 * (i.isEven ? 1 : -1) + i;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: r),
        angle,
        .45 + i * .09,
        false,
        active,
      );
    }
    final bar = Paint()..color = color.withValues(alpha: .8);
    for (int i = 0; i < 32; i++) {
      final angle = math.pi * 2 * i / 32;
      final length =
          5 + 12 * (0.5 + 0.5 * math.sin(progress * math.pi * 12 + i * 1.3));
      final r = radius * 1.75;
      final a = Offset(
        center.dx + math.cos(angle) * r,
        center.dy + math.sin(angle) * r,
      );
      final b = Offset(
        center.dx + math.cos(angle) * (r + length),
        center.dy + math.sin(angle) * (r + length),
      );
      canvas.drawLine(a, b, bar..strokeWidth = 2);
    }
  }

  @override
  bool shouldRepaint(covariant _VoiceOrbPainter oldDelegate) =>
      oldDelegate.progress != progress || oldDelegate.mode != mode;
}

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});
  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final url = TextEditingController();
  final model = TextEditingController();
  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final p = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      url.text = p.getString('ollama_url') ?? 'http://localhost:11434';
      model.text = p.getString('ollama_model') ?? 'qwen2.5:3b';
    });
  }

  @override
  void dispose() {
    url.dispose();
    model.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('AI Provider Settings')),
    body: Padding(
      padding: const EdgeInsets.all(18),
      child: Column(
        children: [
          TextField(
            controller: url,
            decoration: const InputDecoration(labelText: 'Ollama base URL'),
          ),
          TextField(
            controller: model,
            decoration: const InputDecoration(
              labelText: 'Installed model name',
            ),
          ),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: () async {
              final p = await SharedPreferences.getInstance();
              await p.setString('ollama_url', url.text.trim());
              await p.setString('ollama_model', model.text.trim());
              if (context.mounted)
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(const SnackBar(content: Text('Saved')));
            },
            child: const Text('Save'),
          ),
          const Text(
            'Android emulator: 10.0.2.2 - Windows / browser: localhost - Physical phone: PC LAN IP',
            style: TextStyle(color: Colors.white60),
          ),
        ],
      ),
    ),
  );
}

class ModuleScreen extends StatefulWidget {
  final String name;
  const ModuleScreen({super.key, required this.name});
  @override
  State<ModuleScreen> createState() => _ModuleScreenState();
}

class _ModuleScreenState extends State<ModuleScreen> {
  final input = TextEditingController();
  final question = TextEditingController();
  final scroll = ScrollController();
  List<String> items = [];
  List<Map<String, String>> messages = [];
  bool busy = false;
  @override
  void initState() {
    super.initState();
    _load();
  }

  List<int> memoryIds = [];

  bool get isMemory => widget.name == 'Personal Memory';

  String get key => 'module_${widget.name}';

  Future<void> refreshMemory() async {
    final rows = (await client.memory.getMemories()).reversed.toList();
    if (!mounted) return;
    setState(() {
      items = rows.map((m) => m.content).toList();
      memoryIds = rows.map((m) => m.id!).toList();
    });
  }

  Future<void> _load() async {
    if (isMemory) {
      try {
        await refreshMemory();
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Memory load failed: $e')),
          );
        }
      }
      return;
    }
    final p = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      items = p.getStringList(key) ?? [];
      final raw = p.getString('chat_${widget.name}');
      if (raw != null) {
        try {
          messages = (jsonDecode(raw) as List)
              .map((e) => Map<String, String>.from(e as Map))
              .toList();
        } catch (_) {
          messages = [];
        }
      }
    });
  }

  Future<void> _addItem() async {
    final v = input.text.trim();
    if (v.isEmpty) return;
    if (isMemory) {
      if (busy) return;
      setState(() => busy = true);
      try {
        await client.memory.saveMemory(v, 'personal');
        input.clear();
        await refreshMemory();
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Memory save failed: $e')),
          );
        }
      } finally {
        if (mounted) setState(() => busy = false);
      }
      return;
    }
    setState(() => items.insert(0, v));
    input.clear();
    final p = await SharedPreferences.getInstance();
    await p.setStringList(key, items);
  }

  Future<void> _ask() async {
    final q = question.text.trim();
    if (q.isEmpty || busy) return;
    question.clear();
    setState(() {
      busy = true;
      messages.add({'role': 'user', 'content': q});
    });
    try {
      final answer = await client.ai.chat(
        '[Mode: ${widget.name}] $q',
      );
      if (mounted)
        setState(() => messages.add({'role': 'assistant', 'content': answer}));
    } catch (e) {
      if (mounted)
        setState(
          () => messages.add({
            'role': 'error',
            'content':
                'AI provider unavailable. Please check your connection or try again.',
          }),
        );
    } finally {
      final p = await SharedPreferences.getInstance();
      await p.setString('chat_${widget.name}', jsonEncode(messages));
      if (mounted) setState(() => busy = false);
    }
  }

  @override
  void dispose() {
    input.dispose();
    question.dispose();
    scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final f = widget.name;
    final isLocal = localTools.contains(f);
    final isAI = aiModes.contains(f);
    return Scaffold(
      appBar: AppBar(title: Text(f)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: isLocal
            ? Column(
                children: [
                  TextField(
                    controller: input,
                    onSubmitted: (_) => _addItem(),
                    decoration: InputDecoration(
                      labelText: 'Add $f entry',
                      suffixIcon: IconButton(
                        icon: const Icon(Icons.add),
                        onPressed: _addItem,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Expanded(
                    child: ListView.builder(
                      itemCount: items.length,
                      itemBuilder: (ctx, i) => Card(
                        child: ListTile(
                          title: Text(items[i]),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete_outline),
                            onPressed: () async {
                              if (isMemory) {
                                if (busy || i >= memoryIds.length) return;
                                setState(() => busy = true);
                                try {
                                  await client.memory.deleteMemory(
                                    memoryIds[i],
                                  );
                                  await refreshMemory();
                                } catch (e) {
                                  if (mounted) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          'Memory delete failed: $e',
                                        ),
                                      ),
                                    );
                                  }
                                } finally {
                                  if (mounted) setState(() => busy = false);
                                }
                                return;
                              }
                              setState(() => items.removeAt(i));
                              final p = await SharedPreferences.getInstance();
                              await p.setStringList(key, items);
                            },
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              )
            : isAI
            ? Column(
                children: [
                  const Text(
                    'Local Ollama - configure model in Settings',
                    style: TextStyle(color: Colors.white60),
                  ),
                  Expanded(
                    child: ListView.builder(
                      controller: scroll,
                      itemCount: messages.length,
                      itemBuilder: (ctx, i) {
                        final m = messages[i];
                        return Card(
                          color: m['role'] == 'user'
                              ? const Color(0xFF253044)
                              : const Color(0xFF171B28),
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  m['role']!.toUpperCase(),
                                  style: const TextStyle(
                                    color: viraCyan,
                                    fontSize: 11,
                                  ),
                                ),
                                const SizedBox(height: 5),
                                SelectableText(m['content'] ?? ''),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  if (busy) const LinearProgressIndicator(),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: question,
                          minLines: 1,
                          maxLines: 4,
                          onSubmitted: (_) => _ask(),
                          decoration: const InputDecoration(
                            hintText: 'Ask VIRA...',
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: busy ? null : _ask,
                        icon: const Icon(Icons.send),
                      ),
                    ],
                  ),
                ],
              )
            : Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      f == 'VIRA Dashboard'
                          ? Icons.smart_toy_outlined
                          : Icons.construction,
                      size: 70,
                      color: viraCyan,
                    ),
                    const SizedBox(height: 18),
                    Text(f, style: const TextStyle(fontSize: 22)),
                    const SizedBox(height: 12),
                    Text(
                      f == 'VIRA Dashboard'
                          ? 'Dashboard UI is active on Home.'
                          : 'Module registered, but not implemented in this prototype.',
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.white60),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
