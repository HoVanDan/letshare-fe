import 'package:letshare/src/base/base_vm.dart';

enum LayoutType {
  grid3x2, // 3 columns, 2 rows (6 items)
  largeTop, // 1 large top, 4 small bottom right
  grid4_2, // 4 columns, 2 rows (8 items)
  grid4_2_1x2, // 4 columns, 2 rows with 1x2 cell
}

class LayoutPattern {
  final LayoutType type;
  final List<LayoutCell> cells;

  LayoutPattern({required this.type, required this.cells});
}

class LayoutCell {
  final int rowSpan;
  final int colSpan;

  LayoutCell({this.rowSpan = 1, this.colSpan = 1});
}

class ChooseLayoutVm extends BaseViewModel {
  LayoutType? selectedLayout;

  List<LayoutPattern> get layoutPatterns => [
    // Pattern 1: Grid 3x2 (6 items)
    LayoutPattern(
      type: LayoutType.grid3x2,
      cells: List.generate(6, (_) => LayoutCell()),
    ),
    // Pattern 2: Large left + 4 small right
    LayoutPattern(
      type: LayoutType.largeTop,
      cells: [
        LayoutCell(rowSpan: 2, colSpan: 2),
        LayoutCell(),
        LayoutCell(),
        LayoutCell(),
        LayoutCell(),
      ],
    ),
    // Pattern 3: Grid 2x3 (6 items)
    LayoutPattern(
      type: LayoutType.grid4_2,
      cells: List.generate(6, (_) => LayoutCell()),
    ),
    // Pattern 4: 2 large top, 2 small bottom right
    LayoutPattern(
      type: LayoutType.grid4_2_1x2,
      cells: [
        LayoutCell(colSpan: 2),
        LayoutCell(colSpan: 2),
        LayoutCell(colSpan: 2),
        LayoutCell(),
        LayoutCell(),
      ],
    ),
  ];

  @override
  void onInit() {
    // Initialize choose layout page
  }

  void selectLayout(LayoutType layout) {
    selectedLayout = layout;
    notifyListeners();
  }
}
