import 'package:event_bus/event_bus.dart';
import 'package:flutter/material.dart';
import 'package:letshare/src/base/base_vm.dart';
import 'package:letshare/src/models/app_user_model.dart';
import 'package:letshare/src/models/chat_group_model.dart';
import 'package:letshare/src/services/socket/socket_service.dart';
import 'package:letshare/src/utils/locator.dart';

EventBus chatEventBus = EventBus();

class ListChatVm extends BaseViewModel {
  AppUserModel _appUser = AppUserModel();
  AppUserModel get appUser => _appUser;

  final _socketService = locator<SocketService>();

  late TabController tabController;

  int _selectedTabIndex = 0;
  int get selectedTabIndex => _selectedTabIndex;

  bool _isConnected = false;
  bool get isConnected => _isConnected;

  // Demo data - Replace with actual API calls
  final List<ChatCardData> _chatJoinedList = [];
  final List<ChatCardData> _myProjectsList = [];

  List<ChatCardData> get currentChatList =>
      _selectedTabIndex == 0 ? _chatJoinedList : _myProjectsList;

  @override
  void onInit() {
    _appUser = prefs.appUser ?? AppUserModel();
    _loadDemoData();
    _setupSocketListeners();
    _connectSocket();
    notifyListeners();

    chatEventBus.on<AppUserModel>().listen((event) {
      _appUser = event;
      notifyListeners();
    });
  }

  void _setupSocketListeners() {
    // Listen for group updates (new messages, member changes, etc.)
    _socketService.onGroupUpdated = (ChatGroupModel group) {
      // Update the corresponding chat in the list
      _updateChatGroup(group);
    };

    // Listen for connection status
    _socketService.onConnectionChanged = (bool connected) {
      _isConnected = connected;
      notifyListeners();
    };
  }

  Future<void> _connectSocket() async {
    if (!_socketService.isConnected) {
      await _socketService.connect();
    }
  }

  void _updateChatGroup(ChatGroupModel group) {
    // Update chat in the appropriate list
    final updateList = (List<ChatCardData> list) {
      final index = list.indexWhere((chat) => chat.id == group.id);
      if (index != -1) {
        // Update existing chat
        list[index] = ChatCardData(
          id: group.id ?? '',
          imageUrl: group.coverImage ?? list[index].imageUrl,
          distance: list[index].distance,
          title: group.name ?? list[index].title,
          avatars: list[index].avatars,
        );
        notifyListeners();
      }
    };

    updateList(_chatJoinedList);
    updateList(_myProjectsList);
  }

  void initTabController(TickerProvider vsync) {
    tabController = TabController(length: 2, vsync: vsync);
    tabController.addListener(_onTabChanged);
  }

  void _onTabChanged() {
    if (_selectedTabIndex != tabController.index) {
      _selectedTabIndex = tabController.index;
      notifyListeners();
    }
  }

  void _loadDemoData() {
    // Demo data for Chat joined
    _chatJoinedList.addAll([
      ChatCardData(
        id: 'chat_1',
        imageUrl: 'assets/images/action.jpg',
        distance: '2.0 km',
        title: 'Traveling & feeling nature',
        avatars: [
          'assets/images/background_onboarding.png',
          'assets/images/background_onboarding.png',
          'assets/images/action.jpg',
        ],
      ),
      ChatCardData(
        id: 'chat_2',
        imageUrl: 'assets/images/action.jpg',
        distance: '2.0 km',
        title: 'Traveling & feeling nature',
        avatars: [
          'assets/images/avatar1.jpg',
          'assets/images/avatar2.jpg',
          'assets/images/avatar3.jpg',
        ],
      ),
      ChatCardData(
        id: 'chat_3',
        imageUrl: 'assets/images/action.jpg',
        distance: '2.0 km',
        title: 'Traveling & feeling nature',
        avatars: [
          'assets/images/avatar1.jpg',
          'assets/images/avatar2.jpg',
          'assets/images/avatar3.jpg',
        ],
      ),
      ChatCardData(
        id: 'chat_4',
        imageUrl: 'assets/images/action.jpg',
        distance: '2.0 km',
        title: 'Traveling & feeling nature',
        avatars: [
          'assets/images/avatar1.jpg',
          'assets/images/avatar2.jpg',
          'assets/images/avatar3.jpg',
        ],
      ),
      ChatCardData(
        id: 'chat_5',
        imageUrl: 'assets/images/action.jpg',
        distance: '2.0 km',
        title: 'Traveling & feeling nature',
        avatars: [
          'assets/images/avatar1.jpg',
          'assets/images/avatar2.jpg',
          'assets/images/avatar3.jpg',
        ],
      ),
      ChatCardData(
        id: 'chat_6',
        imageUrl: 'assets/images/action.jpg',
        distance: '2.0 km',
        title: 'Traveling & feeling nature',
        avatars: [
          'assets/images/avatar1.jpg',
          'assets/images/avatar2.jpg',
          'assets/images/avatar3.jpg',
        ],
      ),
    ]);

    // Demo data for My projects - can be different
    _myProjectsList.addAll(_chatJoinedList);
  }

  void onSearchPressed() {
    // TODO: Implement search functionality
  }

  @override
  void dispose() {
    tabController.dispose();

    // Clear socket callbacks
    _socketService.onGroupUpdated = null;

    super.dispose();
  }
}

class ChatCardData {
  final String id; // Unique chat ID
  final String imageUrl;
  final String distance;
  final String title;
  final List<String> avatars;

  ChatCardData({
    required this.id,
    required this.imageUrl,
    required this.distance,
    required this.title,
    required this.avatars,
  });
}
