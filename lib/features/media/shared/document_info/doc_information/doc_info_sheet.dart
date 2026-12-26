
import 'dart:io';
import 'package:flowchat/features/media/shared/document_info/doc_information/doc_info_body.dart';
import 'package:flowchat/features/media/shared/document_info/model/doc_info_state.dart';
import 'package:flowchat/features/media/shared/document_info/service/doc_info_service.dart';
import 'package:flutter/material.dart';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/widgets/bottom_sheets/base/bottom_sheet_header.dart';
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flowchat/theme/base/app_spacing.dart';

class DocumentInfoOverlay extends StatefulWidget {
  final File documentFile;
  final String? fileName;

  const DocumentInfoOverlay({
    super.key,
    required this.documentFile,
    this.fileName,
  });

  @override
  State<DocumentInfoOverlay> createState() =>
      _DocumentInfoOverlayState();
}

class _DocumentInfoOverlayState
    extends State<DocumentInfoOverlay> {
  late final DocumentInfoService _documentService;

  DocumentInfoData? _documentInfo;
  bool _loading = true;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();

    _documentService = DocumentInfoService(widget.documentFile);
    _loadDocumentInfo();
  }

  Future<void> _loadDocumentInfo() async {
    try {
      final result = await _documentService.loadDocumentInfo();

      if (!mounted) return;

      setState(() {
        _documentInfo = result;
        _loading = false;
        _hasError = result == null;
      });
    } catch (_) {
      if (!mounted) return;

      setState(() {
        _loading = false;
        _hasError = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final buttonColor = AppThemeColors.cardColor(context);
    final iconColor =
        AppThemeColors.drawToolShapeIconColor(context);

    return Container(
      decoration: BoxDecoration(
        color: AppThemeColors.collectionScreenBgColor(context),
        borderRadius: BorderRadius.circular(AppRadius.smPlus),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.only(
              left: AppSpacing.sm,
              right: AppSpacing.sm,
              top: AppSpacing.md,
              bottom: AppSpacing.xs,
            ),
            child: BottomSheetHeader(
              buttonColor: buttonColor,
              iconColor: iconColor,
              headingMainTxt: tr(context, 'document_info'),
              headingSubTxt: widget.fileName ?? _documentInfo?.fileName,
              headerIcon: Icons.description_outlined,
            ),
          ),

          Flexible(
            child: DocumentInfoBody(
              buttonColor: buttonColor,
              iconColor: iconColor,
              loading: _loading,
              hasError: _hasError,
              documentInfo: _documentInfo,
            ),
          ),
        ],
      ),
    );
  }
}
