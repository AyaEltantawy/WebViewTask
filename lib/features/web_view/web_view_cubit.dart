import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'web_view_state.dart';

class WebViewCubit extends Cubit<WebViewState> {
  late final WebViewController controller;

  WebViewCubit() : super(WebViewInitial()) {
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(Uri.parse("https://futuresolutionsdev.com/"));
  }
}
