import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class OpenWebsite {
  static void launch(BuildContext context, String url) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => WebViewScreen(url: url),
      ),
    );
  }
}

class WebViewScreen extends StatefulWidget {
  final String url;

  const WebViewScreen({super.key, required this.url});

  @override
  State<WebViewScreen> createState() => _WebViewScreenState();
}

class _WebViewScreenState extends State<WebViewScreen> {
  @override
  void initState() {
    super.initState();
    openUrl(); // يفتح الرابط مباشرة بمجرد الدخول للشاشة
  }

  Future<void> openUrl() async {
    final uri = Uri.parse(widget.url);

    await launchUrl(
      uri,
      mode: LaunchMode.externalApplication, // فتح الرابط في المتصفح
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text(
          widget.url,
          style: TextStyle(fontSize: 14),
        ),
      ),
      body: Center(
        child: Text(
          "Opening website...",
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}
