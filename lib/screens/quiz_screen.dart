import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../app_state.dart';
import '../content.dart';
import '../data/screen_spec.dart';
import '../navigation.dart';
import '../theme/nafas_theme.dart';
import '../widgets/chrome_bar.dart';
import '../widgets/design_canvas.dart';
import '../widgets/kit.dart';
import '../widgets/mascot_scene.dart';

/// The quiz screens: one question, three answers (or true/false), a praise
/// line when the answer is right, and a gold button to go on.
class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key, required this.spec});

  final ScreenSpec spec;

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _round = 0; // 0..8 — three levels of three questions
  int? _picked;
  bool _right = false;
  bool _shake = false;

  ScreenSpec get spec => widget.spec;
  bool get isTrueFalse => spec.optionType == 'tf';

  Content get _c => AppScope.of(context).content;

  /// Question text for the round we are on.
  String get _question {
    if (_round == 0 && spec.cards.isNotEmpty && spec.cards.first.title != null) {
      return _c.t(spec.cards.first.title!);
    }
    return _c.t('${spec.code}Q${_round + 1}_q');
  }

  /// The answers for this round.
  List<String> get _answers {
    if (_round == 0) return [for (final k in spec.options) _c.t(k!)];
    if (isTrueFalse) return [for (final k in spec.options) _c.t(k!)];
    final out = <String>[];
    for (var i = 1; i <= 3; i++) {
      final v = _c.t('${spec.code}Q${_round + 1}_$i');
      if (v.isEmpty) break;
      out.add(v);
    }
    return out;
  }

  int get _correct {
    final raw = _c.t('${spec.code}Q${_round + 1}_ok');
    final n = int.tryParse(raw);
    return (n ?? 1) - 1;
  }

  bool get _hasNext => _c.t('${spec.code}Q${_round + 2}_q').isNotEmpty;

  void _answer(int i) {
    if (_picked != null) return;
    setState(() {
      _picked = i;
      _right = i == _correct;
      if (!_right) {
        _shake = true;
        Future.delayed(const Duration(milliseconds: 620), () {
          if (mounted) setState(() => _shake = false);
        });
      }
    });
  }

  void _next() {
    if (!_right) return;
    if (!_hasNext) {
      Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (c) => buildScreen(c, nextScreen(spec.code))));
      return;
    }
    setState(() {
      _round++;
      _picked = null;
      _right = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    final c = app.content;

    return Scaffold(
      backgroundColor: NafasColors.hero0,
      body: DesignCanvas(
        child: Stack(
          children: [
            Positioned.fill(child: DecoratedBox(decoration: const BoxDecoration(gradient: NafasGradients.pageTop))),
            if (spec.bgHeight > 0)
              Positioned(
                top: 0,
                left: 0,
                child: SizedBox(
                  width: 1170,
                  height: spec.bgHeight,
                  child: SvgPicture.asset('assets/svg/screens/${spec.code}_bg.svg', fit: BoxFit.fill),
                ),
              ),
            const Positioned(top: 0, left: 0, right: 0, child: ChromeBar()),
            if (spec.seal != null)
              Positioned(
                left: 64,
                top: 110,
                child: Container(
                  width: 104,
                  height: 104,
                  decoration: BoxDecoration(
                    gradient: NafasGradients.seal,
                    shape: BoxShape.circle,
                    border: Border.all(color: const Color(0x8CE6C97F), width: 2),
                  ),
                  child: Center(
                    child: Text(c.t(spec.seal!),
                        style: const TextStyle(
                            fontFamily: NafasFonts.body, fontSize: 23, fontWeight: FontWeight.w700, color: Color(0xFFFFF6E6))),
                  ),
                ),
              ),
            Positioned(
              top: spec.titleTop,
              left: 96,
              right: 96,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (spec.title != null)
                    GoldText(c.t(spec.title!),
                        style: TextStyle(
                            fontFamily: NafasFonts.display, fontWeight: FontWeight.w700, fontSize: spec.titleSize, height: 1.15)),
                  if (spec.sub != null) ...[
                    const SizedBox(height: 14),
                    Text(c.t(spec.sub!),
                        style: const TextStyle(
                            fontFamily: NafasFonts.body, fontSize: 34, height: 1.55, fontWeight: FontWeight.w300, color: Color(0xD1F7EEDC))),
                  ],
                ],
              ),
            ),

            // question + answers
            Positioned(
              top: spec.bodyTop - 40,
              left: 72,
              right: 72,
              child: Column(
                children: [
                  PageDots(count: 3, index: _round % 3, onLight: true),
                  const SizedBox(height: 40),
                  NafasCard(
                    padding: const EdgeInsets.symmetric(horizontal: 54, vertical: 60),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(_question,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                  fontFamily: NafasFonts.body, fontSize: 58, height: 1.5, fontWeight: FontWeight.w700, color: NafasColors.ink)),
                        ),
                        if (spec.cards.isNotEmpty && spec.cards.first.icon != null) ...[
                          const SizedBox(width: 24),
                          Container(
                            width: 128,
                            height: 128,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: const RadialGradient(
                                center: Alignment(-0.4, -0.56),
                                radius: 1.2,
                                colors: [NafasColors.hero3, NafasColors.hero],
                                stops: [0.0, 0.7],
                              ),
                              border: Border.all(color: NafasColors.gold2, width: 3),
                            ),
                            child: Center(child: SvgPicture.asset(spec.cards.first.icon!, width: 66, height: 66)),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 44),
                  for (var i = 0; i < _answers.length; i++)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 28),
                      child: _answerTile(i, _answers[i]),
                    ),
                  if (_right)
                    Padding(
                      padding: const EdgeInsets.only(top: 20),
                      child: Text(c.t('${spec.code}_${isTrueFalse ? '8' : '10'}'),
                          style: const TextStyle(
                              fontFamily: NafasFonts.body, fontSize: 36, fontWeight: FontWeight.w700, color: Color(0xFF1E6A4B))),
                    ),
                ],
              ),
            ),

            if (spec.hasMascot && spec.bubble != null && !_right)
              Positioned(left: 0, right: 0, bottom: 0, child: MascotScene(speech: c.t(spec.bubble!))),

            if (spec.cta != null)
              Positioned(
                left: 88,
                right: 88,
                bottom: 150,
                child: NafasButton(
                  label: c.t(spec.cta!),
                  tone: NafasButtonTone.gold,
                  onTap: _next,
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _answerTile(int i, String label) {
    final picked = _picked == i;
    final showRight = _picked != null && i == _correct;
    final bg = showRight
        ? const LinearGradient(colors: [Color(0xFF3E9B6E), Color(0xFF1E6A4B)])
        : picked
            ? const LinearGradient(colors: [Color(0xFFF2603E), Color(0xFFC93E22)])
            : null;

    return GestureDetector(
      onTap: () => _answer(i),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        transform: picked && !showRight && _shake ? (Matrix4.identity()..translate(8.0, 0, 0)) : Matrix4.identity(),
        padding: EdgeInsets.symmetric(horizontal: 54, vertical: isTrueFalse ? 70 : 50),
        decoration: BoxDecoration(
          gradient: bg,
          color: bg == null ? const Color(0xFFFFFCF4) : null,
          borderRadius: BorderRadius.circular(isTrueFalse ? 50 : 44),
          border: Border.all(color: showRight ? NafasColors.gold2 : const Color(0x80C8A24A), width: 1.5),
          boxShadow: const [BoxShadow(color: Color(0x663C2A0A), offset: Offset(0, 22), blurRadius: 40, spreadRadius: -24)],
        ),
        child: Center(
          child: Text(label,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: NafasFonts.body,
                fontSize: isTrueFalse ? 62 : 50,
                fontWeight: FontWeight.w600,
                color: showRight ? const Color(0xFFFFFFFF) : NafasColors.ink,
              )),
        ),
      ),
    );
  }
}
