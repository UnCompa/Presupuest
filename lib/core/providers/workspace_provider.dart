import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:presupuest/core/db/models/workspace.dart';

class ActiveWorkspaceNotifier extends Notifier<Workspace?> {
  @override
  Workspace? build() {
    // Starts as null, meaning Onboarding.
    return null;
  }

  void setWorkspace(Workspace? workspace) {
    state = workspace;
  }

  void logout() {
    if (state != null) {
      final updated = Workspace(state!.id)
        ..name = state!.name
        ..type = state!.type
        ..baseUrl = state!.baseUrl
        ..token = null
        ..isActive = state!.isActive;
      state = updated;
    }
  }

  void setToken(String token) {
    if (state != null) {
      final updated = Workspace(state!.id)
        ..name = state!.name
        ..type = state!.type
        ..baseUrl = state!.baseUrl
        ..token = token
        ..isActive = state!.isActive;
      state = updated;
    }
  }
}

final activeWorkspaceProvider =
    NotifierProvider<ActiveWorkspaceNotifier, Workspace?>(() {
      return ActiveWorkspaceNotifier();
    });
