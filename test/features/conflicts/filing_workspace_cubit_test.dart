import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/conflicts/data/fake_filing_workspace_gateway.dart';
import 'package:legalhub/features/conflicts/domain/filing_workspace.dart';
import 'package:legalhub/features/conflicts/presentation/filing_workspace_cubit.dart';

void main() {
  group('FilingWorkspaceCubit', () {
    test('load exposes the attachments, checklist and score', () async {
      final FilingWorkspaceCubit cubit = FilingWorkspaceCubit(
        FakeFilingWorkspaceGateway(),
      );
      addTearDown(cubit.close);

      await cubit.load();

      expect(cubit.state.view, isA<ViewSuccess<FilingWorkspace>>());
      final FilingWorkspace filing =
          (cubit.state.view as ViewSuccess<FilingWorkspace>).data;
      expect(filing.reference, 'FIL-9921');
      expect(filing.attachments, hasLength(4));
      expect(
        filing.attachments
            .where((FilingAttachment attachment) => attachment.uploaded)
            .length,
        3,
      );
      expect(filing.checklist, hasLength(4));
      expect(filing.complianceScore, 94);
    });

    test('a gateway failure yields ViewError', () async {
      final FilingWorkspaceCubit cubit = FilingWorkspaceCubit(
        _ThrowingFilingGateway(),
      );
      addTearDown(cubit.close);

      await cubit.load();

      expect(cubit.state.view, isA<ViewError<FilingWorkspace>>());
    });
  });
}

class _ThrowingFilingGateway implements FilingWorkspaceGateway {
  @override
  Future<FilingWorkspace> load() async => throw Exception('provider down');
}
