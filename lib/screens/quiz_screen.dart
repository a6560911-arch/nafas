// The question screens: quick quiz, true/false, four-answer control.
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../app_state.dart';
import '../content.dart';
import '../data/screen_spec.dart';
import '../navigation.dart';
import '../theme/nafas_theme.dart';
import '../widgets/design_canvas.dart';
import '../widgets/kit.dart';
import '../widgets/hero_panel.dart';

/// The quiz screens run the same game as the live app: three levels of three
/// questions. A right answer turns green and the next question comes up a
/// moment later; the last right answer closes the screen.
class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key, required this.spec});

  final ScreenSpec spec;

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _level = 1; // 1..3
  int _round = 0; // 0..2
  int? _picked;
  bool _locked = false;
  bool _shake = false;
  bool _praise = false;
  bool _tryAgain = false;
  Timer? _timer;

  ScreenSpec get spec => widget.spec;
  bool get isTrueFalse => spec.optionType == 'tf';
  bool get _isLast => _level == 3 && _round == 2;
  int get _n => (_level - 1) * 3 + _round + 1;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  /// The question for this round, falling back to the screen's own card.
  String _question(Content c) {
    final q = c.t('${spec.code}Q${_n}_q');
    if (q.isNotEmpty) return q;
    final card = spec.cards.isNotEmpty ? spec.cards.first : null;
    return card?.title != null ? c.t(card!.title!) : '';
  }

  /// The three answers of this round (or the two true/false tiles).
  List<String> _answers(Content c) {
    if (isTrueFalse) return [for (final k in spec.options) c.t(k)];
    final out = <String>[];
    for (var i = 1; i <= 3; i++) {
      final v = c.t('${spec.code}Q${_n}_$i');
      if (v.isEmpty) break;
      out.add(v);
    }
    if (out.isEmpty) return [for (final k in spec.options) c.t(k)];
    return out;
  }

  int get _correct {
    final n = int.tryParse(AppScope.of(context).content.t('${spec.code}Q${_n}_ok'));
    return ((n ?? 1) - 1).clamp(0, 2);
  }

  void _answer(int i) {
    if (_locked) return;
    final right = i == _correct;
    if (!right) {
      // true/false ignores a wrong tap; the three-answer quizzes shake it and
      // ask for another try.
      if (isTrueFalse) return;
      setState(() {
        _shake = true;
        _tryAgain = true;
        _picked = i;
      });
      _timer?.cancel();
      _timer = Timer(const Duration(milliseconds: 600), () {
        if (mounted) setState(() => _shake = false);
      });
      return;
    }
    setState(() {
      _picked = i;
      _locked = true;
      _shake = false;
      _tryAgain = false;
      _praise = true;
    });
    _timer?.cancel();
    if (_isLast) {
      _timer = Timer(const Duration(milliseconds: 900), () {
        if (mounted) openScreen(context, buttonTarget(spec.code));
      });
      return;
    }
    _timer = Timer(const Duration(milliseconds: 320), () {
      if (!mounted) return;
      setState(() {
        if (_round < 2) {
          _round += 1;
        } else {
          _level += 1;
          _round = 0;
        }
        _picked = null;
        _locked = false;
        _praise = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    final c = app.content;
    final answers = _answers(c);

    return Scaffold(
      backgroundColor: NafasColors.hero0,
      body: DesignCanvas(
        child: Stack(
          children: [
            Positioned.fill(child: DecoratedBox(decoration: BoxDecoration(gradient: NafasGradients.pageTop))),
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

            Positioned(
              top: spec.bodyTop,
              left: 72,
              right: 72,
              child: Column(
                children: [
                  // only the first station's question screen carries the dots
                  if (spec.code == 'C04')
                    Padding(
                      padding: const EdgeInsets.only(bottom: 40),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          for (var d = 1; d <= 3; d++) ...[
                            if (d > 1) const SizedBox(width: 12),
                            Container(
                              width: d <= _level ? 34 : 12,
                              height: 12,
                              decoration: BoxDecoration(
                                color: d <= _level ? const Color(0xFF12523F) : const Color(0xFFDCC9A4),
                                borderRadius: BorderRadius.circular(6),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  _questionCard(c),
                  if (isTrueFalse)
                    Row(
                      children: [
                        for (var i = 0; i < answers.length; i++) ...[
                          if (i > 0) const SizedBox(width: 30),
                          Expanded(child: _trueFalseTile(i, answers[i])),
                        ],
                      ],
                    )
                  else
                    for (var i = 0; i < answers.length; i++) _optionTile(i, answers[i]),
                ],
              ),
            ),

            if (spec.hasMascot && spec.bubble != null) HeroPanel(code: spec.code, bubbleOpacity: _praise ? 1 : 0),

            if (spec.cta != null)
              Positioned(
                left: 88,
                right: 88,
                bottom: 150,
                child: NafasButton(
                  label: c.t(spec.cta!),
                  tone: NafasButtonTone.gold,
                  onTap: () => openScreen(context, buttonTarget(spec.code)),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _questionCard(Content c) {
    final card = spec.cards.isNotEmpty ? spec.cards.first : null;
    final big = spec.code == 'C04' ? 62.0 : 58.0;
    return Padding(
      padding: EdgeInsets.only(bottom: spec.code == 'C04' ? 44 : 40),
      child: NafasCard(
        padding: const EdgeInsets.symmetric(horizontal: 54, vertical: 60),
        child: Row(
          children: [
            Expanded(
              child: Text(_question(c),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontFamily: NafasFonts.body,
                      fontSize: big * AppScope.of(context).textScale,
                      height: 1.5,
                      fontWeight: FontWeight.w700,
                      color: NafasColors.ink)),
            ),
            if (card?.icon != null) ...[
              const SizedBox(width: 24),
              Container(
                width: 128,
                height: 128,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    center: const Alignment(-0.4, -0.56),
                    radius: 1.2,
                    colors: [NafasColors.hero3, NafasColors.hero],
                    stops: const [0.0, 0.7],
                  ),
                  border: Border.all(color: NafasColors.gold2, width: 3),
                ),
                child: Center(child: SvgPicture.asset(card!.icon!, width: 66, height: 66)),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _trueFalseTile(int i, String label) {
    final picked = _picked == i;
    final right = picked && i == _correct;
    return GestureDetector(
      onTap: () => _answer(i),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 70),
        decoration: BoxDecoration(
          gradient: right
              ? const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF3E9B6E), Color(0xFF1E6A4B)])
              : null,
          color: right ? null : const Color(0xFFFFFCF4),
          borderRadius: BorderRadius.circular(50),
          border: Border.all(color: right ? const Color(0xFFE6C97F) : const Color(0x80C8A24A), width: 2),
        ),
        child: Center(
          child: Text(label,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: NafasFonts.body,
                fontSize: 62 * AppScope.of(context).textScale,
                fontWeight: FontWeight.w700,
                color: right ? const Color(0xFFFFFFFF) : const Color(0xFF0B4C3D),
              )),
        ),
      ),
    );
  }

  Widget _optionTile(int i, String label) {
    final picked = _picked == i;
    final right = picked && i == _correct;
    return Column(
      children: [
        GestureDetector(
          onTap: () => _answer(i),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            transform: picked && !right && _shake ? (Matrix4.identity()..translateByDouble(10.0, 0, 0, 1)) : Matrix4.identity(),
            padding: const EdgeInsets.symmetric(horizontal: 54, vertical: 50),
            decoration: BoxDecoration(
              gradient: right
                  ? const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF3E9B6E), Color(0xFF1E6A4B)])
                  : null,
              color: right ? null : const Color(0xFFFFFCF4),
              borderRadius: BorderRadius.circular(44),
              border: Border.all(color: right ? const Color(0xFFE6C97F) : const Color(0x80C8A24A), width: right ? 2 : 1.5),
              boxShadow: const [BoxShadow(color: Color(0x663C2A0A), offset: Offset(0, 22), blurRadius: 40, spreadRadius: -24)],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(label,
                    style: TextStyle(
                      fontFamily: NafasFonts.body,
                      fontSize: 50 * AppScope.of(context).textScale,
                      fontWeight: FontWeight.w600,
                      color: right ? const Color(0xFFFFFFFF) : const Color(0xFF0B4C3D),
                    )),
                const SizedBox(),
              ],
            ),
          ),
        ),
        // «حاول تاني» appears under a wrong answer
        if (_tryAgain && picked)
          Padding(
            padding: const EdgeInsets.only(top: 8, bottom: 20),
            child: Text(AppScope.of(context).content.t('UI_QUIZ_TRY'),
                style: const TextStyle(
                    fontFamily: NafasFonts.body, fontSize: 26, fontWeight: FontWeight.w600, height: 1.4, color: Color(0xFFB4622E))),
          )
        else
          const SizedBox(height: 28),
      ],
    );
  }
}
