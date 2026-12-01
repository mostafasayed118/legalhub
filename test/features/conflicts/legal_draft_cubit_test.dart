import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/conflicts/data/fake_legal_draft_gateway.dart';
import 'package:legalhub/features/conflicts/domain/legal_draft.dart';
import 'package:legalhub/features/conflicts/presentation/legal_draft_cubit.dart';

void main() {
  group('LegalDraftCubit', () {
    test('load exposes the filing and the suggestions', () async {
      final LegalDraftCubit cubit = LegalDraftCubit(FakeLegalDraftGateway());
      addTearDown(cubit.close);

      await cubit.load();

      expect(cubit.state.view, isA<ViewSuccess<LegalDraft>>());
      final LegalDraft draft =
          (cubit.state.view as ViewSuccess<LegalDraft>).data;
      expect(draft.project, 'Opposition Brief');
      expect(draft.wordCount, 142);
      expect(draft.paragraphs, hasLength(2));
      expect(draft.suggestions, hasLength(2));
    });

    test('a gateway failure yields ViewError', () async {
      final LegalDraftCubit cubit = LegalDraftCubit(_ThrowingDraftGateway());
      addTearDown(cubit.close);

      await cubit.load();

      expect(cubit.state.view, isA<ViewError<LegalDraft>>());
    });
  });
}

class _ThrowingDraftGateway implements LegalDraftGateway {
  @override
  Future<LegalDraft> load() async => throw Exception('provider down');
}
