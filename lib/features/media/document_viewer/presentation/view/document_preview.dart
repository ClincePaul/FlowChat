import 'package:flowchat/core/services/sound/app_sound_service.dart';
import 'package:flowchat/features/media/document_viewer/presentation/widgets/body/doc_empty_state.dart';
import 'package:flowchat/features/media/document_viewer/presentation/widgets/body/doc_view.dart';
import 'package:flowchat/features/media/document_viewer/presentation/widgets/header/doc_preview_appbar.dart';
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_padding.dart';
import 'package:flutter/material.dart';
import 'package:pdfrx/pdfrx.dart';

class DocumentPreview extends StatefulWidget {
  final String fileName;
  final String filePath;
  final bool isFromCollection;

  const DocumentPreview({
    super.key,
    required this.fileName,
    required this.filePath,
    required this.isFromCollection,
  });

  @override
  State<DocumentPreview> createState() => _DocumentPreviewState();
}

class _DocumentPreviewState extends State<DocumentPreview> {
  final PdfViewerController _pdfController = PdfViewerController();

  bool _showBars = true;

  bool get isPdf => widget.fileName.toLowerCase().endsWith('.pdf');
  String? currentDocFilePath;

   @override
  void initState() {
    super.initState();
    currentDocFilePath = widget.filePath;
  }



  @override
  Widget build(BuildContext context) {
    final cardColor = AppThemeColors.cardColor(context);

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        _handleBack();
      },
      child: Scaffold(
        backgroundColor: cardColor,
        body: Stack(
          children: [
            // PDF / empty state fills the whole screen
            Positioned.fill(
              child: isPdf
                  ? documentViewer(
                      cardColor: cardColor,
                      filePath:  currentDocFilePath ?? '',
                      onPdfTap: () {
                        setState(() => _showBars = !_showBars);
                      },
                      pdfController: _pdfController,
                    )
                  : docEmptyState(context,  currentDocFilePath),
            ),

            // Animated AppBar
            AnimatedPositioned(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeInOut,
              top: _showBars
                  ? 0
                  : -(kToolbarHeight + MediaQuery.of(context).padding.top),
              left: 0,
              right: 0,
              child: DocPreviewAppbar(
                bgColor: cardColor.withValues(alpha: 0.8),
                fileName: widget.fileName,
                filepath: currentDocFilePath,
                onBack: _handleBack,
                onDeleteClicked: () {
                  AppSoundService.play(AppSound.delete);
                  setState(() {
                    currentDocFilePath = null;
                  });
                  _handleBack();
                },
                isPdfAvailable: isPdf,
              ),
            ),

            // Animated Bottom bar
            if (widget.isFromCollection == false)
              AnimatedPositioned(
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeInOut,
                bottom: _showBars ? 0 : -150,
                left: 0,
                right: 0,
                child: Container(
                  color: cardColor,
                  padding: AppPadding.sm,
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'reply',
                      prefixIcon: const Icon(Icons.search),
                      filled: true,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(32),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  void _handleBack() {
    Navigator.pop(context,currentDocFilePath);
  }
}
