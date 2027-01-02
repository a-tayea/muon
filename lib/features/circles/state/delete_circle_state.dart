import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:muon/di/providers.dart';
import 'package:muon/domain/failures.dart';
import 'package:muon/domain/interfaces/circle_repository.dart';

/// Why the circle is still there.
enum DeleteCircleError { offline, tooManyTries, notDeleted }

class DeleteCircleState {
  const DeleteCircleState({this.target, this.busy = false, this.error});

  /// The circle the user picked for what this one holds.
  final String? target;

  /// While the circle is being deleted.
  final bool busy;
  final DeleteCircleError? error;
}

class DeleteCircleNotifier extends Notifier<DeleteCircleState> {
  DeleteCircleNotifier(this.circleId);

  final String circleId;

  @override
  DeleteCircleState build() => const DeleteCircleState();

  void pick(String target) {
    if (!state.busy) {
      state = DeleteCircleState(target: target);
    }
  }

  /// Deletes the circle, moving what it holds to [moveTo]. Returns true when it
  /// is gone.
  Future<bool> delete({String? moveTo}) async {
    if (state.busy) {
      return false;
    }
    final target = state.target;
    state = DeleteCircleState(target: target, busy: true);
    final error = await _delete(moveTo);
    if (!ref.mounted) {
      return false;
    }
    // Stays busy after success, until the screen is left.
    state = DeleteCircleState(
      target: target,
      busy: error == null,
      error: error,
    );
    return error == null;
  }

  Future<DeleteCircleError?> _delete(String? moveTo) async {
    try {
      final delete = ref.read(deleteCircleProvider);
      final result = await delete(circleId, moveTo: moveTo);
      return result == DeleteCircleResult.deleted
          ? null
          : DeleteCircleError.notDeleted;
    } on Offline {
      return DeleteCircleError.offline;
    } on RateLimited {
      return DeleteCircleError.tooManyTries;
    } catch (_) {
      // Never log the error. It could name a circle.
      return DeleteCircleError.notDeleted;
    }
  }
}

final deleteCircleNotifierProvider = NotifierProvider.autoDispose
    .family<DeleteCircleNotifier, DeleteCircleState, String>(
      DeleteCircleNotifier.new,
    );
