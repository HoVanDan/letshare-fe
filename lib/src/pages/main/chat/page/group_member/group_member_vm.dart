import 'package:letshare/src/base/base_vm.dart';

class GroupMemberVm extends BaseViewModel {
  // Demo data for group members
  final List<MemberData> _members = [];
  List<MemberData> get members => _members;

  @override
  void onInit() {
    _loadDemoMembers();
    notifyListeners();
  }

  void _loadDemoMembers() {
    _members.addAll([
      MemberData(
        name: 'Kienz',
        role: 'Group Admin',
        avatarUrl: 'assets/images/avatar1.jpg',
      ),
      MemberData(
        name: 'Randy Rosser',
        role: 'Member',
        avatarUrl: 'assets/images/avatar2.jpg',
      ),
      MemberData(
        name: 'Cristofer Donin',
        role: 'Member',
        avatarUrl: 'assets/images/avatar3.jpg',
      ),
      MemberData(
        name: 'Zain Vaccaro',
        role: 'Member',
        avatarUrl: 'assets/images/avatar1.jpg',
      ),
      MemberData(
        name: 'Alena Stanton',
        role: 'Member',
        avatarUrl: 'assets/images/avatar2.jpg',
      ),
      MemberData(
        name: 'Randy Bergson',
        role: 'Member',
        avatarUrl: 'assets/images/avatar3.jpg',
      ),
      MemberData(
        name: 'Leo Lipshutz',
        role: 'Member',
        avatarUrl: 'assets/images/avatar1.jpg',
      ),
      MemberData(
        name: 'Roger Saris',
        role: 'Member',
        avatarUrl: 'assets/images/avatar2.jpg',
      ),
      MemberData(
        name: 'Jocelyn Baptista',
        role: 'Member',
        avatarUrl: 'assets/images/avatar3.jpg',
      ),
    ]);
  }
}

class MemberData {
  final String name;
  final String role;
  final String? avatarUrl;

  MemberData({required this.name, required this.role, this.avatarUrl});
}
