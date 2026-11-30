import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/core/practice_area.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/matters/domain/matter.dart';
import 'package:legalhub/features/matters/presentation/matter_state.dart';

void main() {
  Matter matter(String id, MatterStatus status) => Matter(
    id: id,
    title: 'Demo $id',
    practiceArea: PracticeArea.civil,
    status: status,
    assignedAttorneyName: 'Attorney',
    createdAt: DateTime.utc(2026, 1, 1),
  );

  group('MatterState.visibleMatters (RED 7f)', () {
    test('repeated access returns the same cached projection', () {
      final MatterState state = MatterState(
        matters: ViewSuccess<List<Matter>>(<Matter>[
          matter('open', MatterStatus.open),
          matter('closed', MatterStatus.closed),
        ]),
        status: MatterStatus.open,
      );

      final List<Matter> first = state.visibleMatters;
      final List<Matter> second = state.visibleMatters;

      expect(identical(first, second), isTrue);
      expect(first.map((Matter m) => m.id), <String>['open']);
    });

    test('the unfiltered projection is the loaded list itself', () {
      final List<Matter> loaded = <Matter>[matter('a', MatterStatus.open)];
      final MatterState state = MatterState(
        matters: ViewSuccess<List<Matter>>(loaded),
      );

      expect(identical(state.visibleMatters, loaded), isTrue);
    });
  });
}
