import 'package:flutter/foundation.dart';

class ProfileModel extends ChangeNotifier {
  String profileName = 'Bianca Lynette Garces';
  int followers = 1250;
  int following = 384;

  void updateProfile({String? name, int? newFollowers, int? newFollowing}) {
    if (name != null) profileName = name;
    if (newFollowers != null) followers = newFollowers;
    if (newFollowing != null) following = newFollowing;
    notifyListeners();
  }
}
