import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:webview_flutter/webview_flutter.dart';

void main() => runApp(const MaterialApp(
    title: 'SplotMate', debugShowCheckedModeBanner: false, home: Home()));

class Home extends StatefulWidget {
  const Home({super.key});
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  late final WebViewController web;
  bool loading = true;
  bool failed = false;

  @override
  void initState() {
    super.initState();
    web = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..addJavaScriptChannel('SplotApp',
          onMessageReceived: (m) =>
              Clipboard.setData(ClipboardData(text: m.message)))
      ..setNavigationDelegate(NavigationDelegate(
        onPageFinished: (_) => setState(() => loading = false),
        onWebResourceError: (e) {
          if (e.isForMainFrame ?? false) setState(() => failed = true);
        },
        onNavigationRequest: (r) => r.url.startsWith('file:')
            ? NavigationDecision.navigate
            : NavigationDecision.prevent,
      ))
      ..loadFlutterAsset('assets/index.html');
