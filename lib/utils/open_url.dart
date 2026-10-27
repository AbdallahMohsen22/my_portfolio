import 'package:url_launcher/url_launcher.dart';

/// Opens [url] in a new browser tab on web, or the matching app on mobile.
Future<void> openUrl(String url) async {
  await launchUrl(
    Uri.parse(url),
    mode: LaunchMode.externalApplication,
    webOnlyWindowName: '_blank',
  );
}
