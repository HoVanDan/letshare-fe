// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'app_router.dart';

/// generated route for
/// [ChangePasswordPage]
class ChangePasswordRoute extends PageRouteInfo<ChangePasswordRouteArgs> {
  ChangePasswordRoute({Key? key, List<PageRouteInfo>? children})
    : super(
        ChangePasswordRoute.name,
        args: ChangePasswordRouteArgs(key: key),
        initialChildren: children,
      );

  static const String name = 'ChangePasswordRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ChangePasswordRouteArgs>(
        orElse: () => const ChangePasswordRouteArgs(),
      );
      return ChangePasswordPage(key: args.key);
    },
  );
}

class ChangePasswordRouteArgs {
  const ChangePasswordRouteArgs({this.key});

  final Key? key;

  @override
  String toString() {
    return 'ChangePasswordRouteArgs{key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ChangePasswordRouteArgs) return false;
    return key == other.key;
  }

  @override
  int get hashCode => key.hashCode;
}

/// generated route for
/// [ChatPage]
class ChatRoute extends PageRouteInfo<ChatRouteArgs> {
  ChatRoute({
    Key? key,
    required String chatId,
    String chatTitle = 'Green Hearts Communi...',
    String? chatAvatar,
    List<PageRouteInfo>? children,
  }) : super(
         ChatRoute.name,
         args: ChatRouteArgs(
           key: key,
           chatId: chatId,
           chatTitle: chatTitle,
           chatAvatar: chatAvatar,
         ),
         rawPathParams: {'chatId': chatId, 'title': chatTitle},
         initialChildren: children,
       );

  static const String name = 'ChatRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<ChatRouteArgs>(
        orElse:
            () => ChatRouteArgs(
              chatId: pathParams.getString('chatId'),
              chatTitle: pathParams.getString(
                'title',
                'Green Hearts Communi...',
              ),
            ),
      );
      return ChatPage(
        key: args.key,
        chatId: args.chatId,
        chatTitle: args.chatTitle,
        chatAvatar: args.chatAvatar,
      );
    },
  );
}

class ChatRouteArgs {
  const ChatRouteArgs({
    this.key,
    required this.chatId,
    this.chatTitle = 'Green Hearts Communi...',
    this.chatAvatar,
  });

  final Key? key;

  final String chatId;

  final String chatTitle;

  final String? chatAvatar;

  @override
  String toString() {
    return 'ChatRouteArgs{key: $key, chatId: $chatId, chatTitle: $chatTitle, chatAvatar: $chatAvatar}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ChatRouteArgs) return false;
    return key == other.key &&
        chatId == other.chatId &&
        chatTitle == other.chatTitle &&
        chatAvatar == other.chatAvatar;
  }

  @override
  int get hashCode =>
      key.hashCode ^ chatId.hashCode ^ chatTitle.hashCode ^ chatAvatar.hashCode;
}

/// generated route for
/// [ChatSettingPage]
class ChatSettingRoute extends PageRouteInfo<ChatSettingRouteArgs> {
  ChatSettingRoute({
    Key? key,
    required String chatId,
    String chatTitle = '',
    String? chatAvatar,
    List<PageRouteInfo>? children,
  }) : super(
         ChatSettingRoute.name,
         args: ChatSettingRouteArgs(
           key: key,
           chatId: chatId,
           chatTitle: chatTitle,
           chatAvatar: chatAvatar,
         ),
         rawPathParams: {'chatId': chatId, 'title': chatTitle},
         initialChildren: children,
       );

  static const String name = 'ChatSettingRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<ChatSettingRouteArgs>(
        orElse:
            () => ChatSettingRouteArgs(
              chatId: pathParams.getString('chatId'),
              chatTitle: pathParams.getString('title', ''),
            ),
      );
      return ChatSettingPage(
        key: args.key,
        chatId: args.chatId,
        chatTitle: args.chatTitle,
        chatAvatar: args.chatAvatar,
      );
    },
  );
}

class ChatSettingRouteArgs {
  const ChatSettingRouteArgs({
    this.key,
    required this.chatId,
    this.chatTitle = '',
    this.chatAvatar,
  });

  final Key? key;

  final String chatId;

  final String chatTitle;

  final String? chatAvatar;

  @override
  String toString() {
    return 'ChatSettingRouteArgs{key: $key, chatId: $chatId, chatTitle: $chatTitle, chatAvatar: $chatAvatar}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ChatSettingRouteArgs) return false;
    return key == other.key &&
        chatId == other.chatId &&
        chatTitle == other.chatTitle &&
        chatAvatar == other.chatAvatar;
  }

  @override
  int get hashCode =>
      key.hashCode ^ chatId.hashCode ^ chatTitle.hashCode ^ chatAvatar.hashCode;
}

/// generated route for
/// [ChooseLayoutPage]
class ChooseLayoutRoute extends PageRouteInfo<ChooseLayoutRouteArgs> {
  ChooseLayoutRoute({
    Key? key,
    LayoutType? initialLayout,
    dynamic Function(LayoutType)? onSave,
    List<PageRouteInfo>? children,
  }) : super(
         ChooseLayoutRoute.name,
         args: ChooseLayoutRouteArgs(
           key: key,
           initialLayout: initialLayout,
           onSave: onSave,
         ),
         initialChildren: children,
       );

  static const String name = 'ChooseLayoutRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ChooseLayoutRouteArgs>(
        orElse: () => const ChooseLayoutRouteArgs(),
      );
      return ChooseLayoutPage(
        key: args.key,
        initialLayout: args.initialLayout,
        onSave: args.onSave,
      );
    },
  );
}

class ChooseLayoutRouteArgs {
  const ChooseLayoutRouteArgs({this.key, this.initialLayout, this.onSave});

  final Key? key;

  final LayoutType? initialLayout;

  final dynamic Function(LayoutType)? onSave;

  @override
  String toString() {
    return 'ChooseLayoutRouteArgs{key: $key, initialLayout: $initialLayout, onSave: $onSave}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ChooseLayoutRouteArgs) return false;
    return key == other.key && initialLayout == other.initialLayout;
  }

  @override
  int get hashCode => key.hashCode ^ initialLayout.hashCode;
}

/// generated route for
/// [CreateProjectPage]
class CreateProjectRoute extends PageRouteInfo<CreateProjectRouteArgs> {
  CreateProjectRoute({Key? key, List<PageRouteInfo>? children})
    : super(
        CreateProjectRoute.name,
        args: CreateProjectRouteArgs(key: key),
        initialChildren: children,
      );

  static const String name = 'CreateProjectRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<CreateProjectRouteArgs>(
        orElse: () => const CreateProjectRouteArgs(),
      );
      return CreateProjectPage(key: args.key);
    },
  );
}

class CreateProjectRouteArgs {
  const CreateProjectRouteArgs({this.key});

  final Key? key;

  @override
  String toString() {
    return 'CreateProjectRouteArgs{key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! CreateProjectRouteArgs) return false;
    return key == other.key;
  }

  @override
  int get hashCode => key.hashCode;
}

/// generated route for
/// [DiscoveryPage]
class DiscoveryRoute extends PageRouteInfo<DiscoveryRouteArgs> {
  DiscoveryRoute({Key? key, List<PageRouteInfo>? children})
    : super(
        DiscoveryRoute.name,
        args: DiscoveryRouteArgs(key: key),
        initialChildren: children,
      );

  static const String name = 'DiscoveryRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<DiscoveryRouteArgs>(
        orElse: () => const DiscoveryRouteArgs(),
      );
      return DiscoveryPage(key: args.key);
    },
  );
}

class DiscoveryRouteArgs {
  const DiscoveryRouteArgs({this.key});

  final Key? key;

  @override
  String toString() {
    return 'DiscoveryRouteArgs{key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! DiscoveryRouteArgs) return false;
    return key == other.key;
  }

  @override
  int get hashCode => key.hashCode;
}

/// generated route for
/// [DiscoveryProjectPage]
class DiscoveryProjectRoute extends PageRouteInfo<DiscoveryProjectRouteArgs> {
  DiscoveryProjectRoute({Key? key, List<PageRouteInfo>? children})
    : super(
        DiscoveryProjectRoute.name,
        args: DiscoveryProjectRouteArgs(key: key),
        initialChildren: children,
      );

  static const String name = 'DiscoveryProjectRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<DiscoveryProjectRouteArgs>(
        orElse: () => const DiscoveryProjectRouteArgs(),
      );
      return DiscoveryProjectPage(key: args.key);
    },
  );
}

class DiscoveryProjectRouteArgs {
  const DiscoveryProjectRouteArgs({this.key});

  final Key? key;

  @override
  String toString() {
    return 'DiscoveryProjectRouteArgs{key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! DiscoveryProjectRouteArgs) return false;
    return key == other.key;
  }

  @override
  int get hashCode => key.hashCode;
}

/// generated route for
/// [ForgotPassword01Page]
class ForgotPassword01Route extends PageRouteInfo<ForgotPassword01RouteArgs> {
  ForgotPassword01Route({Key? key, List<PageRouteInfo>? children})
    : super(
        ForgotPassword01Route.name,
        args: ForgotPassword01RouteArgs(key: key),
        initialChildren: children,
      );

  static const String name = 'ForgotPassword01Route';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ForgotPassword01RouteArgs>(
        orElse: () => const ForgotPassword01RouteArgs(),
      );
      return ForgotPassword01Page(key: args.key);
    },
  );
}

class ForgotPassword01RouteArgs {
  const ForgotPassword01RouteArgs({this.key});

  final Key? key;

  @override
  String toString() {
    return 'ForgotPassword01RouteArgs{key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ForgotPassword01RouteArgs) return false;
    return key == other.key;
  }

  @override
  int get hashCode => key.hashCode;
}

/// generated route for
/// [GroupMemberPage]
class GroupMemberRoute extends PageRouteInfo<GroupMemberRouteArgs> {
  GroupMemberRoute({Key? key, List<PageRouteInfo>? children})
    : super(
        GroupMemberRoute.name,
        args: GroupMemberRouteArgs(key: key),
        initialChildren: children,
      );

  static const String name = 'GroupMemberRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<GroupMemberRouteArgs>(
        orElse: () => const GroupMemberRouteArgs(),
      );
      return GroupMemberPage(key: args.key);
    },
  );
}

class GroupMemberRouteArgs {
  const GroupMemberRouteArgs({this.key});

  final Key? key;

  @override
  String toString() {
    return 'GroupMemberRouteArgs{key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! GroupMemberRouteArgs) return false;
    return key == other.key;
  }

  @override
  int get hashCode => key.hashCode;
}

/// generated route for
/// [ListChatPage]
class ListChatRoute extends PageRouteInfo<void> {
  const ListChatRoute({List<PageRouteInfo>? children})
    : super(ListChatRoute.name, initialChildren: children);

  static const String name = 'ListChatRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ListChatPage();
    },
  );
}

/// generated route for
/// [LocationPage]
class LocationRoute extends PageRouteInfo<void> {
  const LocationRoute({List<PageRouteInfo>? children})
    : super(LocationRoute.name, initialChildren: children);

  static const String name = 'LocationRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const LocationPage();
    },
  );
}

/// generated route for
/// [MainPage]
class MainRoute extends PageRouteInfo<MainRouteArgs> {
  MainRoute({Key? key, List<PageRouteInfo>? children})
    : super(
        MainRoute.name,
        args: MainRouteArgs(key: key),
        initialChildren: children,
      );

  static const String name = 'MainRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<MainRouteArgs>(
        orElse: () => const MainRouteArgs(),
      );
      return MainPage(key: args.key);
    },
  );
}

class MainRouteArgs {
  const MainRouteArgs({this.key});

  final Key? key;

  @override
  String toString() {
    return 'MainRouteArgs{key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! MainRouteArgs) return false;
    return key == other.key;
  }

  @override
  int get hashCode => key.hashCode;
}

/// generated route for
/// [NotificationPage]
class NotificationRoute extends PageRouteInfo<NotificationRouteArgs> {
  NotificationRoute({
    Key? key,
    dynamic Function()? onTap,
    List<PageRouteInfo>? children,
  }) : super(
         NotificationRoute.name,
         args: NotificationRouteArgs(key: key, onTap: onTap),
         initialChildren: children,
       );

  static const String name = 'NotificationRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<NotificationRouteArgs>(
        orElse: () => const NotificationRouteArgs(),
      );
      return NotificationPage(key: args.key, onTap: args.onTap);
    },
  );
}

class NotificationRouteArgs {
  const NotificationRouteArgs({this.key, this.onTap});

  final Key? key;

  final dynamic Function()? onTap;

  @override
  String toString() {
    return 'NotificationRouteArgs{key: $key, onTap: $onTap}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! NotificationRouteArgs) return false;
    return key == other.key;
  }

  @override
  int get hashCode => key.hashCode;
}

/// generated route for
/// [OtpPage]
class OtpRoute extends PageRouteInfo<OtpRouteArgs> {
  OtpRoute({Key? key, required String email, List<PageRouteInfo>? children})
    : super(
        OtpRoute.name,
        args: OtpRouteArgs(key: key, email: email),
        initialChildren: children,
      );

  static const String name = 'OtpRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<OtpRouteArgs>();
      return OtpPage(key: args.key, email: args.email);
    },
  );
}

class OtpRouteArgs {
  const OtpRouteArgs({this.key, required this.email});

  final Key? key;

  final String email;

  @override
  String toString() {
    return 'OtpRouteArgs{key: $key, email: $email}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! OtpRouteArgs) return false;
    return key == other.key && email == other.email;
  }

  @override
  int get hashCode => key.hashCode ^ email.hashCode;
}

/// generated route for
/// [ProfilePage]
class ProfileRoute extends PageRouteInfo<ProfileRouteArgs> {
  ProfileRoute({Key? key, List<PageRouteInfo>? children})
    : super(
        ProfileRoute.name,
        args: ProfileRouteArgs(key: key),
        initialChildren: children,
      );

  static const String name = 'ProfileRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ProfileRouteArgs>(
        orElse: () => const ProfileRouteArgs(),
      );
      return ProfilePage(key: args.key);
    },
  );
}

class ProfileRouteArgs {
  const ProfileRouteArgs({this.key});

  final Key? key;

  @override
  String toString() {
    return 'ProfileRouteArgs{key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ProfileRouteArgs) return false;
    return key == other.key;
  }

  @override
  int get hashCode => key.hashCode;
}

/// generated route for
/// [ReviewThemePage]
class ReviewThemeRoute extends PageRouteInfo<ReviewThemeRouteArgs> {
  ReviewThemeRoute({
    Key? key,
    required String chatId,
    required String themeType,
    List<PageRouteInfo>? children,
  }) : super(
         ReviewThemeRoute.name,
         args: ReviewThemeRouteArgs(
           key: key,
           chatId: chatId,
           themeType: themeType,
         ),
         rawPathParams: {'chatId': chatId, 'themeType': themeType},
         initialChildren: children,
       );

  static const String name = 'ReviewThemeRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<ReviewThemeRouteArgs>(
        orElse:
            () => ReviewThemeRouteArgs(
              chatId: pathParams.getString('chatId'),
              themeType: pathParams.getString('themeType'),
            ),
      );
      return ReviewThemePage(
        key: args.key,
        chatId: args.chatId,
        themeType: args.themeType,
      );
    },
  );
}

class ReviewThemeRouteArgs {
  const ReviewThemeRouteArgs({
    this.key,
    required this.chatId,
    required this.themeType,
  });

  final Key? key;

  final String chatId;

  final String themeType;

  @override
  String toString() {
    return 'ReviewThemeRouteArgs{key: $key, chatId: $chatId, themeType: $themeType}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ReviewThemeRouteArgs) return false;
    return key == other.key &&
        chatId == other.chatId &&
        themeType == other.themeType;
  }

  @override
  int get hashCode => key.hashCode ^ chatId.hashCode ^ themeType.hashCode;
}

/// generated route for
/// [SigninPage]
class SigninRoute extends PageRouteInfo<SigninRouteArgs> {
  SigninRoute({Key? key, String? email, List<PageRouteInfo>? children})
    : super(
        SigninRoute.name,
        args: SigninRouteArgs(key: key, email: email),
        initialChildren: children,
      );

  static const String name = 'SigninRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SigninRouteArgs>(
        orElse: () => const SigninRouteArgs(),
      );
      return SigninPage(key: args.key, email: args.email);
    },
  );
}

class SigninRouteArgs {
  const SigninRouteArgs({this.key, this.email});

  final Key? key;

  final String? email;

  @override
  String toString() {
    return 'SigninRouteArgs{key: $key, email: $email}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! SigninRouteArgs) return false;
    return key == other.key && email == other.email;
  }

  @override
  int get hashCode => key.hashCode ^ email.hashCode;
}

/// generated route for
/// [SignupPage]
class SignupRoute extends PageRouteInfo<SignupRouteArgs> {
  SignupRoute({Key? key, List<PageRouteInfo>? children})
    : super(
        SignupRoute.name,
        args: SignupRouteArgs(key: key),
        initialChildren: children,
      );

  static const String name = 'SignupRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SignupRouteArgs>(
        orElse: () => const SignupRouteArgs(),
      );
      return SignupPage(key: args.key);
    },
  );
}

class SignupRouteArgs {
  const SignupRouteArgs({this.key});

  final Key? key;

  @override
  String toString() {
    return 'SignupRouteArgs{key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! SignupRouteArgs) return false;
    return key == other.key;
  }

  @override
  int get hashCode => key.hashCode;
}

/// generated route for
/// [SplashPage]
class SplashRoute extends PageRouteInfo<void> {
  const SplashRoute({List<PageRouteInfo>? children})
    : super(SplashRoute.name, initialChildren: children);

  static const String name = 'SplashRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SplashPage();
    },
  );
}

/// generated route for
/// [ThemePage]
class ThemeRoute extends PageRouteInfo<ThemeRouteArgs> {
  ThemeRoute({Key? key, required String chatId, List<PageRouteInfo>? children})
    : super(
        ThemeRoute.name,
        args: ThemeRouteArgs(key: key, chatId: chatId),
        rawPathParams: {'chatId': chatId},
        initialChildren: children,
      );

  static const String name = 'ThemeRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<ThemeRouteArgs>(
        orElse: () => ThemeRouteArgs(chatId: pathParams.getString('chatId')),
      );
      return ThemePage(key: args.key, chatId: args.chatId);
    },
  );
}

class ThemeRouteArgs {
  const ThemeRouteArgs({this.key, required this.chatId});

  final Key? key;

  final String chatId;

  @override
  String toString() {
    return 'ThemeRouteArgs{key: $key, chatId: $chatId}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ThemeRouteArgs) return false;
    return key == other.key && chatId == other.chatId;
  }

  @override
  int get hashCode => key.hashCode ^ chatId.hashCode;
}

/// generated route for
/// [ViewProjectDetailPage]
class ViewProjectDetailRoute extends PageRouteInfo<ViewProjectDetailRouteArgs> {
  ViewProjectDetailRoute({
    Key? key,
    String? imageUrl,
    String? title,
    String? description,
    String? distance,
    String? members,
    int? matchPercentage,
    List<PageRouteInfo>? children,
  }) : super(
         ViewProjectDetailRoute.name,
         args: ViewProjectDetailRouteArgs(
           key: key,
           imageUrl: imageUrl,
           title: title,
           description: description,
           distance: distance,
           members: members,
           matchPercentage: matchPercentage,
         ),
         initialChildren: children,
       );

  static const String name = 'ViewProjectDetailRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ViewProjectDetailRouteArgs>(
        orElse: () => const ViewProjectDetailRouteArgs(),
      );
      return ViewProjectDetailPage(
        key: args.key,
        imageUrl: args.imageUrl,
        title: args.title,
        description: args.description,
        distance: args.distance,
        members: args.members,
        matchPercentage: args.matchPercentage,
      );
    },
  );
}

class ViewProjectDetailRouteArgs {
  const ViewProjectDetailRouteArgs({
    this.key,
    this.imageUrl,
    this.title,
    this.description,
    this.distance,
    this.members,
    this.matchPercentage,
  });

  final Key? key;

  final String? imageUrl;

  final String? title;

  final String? description;

  final String? distance;

  final String? members;

  final int? matchPercentage;

  @override
  String toString() {
    return 'ViewProjectDetailRouteArgs{key: $key, imageUrl: $imageUrl, title: $title, description: $description, distance: $distance, members: $members, matchPercentage: $matchPercentage}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ViewProjectDetailRouteArgs) return false;
    return key == other.key &&
        imageUrl == other.imageUrl &&
        title == other.title &&
        description == other.description &&
        distance == other.distance &&
        members == other.members &&
        matchPercentage == other.matchPercentage;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      imageUrl.hashCode ^
      title.hashCode ^
      description.hashCode ^
      distance.hashCode ^
      members.hashCode ^
      matchPercentage.hashCode;
}

/// generated route for
/// [YourInformationPage]
class YourInformationRoute extends PageRouteInfo<YourInformationRouteArgs> {
  YourInformationRoute({Key? key, List<PageRouteInfo>? children})
    : super(
        YourInformationRoute.name,
        args: YourInformationRouteArgs(key: key),
        initialChildren: children,
      );

  static const String name = 'YourInformationRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<YourInformationRouteArgs>(
        orElse: () => const YourInformationRouteArgs(),
      );
      return YourInformationPage(key: args.key);
    },
  );
}

class YourInformationRouteArgs {
  const YourInformationRouteArgs({this.key});

  final Key? key;

  @override
  String toString() {
    return 'YourInformationRouteArgs{key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! YourInformationRouteArgs) return false;
    return key == other.key;
  }

  @override
  int get hashCode => key.hashCode;
}

/// generated route for
/// [YourInterestPage]
class YourInterestRoute extends PageRouteInfo<YourInterestRouteArgs> {
  YourInterestRoute({Key? key, List<PageRouteInfo>? children})
    : super(
        YourInterestRoute.name,
        args: YourInterestRouteArgs(key: key),
        initialChildren: children,
      );

  static const String name = 'YourInterestRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<YourInterestRouteArgs>(
        orElse: () => const YourInterestRouteArgs(),
      );
      return YourInterestPage(key: args.key);
    },
  );
}

class YourInterestRouteArgs {
  const YourInterestRouteArgs({this.key});

  final Key? key;

  @override
  String toString() {
    return 'YourInterestRouteArgs{key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! YourInterestRouteArgs) return false;
    return key == other.key;
  }

  @override
  int get hashCode => key.hashCode;
}
