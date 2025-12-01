import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

class Utilities {
  Utilities._();

  // Url Launcher
  static launchURL(
    Uri url, {
    LaunchMode mode = LaunchMode.platformDefault,
    Function()? onLaunchFail,
  }) async {
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: mode);
    } else {
      if (onLaunchFail != null) {
        onLaunchFail.call();
      }
      throw 'Could not launch $url';
    }
  }

  // fromJson date
  static DateTime? fromJsonDate(String? date) {
    if (date == null) return null;
    return DateTime.tryParse(date);
  }

  // toJson date
  static String? toJsonDate(DateTime? date) {
    if (date == null) return null;
    return DateFormat('yyyy-MM-ddTHH:mm:ssZZZ').format(date);
  }
}
