// generated from the running app: bottom hero panel per screen (1170x2532 canvas)
class PanelBubble {
  const PanelBubble(this.key, this.left, this.right, this.top, this.fontSize);
  final String key;
  final double left, right, top, fontSize;
}

class PanelSpec {
  const PanelSpec({required this.top, required this.height, required this.bg, this.mascot, this.bubbles = const []});
  final int top, height;
  final String bg;
  final List<double>? mascot;
  final List<PanelBubble> bubbles;
}

const Map<String, PanelSpec> kPanels = {
  'S02': PanelSpec(top: 1410, height: 1122, bg: 'assets/svg/panels/S02_bg.svg', mascot: [70, 572, 470, 560], bubbles: [PanelBubble('S02_11', 570, 72, 602, 38)]),
  'S03': PanelSpec(top: 1273, height: 1259, bg: 'assets/svg/panels/S03_bg.svg', mascot: [70, 369, 470, 560], bubbles: [PanelBubble('S03_15', 570, 72, 399, 38)]),
  'S05': PanelSpec(top: 1659, height: 677, bg: 'assets/svg/panels/S05_bg.svg', mascot: [70, 140, 392, 467], bubbles: [PanelBubble('S05_22', 492, 72, 170, 38)]),
  'S07': PanelSpec(top: 1497, height: 1035, bg: 'assets/svg/panels/S07_bg.svg', mascot: [70, 145, 470, 560], bubbles: [PanelBubble('S07_16', 570, 72, 175, 38)]),
  'S08': PanelSpec(top: 1470, height: 866, bg: 'assets/svg/panels/S08_bg.svg', mascot: [70, 236, 470, 560], bubbles: [PanelBubble('S08_18', 570, 72, 266, 38)]),
  'S09': PanelSpec(top: 1486, height: 850, bg: 'assets/svg/panels/S09_bg.svg', mascot: [70, 140, 319, 380], bubbles: [PanelBubble('S09_25', 419, 72, 170, 38)]),
  'S10': PanelSpec(top: 1665, height: 867, bg: 'assets/svg/panels/S10_bg.svg', mascot: [70, 140, 333, 397], bubbles: [PanelBubble('S10_18', 433, 72, 170, 38)]),
  'S11': PanelSpec(top: 1870, height: 466, bg: 'assets/svg/panels/S11_bg.svg', mascot: [70, 140, 215, 256], bubbles: [PanelBubble('S11_19', 315, 72, 170, 38)]),
  'S12': PanelSpec(top: 1529, height: 1003, bg: 'assets/svg/panels/S12_bg.svg', mascot: [70, 140, 448, 533], bubbles: [PanelBubble('S12_12', 548, 72, 170, 38)]),
  'A01': PanelSpec(top: 1940, height: 592, bg: 'assets/svg/panels/A01_bg.svg', mascot: [70, 140, 388, 462], bubbles: [PanelBubble('A01_10', 488, 72, 170, 38)]),
  'A02': PanelSpec(top: 1453, height: 1079, bg: 'assets/svg/panels/A02_bg.svg', mascot: [70, 189, 470, 560], bubbles: [PanelBubble('A02_10', 570, 72, 219, 38)]),
  'A03': PanelSpec(top: 1944, height: 588, bg: 'assets/svg/panels/A03_bg.svg', mascot: [70, 140, 385, 458], bubbles: [PanelBubble('A03_21', 485, 72, 170, 38)]),
  'A04': PanelSpec(top: 1466, height: 1066, bg: 'assets/svg/panels/A04_bg.svg', mascot: [70, 516, 470, 560], bubbles: [PanelBubble('A04_10', 570, 72, 546, 38)]),
  'A05': PanelSpec(top: 1770, height: 762, bg: 'assets/svg/panels/A05_bg.svg', mascot: [70, 212, 470, 560], bubbles: [PanelBubble('A05_19', 570, 72, 242, 38)]),
  'A06': PanelSpec(top: 1562, height: 970, bg: 'assets/svg/panels/A06_bg.svg', mascot: [70, 420, 470, 560], bubbles: [PanelBubble('A06_8', 570, 72, 450, 38)]),
  'A07': PanelSpec(top: 1741, height: 791, bg: 'assets/svg/panels/A07_bg.svg', mascot: [70, 241, 470, 560], bubbles: [PanelBubble('A07_13', 570, 72, 271, 38)]),
  'A08': PanelSpec(top: 1296, height: 1236, bg: 'assets/svg/panels/A08_bg.svg', mascot: [70, 346, 470, 560], bubbles: [PanelBubble('A08_8', 570, 72, 376, 38)]),
  'A09': PanelSpec(top: 1550, height: 982, bg: 'assets/svg/panels/A09_bg.svg', mascot: [70, 432, 470, 560], bubbles: [PanelBubble('A09_12', 570, 72, 462, 38)]),
  'A10': PanelSpec(top: 1522, height: 1010, bg: 'assets/svg/panels/A10_bg.svg', mascot: [70, 460, 470, 560], bubbles: [PanelBubble('A10_16', 570, 72, 490, 38)]),
  'A12': PanelSpec(top: 1755, height: 777, bg: 'assets/svg/panels/A12_bg.svg', mascot: [70, 227, 470, 560], bubbles: [PanelBubble('A12_12', 570, 72, 257, 38)]),
  'A13': PanelSpec(top: 1466, height: 870, bg: 'assets/svg/panels/A13_bg.svg', mascot: [70, 240, 470, 560], bubbles: [PanelBubble('A13_14', 570, 72, 270, 38)]),
  'A14': PanelSpec(top: 1466, height: 1066, bg: 'assets/svg/panels/A14_bg.svg', mascot: [70, -503, 470, 560], bubbles: [PanelBubble('A14_11', 570, 72, -473, 38)]),
  'A15': PanelSpec(top: 1738, height: 794, bg: 'assets/svg/panels/A15_bg.svg', mascot: [70, 244, 470, 560], bubbles: [PanelBubble('A15_15', 570, 72, 274, 38)]),
  'A16': PanelSpec(top: 1528, height: 1004, bg: 'assets/svg/panels/A16_bg.svg', mascot: [70, 140, 449, 534], bubbles: [PanelBubble('A16_9', 549, 72, 170, 38)]),
  'A17': PanelSpec(top: 1466, height: 1066, bg: 'assets/svg/panels/A17_bg.svg', mascot: [70, 516, 470, 560], bubbles: [PanelBubble('A17_10', 570, 72, 546, 38)]),
  'A18': PanelSpec(top: 1466, height: 1066, bg: 'assets/svg/panels/A18_bg.svg', mascot: [70, 516, 470, 560], bubbles: [PanelBubble('A18_10', 570, 72, 546, 38)]),
  'A19': PanelSpec(top: 1755, height: 581, bg: 'assets/svg/panels/A19_bg.svg', mascot: [70, 140, 312, 371], bubbles: [PanelBubble('A19_16', 412, 72, 170, 38)]),
  'A20': PanelSpec(top: 1591, height: 941, bg: 'assets/svg/panels/A20_bg.svg', mascot: [70, 140, 396, 471], bubbles: [PanelBubble('A20_15', 496, 72, 170, 38)]),
  'P01': PanelSpec(top: 2116, height: 416, bg: 'assets/svg/panels/P01_bg.svg', mascot: [70, 140, 240, 286], bubbles: [PanelBubble('P01_10', 340, 72, 170, 38)]),
  'P02': PanelSpec(top: 1502, height: 1030, bg: 'assets/svg/panels/P02_bg.svg', mascot: [70, 480, 470, 560], bubbles: [PanelBubble('P02_10', 570, 72, 510, 38)]),
  'P03': PanelSpec(top: 1466, height: 1066, bg: 'assets/svg/panels/P03_bg.svg', mascot: [70, 516, 470, 560], bubbles: [PanelBubble('P03_10', 570, 72, 546, 38)]),
  'P04': PanelSpec(top: 1922, height: 610, bg: 'assets/svg/panels/P04_bg.svg', mascot: [70, 140, 403, 480], bubbles: [PanelBubble('P04_9', 503, 72, 170, 38)]),
  'P05': PanelSpec(top: 1771, height: 761, bg: 'assets/svg/panels/P05_bg.svg', mascot: [70, 211, 470, 560], bubbles: [PanelBubble('P05_9', 570, 72, 241, 38)]),
  'P06': PanelSpec(top: 1352, height: 1180, bg: 'assets/svg/panels/P06_bg.svg', mascot: [70, 290, 470, 560], bubbles: [PanelBubble('P06_15', 570, 72, 320, 38)]),
  'P07': PanelSpec(top: 1755, height: 777, bg: 'assets/svg/panels/P07_bg.svg', mascot: [70, 227, 470, 560], bubbles: [PanelBubble('P07_12', 570, 72, 257, 38)]),
  'P08': PanelSpec(top: 1528, height: 1004, bg: 'assets/svg/panels/P08_bg.svg', mascot: [70, 140, 449, 534], bubbles: [PanelBubble('P08_9', 549, 72, 170, 38)]),
  'P09': PanelSpec(top: 1466, height: 1066, bg: 'assets/svg/panels/P09_bg.svg', mascot: [70, 516, 470, 560], bubbles: [PanelBubble('P09_10', 570, 72, 546, 38)]),
  'P10': PanelSpec(top: 1522, height: 1010, bg: 'assets/svg/panels/P10_bg.svg', mascot: [70, 460, 470, 560], bubbles: [PanelBubble('P10_16', 570, 72, 490, 38)]),
  'P11': PanelSpec(top: 1820, height: 712, bg: 'assets/svg/panels/P11_bg.svg', mascot: [70, 140, 203, 242], bubbles: [PanelBubble('P11_15', 303, 72, 170, 38)]),
  'P12': PanelSpec(top: 1466, height: 1066, bg: 'assets/svg/panels/P12_bg.svg', mascot: [70, 176, 470, 560], bubbles: [PanelBubble('P12_11', 570, 72, 206, 38)]),
  'P13': PanelSpec(top: 1803, height: 729, bg: 'assets/svg/panels/P13_bg.svg', mascot: [70, 140, 218, 259], bubbles: [PanelBubble('P13_13', 318, 72, 170, 38)]),
  'P14': PanelSpec(top: 1466, height: 1066, bg: 'assets/svg/panels/P14_bg.svg', mascot: [70, 176, 470, 560], bubbles: [PanelBubble('P14_11', 570, 72, 206, 38)]),
  'P15': PanelSpec(top: 1296, height: 1236, bg: 'assets/svg/panels/P15_bg.svg', mascot: [70, 346, 470, 560], bubbles: [PanelBubble('P15_8', 570, 72, 376, 38)]),
  'P16': PanelSpec(top: 1178, height: 1354, bg: 'assets/svg/panels/P16_bg.svg', mascot: [70, 804, 470, 560], bubbles: [PanelBubble('P16_8', 570, 72, 834, 38)]),
  'P17': PanelSpec(top: 1273, height: 1259, bg: 'assets/svg/panels/P17_bg.svg', mascot: [70, 709, 470, 560], bubbles: [PanelBubble('P17_6', 570, 72, 739, 38)]),
  'P18': PanelSpec(top: 1616, height: 916, bg: 'assets/svg/panels/P18_bg.svg', mascot: [70, 140, 375, 446], bubbles: [PanelBubble('P18_13', 475, 72, 170, 38)]),
  'P19': PanelSpec(top: 1466, height: 1066, bg: 'assets/svg/panels/P19_bg.svg', mascot: [70, 516, 470, 560], bubbles: [PanelBubble('P19_10', 570, 72, 546, 38)]),
  'P20': PanelSpec(top: 1466, height: 1066, bg: 'assets/svg/panels/P20_bg.svg', mascot: [70, 176, 470, 560], bubbles: [PanelBubble('P20_11', 570, 72, 206, 38)]),
  'P21': PanelSpec(top: 1755, height: 777, bg: 'assets/svg/panels/P21_bg.svg', mascot: [70, 227, 470, 560], bubbles: [PanelBubble('P21_12', 570, 72, 257, 38)]),
  'P22': PanelSpec(top: 1466, height: 1066, bg: 'assets/svg/panels/P22_bg.svg', mascot: [70, 176, 470, 560], bubbles: [PanelBubble('P22_11', 570, 72, 206, 38)]),
  'C02': PanelSpec(top: 1360, height: 1172, bg: 'assets/svg/panels/C02_bg.svg', mascot: [70, 282, 470, 560], bubbles: [PanelBubble('C02_7', 570, 72, 312, 38)]),
  'C03': PanelSpec(top: 1942, height: 590, bg: 'assets/svg/panels/C03_bg.svg', mascot: [70, 140, 386, 460], bubbles: [PanelBubble('C03_10', 486, 72, 170, 38)]),
  'C04': PanelSpec(top: 1591, height: 941, bg: 'assets/svg/panels/C04_bg.svg', mascot: [70, 140, 396, 471], bubbles: [PanelBubble('C04_10', 496, 72, 170, 38)]),
  'C06': PanelSpec(top: 1146, height: 1386, bg: 'assets/svg/panels/C06_bg.svg', mascot: [70, 496, 470, 560], bubbles: [PanelBubble('C06_8', 570, 72, 526, 38)]),
  'C07': PanelSpec(top: 1506, height: 1026, bg: 'assets/svg/panels/C07_bg.svg', mascot: [70, 476, 470, 560], bubbles: [PanelBubble('C07_10', 570, 72, 506, 38)]),
  'C08': PanelSpec(top: 1319, height: 1213, bg: 'assets/svg/panels/C08_bg.svg', mascot: [70, 663, 470, 560], bubbles: [PanelBubble('C08_8', 570, 72, 693, 38)]),
  'C09': PanelSpec(top: 1742, height: 790, bg: 'assets/svg/panels/C09_bg.svg', mascot: [70, 240, 470, 560], bubbles: [PanelBubble('C09_9', 570, 72, 270, 38)]),
  'C10': PanelSpec(top: 1499, height: 1033, bg: 'assets/svg/panels/C10_bg.svg', mascot: [70, 143, 470, 560], bubbles: [PanelBubble('C10_10', 570, 72, 173, 38)]),
  'C11': PanelSpec(top: 1579, height: 953, bg: 'assets/svg/panels/C11_bg.svg', mascot: [70, 403, 470, 560], bubbles: [PanelBubble('C11_9', 570, 72, 433, 38)]),
  'C12': PanelSpec(top: 1499, height: 1033, bg: 'assets/svg/panels/C12_bg.svg', mascot: [70, 143, 470, 560], bubbles: [PanelBubble('C12_10', 570, 72, 173, 38)]),
  'C13': PanelSpec(top: 1780, height: 752, bg: 'assets/svg/panels/C13_bg.svg', mascot: [70, 202, 470, 560], bubbles: [PanelBubble('C13_14', 570, 72, 232, 38)]),
  'C14': PanelSpec(top: 1576, height: 956, bg: 'assets/svg/panels/C14_bg.svg', mascot: [70, 140, 408, 486], bubbles: [PanelBubble('C14_13', 508, 72, 170, 38)]),
  'C15': PanelSpec(top: 1466, height: 1066, bg: 'assets/svg/panels/C15_bg.svg', mascot: [70, 516, 470, 560], bubbles: [PanelBubble('C15_10', 570, 72, 546, 38)]),
  'C16': PanelSpec(top: 1100, height: 1432, bg: 'assets/svg/panels/C16_bg.svg', mascot: [70, 542, 470, 560], bubbles: [PanelBubble('C16_8', 570, 72, 572, 38)]),
  'C17': PanelSpec(top: 1453, height: 1079, bg: 'assets/svg/panels/C17_bg.svg', mascot: [70, 189, 470, 560], bubbles: [PanelBubble('C17_10', 570, 72, 219, 38)]),
  'C18': PanelSpec(top: 1366, height: 1166, bg: 'assets/svg/panels/C18_bg.svg', mascot: [70, 276, 470, 560], bubbles: [PanelBubble('C18_10', 570, 72, 306, 38)]),
  'C19': PanelSpec(top: 1550, height: 982, bg: 'assets/svg/panels/C19_bg.svg', mascot: [70, 432, 470, 560], bubbles: [PanelBubble('C19_17', 570, 72, 462, 38)]),
  'C20': PanelSpec(top: 1708, height: 824, bg: 'assets/svg/panels/C20_bg.svg', mascot: [70, 274, 470, 560], bubbles: [PanelBubble('C20_8', 570, 72, 304, 38)]),
};
