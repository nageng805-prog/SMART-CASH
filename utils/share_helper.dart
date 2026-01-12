import 'package:url_launcher/url_launcher.dart';

class ShareHelper {
  static Future sendWhatsapp(String text) async {
    final url = Uri.parse("https://wa.me/?text=${Uri.encodeComponent(text)}");
    await launchUrl(url, mode: LaunchMode.externalApplication);
  }

  static Future sendEmail(String text) async {
    final url = Uri.parse("mailto:?subject=Laporan SmartCash&body=${Uri.encodeComponent(text)}");
    await launchUrl(url);
  }
}
