// The screen map: every screen code, what its cards and buttons open, and the three tab bars.
import 'package:flutter/material.dart';

import 'data/screen_specs.dart';
import 'screens/badges_screen.dart';
import 'screens/breathing_screens.dart';
import 'screens/sort_game_screen.dart';
import 'screens/story_screen.dart';
import 'screens/video_screen.dart';
import 'screens/certificate_screen.dart';
import 'screens/home_adult_screen.dart';
import 'screens/home_parent_screen.dart';
import 'screens/journey_screen.dart';
import 'screens/paths_screen.dart';
import 'screens/quiz_screen.dart';
import 'screens/spec_screen.dart';
import 'screens/welcome_screen.dart';

/// The screen order the app was built in; "next" means the next one in this
/// list, exactly like the original build.
const List<String> kScreenOrder = [
  'S01','S02','S03','S04','S05','S06','S07','S08','S09','S10','S11','S12',
  'A01','A02','A03','A04','A05','A06','A07','A08','A09','A10','A11','A12','A13','A14','A15','A16','A17','A18','A19','A20',
  'P01','P02','P03','P04','P05','P06','P07','P08','P09','P10','P11','P12','P13','P14','P15','P16','P17','P18','P19','P20','P21','P22',
  'C01','C02','C03','C04','C05','C06','C07','C08','C09','C10','C11','C12','C13','C14','C15','C16','C17','C18','C19','C20',
];

/// Which screen a card opens, by position on the screen.
const Map<String, List<String?>> kCardTargets = {
  'S02': ['S04', 'S05', 'C01'],
  'S04': ['A13', 'S09', 'S07', 'A08'],
  'S05': ['A13', 'S09', 'S09', 'S09'],
  'A08': ['A20', 'S09', 'S12'],
  'A20': ['P01'],
  'A19': ['A13', 'A03', 'A09', 'A20'],
  'A13': [null, null, 'S07'],
  'A01': [null, 'A01a', 'A01b', 'A01c'],
  'A04': ['A04a', 'A04b', 'A04c'],
  'A07': ['A07a', 'A07b', 'A07c', 'A07d'],
  'A09': [null, 'A09a', 'A09b'],
  'S11': ['S03', 'S10', 'S03', 'S12', 'S12', 'S12'],
};

/// The main button of a screen, when it is not simply "the next screen".
const Map<String, String> kButtonTargets = {
  'P18': '__dial',
  'A01c': 'A02',
  'A04c': 'A05',
  'A07d': 'A08',
  'A09b': 'A10',
  'S01': 'S02',
  'S03': 'S04',
  'S07': '__dial',
  'S08': 'A13',
  'S09': '__logsave',
  'S10': '__remind',
  'S12': 'S11',
  'C18': '__share',
  'C20': 'C01',
  'A08': '__pdf',
  'A20': '__pdf',
  'P22': '__pdf',
};

/// The four destinations of the bottom bar, per path.
const Map<String, List<String>> kNavDestinations = {
  'adult': ['S04', 'S09', 'A19', 'S11'],
  'parent': ['S05', 'S09', 'A19', 'S11'],
  'child': ['C01', 'C19', 'C18', 'S11'],
};

String nextScreen(String code) {
  final i = kScreenOrder.indexOf(code);
  if (i < 0 || i == kScreenOrder.length - 1) return 'S04';
  return kScreenOrder[i + 1];
}

String cardTarget(String code, int index) {
  final map = kCardTargets[code];
  final t = (map != null && index < map.length) ? map[index] : null;
  return t ?? nextScreen(code);
}

String buttonTarget(String code) => kButtonTargets[code] ?? nextScreen(code);

/// Opens any screen by its code.
Widget buildScreen(BuildContext context, String code) {
  switch (code) {
    case 'S01':
      return const WelcomeScreen();
    case 'S02':
      return const PathsScreen();
    case 'S04':
      return const HomeAdultScreen();
    case 'S05':
      return const HomeParentScreen();
    case 'C01':
      return const JourneyScreen();
    case 'C02':
      return const MeetScreen();
    case 'C05':
      return const StoryScreen();
    case 'V01':
      return const VideoScreen();
    case 'C08':
      return const SortGameScreen();
    case 'C20':
      return const BreatheScreen();
    case 'C18':
      return const CertificateScreen();
    case 'C19':
      return const BadgesScreen();
    default:
      final spec = kScreenSpecs[code];
      if (spec == null) {
        return Scaffold(body: Center(child: Text('Missing screen $code')));
      }
      if (spec.optionType != null) return QuizScreen(spec: spec);
      return SpecScreen(spec: spec);
  }
}

void openScreen(BuildContext context, String code) {
  Navigator.of(context).push(MaterialPageRoute(builder: (context) => buildScreen(context, code)));
}
