import 'package:flowchat/features/media/image_viewer/presentation/widgets/img_preview_appbar.dart';
import 'package:flutter/material.dart';

class CollectionVideosScreen extends StatefulWidget {
  const CollectionVideosScreen({super.key});

  @override
  State<CollectionVideosScreen> createState() => _CollectionVideosScreenState();
}

class _CollectionVideosScreenState extends State<CollectionVideosScreen> {
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: ImgPreviewAppbar(),
      body: SingleChildScrollView(child: Column(children: [
            
          ],
        )),
    );
  }
}
