import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:webview_flutter/webview_flutter.dart';

import 'web_view_cubit.dart';
import 'web_view_state.dart';

class WebViewPage extends StatelessWidget {
  const WebViewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => WebViewCubit(),
      child: Builder(builder: (context) => _buildPage(context)),
    );
  }

  Widget _buildPage(BuildContext context) {
    final cubit = context.read<WebViewCubit>();

    return Scaffold(
      body: BlocBuilder<WebViewCubit, WebViewState>(
        builder: (context, state) {
          return SafeArea(
            child: WebViewWidget(controller: cubit.controller),
          );
        },
      ),
    );
  }
}
