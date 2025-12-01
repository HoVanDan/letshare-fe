import 'package:flutter/material.dart';
import 'package:letshare/src/base/base_vm.dart';

class YourInterestVm extends BaseViewModel {
  final searchController = TextEditingController();

  // Available interests
  final List<Map<String, String>> allInterests = [
    {'icon': '📷', 'label': 'Photography'},
    {'icon': '🎨', 'label': 'Painting or Drawing'},
    {'icon': '✍️', 'label': 'Writing or Blogging'},
    {'icon': '🧘', 'label': 'Yoga'},
    {'icon': '🏕️', 'label': 'Camping'},
    {'icon': '💃', 'label': 'Dancing'},
    {'icon': '📹', 'label': 'Movie Buff'},
    {'icon': '📚', 'label': 'Book Lover'},
    {'icon': '🎮', 'label': 'Gaming'},
    {'icon': '🎵', 'label': 'Music Enthusiast'},
    {'icon': '🚗', 'label': 'Road Trips'},
    {'icon': '🍳', 'label': 'Baking or Cooking'},
    {'icon': '🌍', 'label': 'Learning Languages'},
    {'icon': '⚽', 'label': 'Sports Fan'},
    {'icon': '🐶', 'label': 'Pet Lover'},
    {'icon': '⛸️', 'label': 'Roller Skating'},
    {'icon': '🏸', 'label': 'Badminton'},
  ];

  // Selected interests
  final Set<String> selectedInterests = {
    'Photography',
    'Painting or Drawing',
    'Road Trips',
    'Roller Skating',
  };

  void toggleInterest(String label) {
    if (selectedInterests.contains(label)) {
      selectedInterests.remove(label);
    } else {
      selectedInterests.add(label);
    }
    notifyListeners();
  }

  bool isSelected(String label) => selectedInterests.contains(label);

  @override
  void onInit() {
    // Initialize profile page
  }
}
