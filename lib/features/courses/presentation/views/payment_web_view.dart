import 'package:app_vcr/features/courses/presentation/providers/course_purchased_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:webview_flutter/webview_flutter.dart';

class PaymentWebView extends ConsumerStatefulWidget {
  final String paymentUrl;

  const PaymentWebView({Key? key, required this.paymentUrl}) : super(key: key);

  @override
  _PaymentWebViewState createState() => _PaymentWebViewState();
}

class _PaymentWebViewState extends ConsumerState<PaymentWebView> {
  bool isLoading = true;
  late WebViewController controller;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller = WebViewController()
    ..setJavaScriptMode(JavaScriptMode.unrestricted)
  ..setNavigationDelegate(
    NavigationDelegate(
      onProgress: (int progress) {
        // Update loading bar.
      },
      onPageStarted: (String url) {
        setState(() {
          isLoading = true;
        });
      },
      onPageFinished: (String url) {
        setState(() {
          isLoading = false;
        });
      },
      onHttpError: (HttpResponseError error) {},
      onWebResourceError: (WebResourceError error) {},
      onNavigationRequest: (NavigationRequest request) {
        if (request.url.startsWith('https://vcr.promolider.info/suscription-user')) {
          ref
                    .read(coursePurchasedProvider.notifier)
                    .getPurchasedCourses();
                Navigator.of(context).pop();
                context.push("/mi-aprendizaje");
          return NavigationDecision.prevent;
        }
        return NavigationDecision.navigate;
      },
    ),
  )
  ..loadRequest(Uri.parse(widget.paymentUrl));
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: <Widget>[
          //  WebViewWidget(
          //   initialUrl: widget.paymentUrl,
          //   javascriptMode: JavascriptMode.unrestricted,
          //   onPageStarted: (String url) {
          //     setState(() {
          //       isLoading = true;
          //     });
          //   },
          //   onPageFinished: (String url) {
          //     setState(() {
          //       isLoading = false;
          //     });
          //   },
          //   navigationDelegate: (NavigationRequest request) {
          //     if (request.url
          //         .startsWith("https://vcr.promolider.org/suscription-user")) {
          //       ref
          //           .read(coursePurchasedProvider.notifier)
          //           .getPurchasedCourses();
          //       Navigator.of(context).pop();
          //       context.push("/mi-aprendizaje");
          //       return NavigationDecision.prevent;
          //     }
          //     return NavigationDecision.navigate;
          //   },
          // ),
          WebViewWidget(controller: controller),
          isLoading
              ? const Center(
                  child: CircularProgressIndicator(),
                )
              : Container(),
        ],
      ),
    );
  }
}
