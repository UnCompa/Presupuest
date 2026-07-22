import 'package:isar_plus/isar_plus.dart';

part 'workspace.g.dart';

enum WorkspaceType { local, selfHosted, remote }

@collection
class Workspace {
  Workspace(this.id);

  final int id;

  late String name;

  late int typeIndex;

  String? baseUrl;
  String? token;

  bool isActive = false;

  @ignore
  WorkspaceType get type {
    if (typeIndex >= 0 && typeIndex < WorkspaceType.values.length) {
      return WorkspaceType.values[typeIndex];
    }
    return WorkspaceType.local;
  }

  set type(WorkspaceType value) {
    typeIndex = value.index;
  }
}
