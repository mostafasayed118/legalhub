import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/core/errors/result.dart';
import 'package:legalhub/data/orgs/fake_organization_gateway.dart';
import 'package:legalhub/features/matters/data/fake_matter_gateway.dart';
import 'package:legalhub/features/tasks/domain/task_gateway.dart';
import 'package:legalhub/features/tasks/domain/task_item.dart';
import 'package:legalhub/features/tasks/presentation/task_board_cubit.dart';

class _SpyTaskGateway implements TaskBoardGateway {
  int fetches = 0;

  @override
  Future<Result<List<TaskItem>>> fetchTasks() async {
    fetches++;
    return const Success<List<TaskItem>>(<TaskItem>[]);
  }

  @override
  Future<Result<TaskItem>> createTask({
    required String matterId,
    required String title,
    String? assigneeId,
  }) async {
    return Result<TaskItem>.success(_task());
  }

  @override
  Future<Result<TaskItem>> advanceTask(String taskId, TaskStatus to) async {
    return Result<TaskItem>.success(_task());
  }

  @override
  Future<Result<TaskItem>> assignTask(String taskId, String? assigneeId) async {
    return Result<TaskItem>.success(_task());
  }

  @override
  Future<Result<TaskItem>> acknowledgeTask(String taskId) async {
    return Result<TaskItem>.success(_task());
  }
}

TaskItem _task() => TaskItem(
  id: 'task-new',
  organizationId: 'org-1',
  matterId: 'matter-1',
  title: 'Cache task',
  matterRef: 'Demo matter',
  status: TaskStatus.todo,
  dueAt: DateTime.utc(2026, 9, 30),
  assigneeId: null,
  acknowledged: false,
);

TaskBoardCubit _buildCubit(_SpyTaskGateway gateway) =>
    TaskBoardCubit(gateway, FakeMatterGateway(), FakeOrganizationGateway());

void main() {
  group('TaskBoardCubit list cache (RED — Fix 4b)', () {
    test('re-navigation serves the list from the short-TTL cache', () async {
      final _SpyTaskGateway gateway = _SpyTaskGateway();
      final TaskBoardCubit cubit = _buildCubit(gateway);
      addTearDown(cubit.close);

      await cubit.load();
      await cubit.load();

      expect(gateway.fetches, 1);
    });

    test(
      'an own write invalidates and the next re-navigation is a cache hit',
      () async {
        final _SpyTaskGateway gateway = _SpyTaskGateway();
        final TaskBoardCubit cubit = _buildCubit(gateway);
        addTearDown(cubit.close);

        await cubit.load();
        expect(gateway.fetches, 1);

        final Object? error = await cubit.createTask(
          matterId: 'matter-1',
          title: 'Cache task',
        );
        expect(error, isNull);

        await cubit.load();
        expect(gateway.fetches, 2, reason: 'the write invalidated the cache');

        await cubit.load();
        expect(
          gateway.fetches,
          2,
          reason: 'the re-navigation is now a cache hit',
        );
      },
    );
  });
}
