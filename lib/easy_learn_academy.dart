import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';



class EasyLearnAcademy extends StatefulWidget {
  const EasyLearnAcademy({super.key});

  @override
  State<EasyLearnAcademy> createState() => _EasyLearnAcademyState();
}

class _EasyLearnAcademyState extends State<EasyLearnAcademy> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      // ========= BOTTOM NAVIGATION BAR ============
bottomNavigationBar: BottomNavigationBar(
  currentIndex: currentIndex,

  onTap: (index) {
    setState(() {
      currentIndex = index;
    });

    if (index == 0) {
      OpenUrl.launch(context, "https://www.facebook.com/EasyLearnAca");
    } else if (index == 1) {
      OpenUrl.launch(context, "https://www.instagram.com/easylearn__aca/");
    } else if (index == 2) {
      OpenUrl.launch(context, "https://www.linkedin.com/company/easylearn-academy/");
    }
  },

  backgroundColor: Colors.black, // moved from Container
  elevation: 0,

  items: [
    BottomNavigationBarItem(
      icon: Image.asset('assets/icons/facebook1.png', width: 40, height: 40),
      label: "",
    ),
    BottomNavigationBarItem(
      icon: Image.asset('assets/icons/instagram1.png', width: 40, height: 40),
      label: "",
    ),
    BottomNavigationBarItem(
      icon: Image.asset('assets/icons/linkedin1.png', width: 40, height: 40),
      label: "",
    ),
  ],
),


      // ========== MAIN CONTENT =================
      body: Container(
        color: Colors.black,
        child: Column(
          children: [
            Stack(
              children: [
                SizedBox(
                  height: kToolbarHeight,
                  child: AppBar(
                    backgroundColor: Colors.black,
                    elevation: 0,
                    title: Center(child: Text('Easy Learn Academy')),
                    titleTextStyle: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                // ------ Image ABOVE AppBar ------
                Positioned(
                  top: 0,
                  left: 0,
                  child: SizedBox(
                    height: kToolbarHeight,
                    child: Image(
                      image: AssetImage('assets/images/easy learn.jpeg'),
                    ),
                  ),
                ),
              ],
            ),

            // ========== MAIN CONTAINER ===========
            Container(
              height: 500, 
              decoration: BoxDecoration(
                color: Color.fromARGB(255, 101, 214, 218),
                borderRadius: BorderRadius.circular(20),
              ),
              margin: EdgeInsets.all(20),
              padding: EdgeInsets.all(10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image(
                        image: AssetImage('assets/images/flutter.png'),
                        height: 240,
                        width: 290,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Text(
                    'What is Flutter?',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'Flutter is a UI framework created by Google that allows you to build mobile, web, and desktop apps using a single codebase. It uses the Dart programming language and renders everything with its own high-performance engine. Flutter is known for its beautiful UI, fast development (Hot Reload), and native-like performance on all platforms.',
                    style: TextStyle(
                      fontSize: 14,
                      color: Color.fromARGB(255, 158, 158, 158),
                      backgroundColor: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}


class OpenUrl {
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
  late WebViewController controller;
  double progress = 0;

  @override
  void initState() {
    super.initState();

    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (value) {
            setState(() => progress = value / 100);
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.url));
  }

  Future<void> reloadPage() async {
    await controller.reload();
  }

  Future<void> goBack() async {
    if (await controller.canGoBack()) {
      controller.goBack();
    }
  }

  Future<void> goForward() async {
    if (await controller.canGoForward()) {
      controller.goForward();
    }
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
        actions: [
          IconButton(
            icon: Icon(Icons.arrow_back),
            onPressed: goBack,
          ),
          IconButton(
            icon: Icon(Icons.arrow_forward),
            onPressed: goForward,
          ),
          IconButton(
            icon: Icon(Icons.refresh),
            onPressed: reloadPage,
          ),
        ],
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(3),
          child: progress < 1.0
              ? LinearProgressIndicator(
                  value: progress,
                  color: Colors.blue,
                  backgroundColor: Colors.grey[800],
                )
              : SizedBox(),
        ),
      ),

      body: RefreshIndicator(
        onRefresh: reloadPage,
        child: WebViewWidget(controller: controller),
      ),
    );
  }
}
