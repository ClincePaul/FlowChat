import 'package:flowchat/core/services/sound/app_sound_service.dart';
import 'package:flowchat/core/services/text_to_speech/text_to_speech_service.dart';
import 'package:flowchat/core/state/text_to_speech/text_to_speech_provider.dart';
import 'package:flowchat/core/utils/share/share_utils.dart';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/widgets/app_status_banner/app_status_banner.dart';
import 'package:flowchat/core/widgets/bottom_sheets/base/app_bottom_sheet.dart';
import 'package:flowchat/core/widgets/buttons/app_floating_action_button.dart';
import 'package:flowchat/core/widgets/buttons/app_icon_button.dart';
import 'package:flowchat/core/widgets/buttons/shape_button.dart';
import 'package:flowchat/features/media/image_viewer/data/models/ocr_model.dart';
import 'package:flowchat/features/media/image_viewer/presentation/widgets/ocr/ocr_editing_mode.dart';
import 'package:flowchat/features/media/image_viewer/presentation/widgets/ocr/ocr_viewing_mode.dart';
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_icon_sizes.dart';
import 'package:flowchat/theme/base/app_padding.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ExtractedTextBottomSheet extends ConsumerStatefulWidget {
  final OcrDocument document;

  const ExtractedTextBottomSheet({super.key, required this.document});

  @override
  ConsumerState<ExtractedTextBottomSheet> createState() =>
      _ExtractedTextBottomSheetState();
}

class _ExtractedTextBottomSheetState
    extends ConsumerState<ExtractedTextBottomSheet> {
  late final TextEditingController _textController;
  late String _editedText;
  bool _isEditing = false;

  @override
  void initState() {
    super.initState();
    _editedText = widget.document.plainText
        .split('\n')
        .map((line) => line.trimLeft())
        .join('\n');
    _textController = TextEditingController(text: _editedText);
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  String get _currentText {
    if (_isEditing) {
      return _textController.text;
    }
    return _editedText;
  }

  void _startEditing() {
    final tts = ref.read(textToSpeechProvider);
    tts.stop();
    _textController.text = _editedText;
    setState(() {
      _isEditing = true;
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _textController.selection = TextSelection.collapsed(
        offset: _textController.text.length,
      );
    });
  }

  void _finishEditing() {
    final tts = ref.read(textToSpeechProvider);
    tts.stop();
    _editedText = _textController.text;
    FocusScope.of(context).unfocus();
    setState(() {
      _isEditing = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final buttonColor = AppThemeColors.imgInfoContainerColor(context);
    final iconColor = AppThemeColors.drawToolShapeIconColor(context);
    final tts = ref.read(textToSpeechProvider);

    return AppBottomSheet(
      borderRadius: AppRadius.md,
      child: Column(
        children: [
          Padding(
            padding: AppPadding.xxs,
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    tr(context, "extract_content_title"),
                    style: theme.textTheme.headlineSmall,
                  ),
                ),

                AppIconButton(
                  icon: Icons.copy_outlined,
                  size: AppIconSize.iconMd,
                  containerSize: 35,
                  color: AppThemeColors.imgPreviewDrawerIconColor(context),
                  onTap: () async {
                    await Clipboard.setData(ClipboardData(text: _currentText));
                    if (!context.mounted) {
                      return;
                    }
                    AppSoundService.play(AppSound.notification);
                    AppStatusBanner.show(
                      context: context,
                      message: tr(context, "extract_content_copied"),
                      icon: Icons.copy_outlined,
                      position: AppStatusBannerPosition.top,
                    );
                  },
                ),

                const SizedBox(width: AppSpacing.xxs),

                AppIconButton(
                  icon: _isEditing ? Icons.check : Icons.edit,
                  size: AppIconSize.iconLg,
                  containerSize: 35,
                  color: AppThemeColors.imgPreviewDrawerIconColor(context),
                  onTap: () {
                    if (_isEditing) {
                      _finishEditing();
                    } else {
                      _startEditing();
                    }
                  },
                ),

                const SizedBox(width: AppSpacing.xxs),

                ValueListenableBuilder<TtsState>(
                  valueListenable: tts.state,
                  builder: (context, state, child) {
                    switch (state) {
                      case TtsState.idle:
                        return AppIconButton(
                          icon: Icons.volume_up_outlined,
                          size: AppIconSize.iconLg,
                          containerSize: 35,
                          color: AppThemeColors.imgPreviewDrawerIconColor(
                            context,
                          ),
                          onTap: () async {
                            final text = _currentText.trim();
                            if (text.isEmpty) {
                              return;
                            }
                            await tts.toggle(text);
                          },
                        );

                      case TtsState.loading:
                        return InkWell(
                          onTap: () async {
                            await tts.stop();
                          },
                          child: SizedBox(
                            width: 35,
                            height: 35,
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: AppThemeColors.imgPreviewDrawerIconColor(
                                          context,
                                        ),
                                  ),
                                ),
                                Icon(
                                  Icons.stop,
                                  size: AppIconSize.iconXs,
                                  color:
                                      AppThemeColors.imgPreviewDrawerIconColor(
                                        context,
                                      ),
                                ),
                              ],
                            ),
                          ),
                        );

                      case TtsState.speaking:
                        return AppIconButton(
                          icon: Icons.pause,
                          size: AppIconSize.iconLg,
                          containerSize: 35,
                          color: AppThemeColors.imgPreviewDrawerIconColor(
                            context,
                          ),
                          onTap: () async {
                            await tts.toggle(_currentText);
                          },
                        );
                    }
                  },
                ),

                const SizedBox(width: AppSpacing.sm),

                shapeButton(
                  context,
                  Icons.close,
                  isSelected: false,
                  onTap: () async {
                    await tts.stop();
                    if (!context.mounted) {
                      return;
                    }
                    Navigator.pop(context);
                  },
                  iconPadding: AppSpacing.s,
                  buttonColorValue: buttonColor,
                  iconColorValue: iconColor,
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.sm),

          Expanded(
            child: Stack(
              children: [
                _isEditing
                    ? buildEditor(context, _textController)
                    : buildExtractedText(context, _editedText),
                if (!_isEditing)
                  Positioned(
                    right: AppSpacing.xxs,
                    bottom: AppSpacing.xs,
                    child: AppFloatingActionButton(
                      heroTag: 'ocr_share_button',
                      icon: Icons.share_outlined,
                      iconSize: 22,
                      width: 45,
                      height: 45,
                      onTap: () async {
                        final text = _currentText.trim();
                        if (text.isEmpty) {
                          return;
                        }
                        await ShareUtils.shareText(text);
                      },
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
