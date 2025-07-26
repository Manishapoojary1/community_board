import '../models/group_model.dart';

class GroupService {
  final List<Group> _groups = [];

  Stream<List<Group>> getGroups() async* {
    yield _groups;
  }

  Future<void> addGroup(Group group) async {
    _groups.add(group);
  }
}
