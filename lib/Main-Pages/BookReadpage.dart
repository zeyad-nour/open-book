// file: book_reader_page.dart

import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class BookReaderPage extends StatelessWidget {
  final String bookUrl;
  final String bookTitle;

  const BookReaderPage({
    super.key,
    required this.bookUrl,
    required this.bookTitle,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(bookTitle)),
      body: WebViewWidget(
        controller: WebViewController()..loadRequest(Uri.parse(bookUrl)),
      ),
    );
  }
}
