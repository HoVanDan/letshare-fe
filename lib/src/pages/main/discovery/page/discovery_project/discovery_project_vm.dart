import 'package:letshare/src/base/base_vm.dart';
import 'package:letshare/src/pages/main/discovery/page/discovery_project/widgets/swipeable_cards.dart';

class DiscoveryProjectVm extends BaseViewModel {
  List<ProjectCardData> _projects = [];

  List<ProjectCardData> get projects => _projects;

  @override
  void onInit() {
    _loadProjects();
  }

  void _loadProjects() {
    // Sample data - replace with actual API call
    _projects = [
      ProjectCardData(
        imageUrl: 'assets/images/background_chat.png',
        title: 'Roller skating crew in lyon',
        description:
            'We\'re a community in love with words. Let\'s share books and inspiring conversations.',
        distance: '2.0 km',
        members: '30 / 150 members',
        matchPercentage: 95,
      ),
      ProjectCardData(
        imageUrl: 'assets/images/background_chat.png',
        title: 'Photography enthusiasts',
        description:
            'Join us for weekend photo walks and learn new techniques from fellow photographers.',
        distance: '3.5 km',
        members: '45 / 100 members',
        matchPercentage: 88,
      ),
      ProjectCardData(
        imageUrl: 'assets/images/background_chat.png',
        title: 'Yoga & Meditation',
        description:
            'Find your inner peace with our morning yoga sessions and meditation practices.',
        distance: '1.2 km',
        members: '60 / 200 members',
        matchPercentage: 92,
      ),
      ProjectCardData(
        imageUrl: 'assets/images/background_chat.png',
        title: 'Tech Meetup Group',
        description:
            'Connect with tech enthusiasts, share ideas, and learn about latest technologies.',
        distance: '4.8 km',
        members: '85 / 150 members',
        matchPercentage: 78,
      ),
    ];
    notifyListeners();
  }

  void onNotificationPressed() {
    // TODO: Implement notification functionality
  }

  void onSwipe(int index, SwipeDirection direction) {
    if (direction == SwipeDirection.right) {
      // Like action
      print('Liked: ${_projects[index].title}');
    } else {
      // Dislike action
      print('Disliked: ${_projects[index].title}');
    }
  }

  void onDislike() {
    // Programmatically dislike current card
    print('Dislike button pressed');
  }

  void onLike() {
    // Programmatically like current card
    print('Like button pressed');
  }

  void onSuperLike() {
    // Programmatically super like current card
    print('Super like button pressed');
  }
}
