import 'dart:io';
import 'package:flowchat/core/constants/app_assets.dart';
import 'package:flowchat/core/widgets/states/empty_state.dart';
import 'package:flutter/material.dart';
import 'package:pdfrx/pdfrx.dart';

Widget documentViewer({
 required Color cardColor,
  required String filePath,
  required PdfViewerController pdfController,
  required VoidCallback onPdfTap,
}) {
    final file = File(filePath);

    if (!file.existsSync()) {
      return const EmptyState(
        errorimage: AppAssets.errorState,
        title: "File Not Found",
        description: "This file may be moved or deleted.",
        titleFontSize: 13.5,
      );
    }

    const double pageGap = 8; // gap between pages
    const double pagePadding = 10; // padding around the pdf

    return PdfViewer.file(
      filePath,
      controller: pdfController,
      params: PdfViewerParams(
        backgroundColor: cardColor,
        margin: pagePadding,

        // reduce the gap between pages (vertical layout)
        layoutPages: (pages, params) {
          final width = pages.fold(0.0, (w, p) => p.width > w ? p.width : w);

          final pageLayouts = <Rect>[];
          double top = params.margin;
          for (final page in pages) {
            pageLayouts.add(
              Rect.fromLTWH(
                (width - page.width) / 2 + params.margin, // center page
                top,
                page.width,
                page.height,
              ),
            );
            top += page.height + pageGap;
          }

          return PdfPageLayout(
            pageLayouts: pageLayouts,
            documentSize: Size(
              width + params.margin * 2,
              top + params.margin - pageGap,
            ),
          );
        },

        onGeneralTap: (context, controller, details) {
          if (details.type == PdfViewerGeneralTapType.tap) {
          onPdfTap.call();
            return true;
          }
          return false;
        },
      ),
    );
  
  
  }
