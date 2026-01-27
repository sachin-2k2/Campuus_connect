import 'package:flutter/material.dart';
import 'package:flutter_cached_pdfview/flutter_cached_pdfview.dart';

class PDFViewerPage extends StatelessWidget {
  final String pdfUrl;
  const PDFViewerPage({super.key, required this.pdfUrl});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Your Bill PDF"),
        backgroundColor: Color.fromARGB(255, 70, 136, 190),
      ),
      body: PDF(
        swipeHorizontal: true,
        pageFling: true,
      ).fromUrl(
        pdfUrl,
        placeholder: (progress) =>
            Center(child: Text("$progress% loading...", style: TextStyle(fontSize: 20))),
        errorWidget: (error) =>
            Center(child: Text("❌ Failed to load PDF\n$error")),
      ),
    );
  }
}
