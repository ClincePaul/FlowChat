import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class OtpController {
  _OtpTextFieldState? _state;

  void _attach(_OtpTextFieldState state) {
    _state = state;
  }

  void _detach(_OtpTextFieldState state) {
    if (_state == state) {
      _state = null;
    }
  }

  /// Clears all OTP fields.
  void clear() {
    _state?.clear();
  }

  /// Returns the current OTP.
  String get otp {
    return _state?.otp ?? '';
  }
}

class OtpTextField extends StatefulWidget {
  final int length;
  final Function(String) onCompleted;
  final List<TextInputFormatter>? inputFormatters;
  final double? fontSize;
  final FocusNode? focusnode;
  final bool autoFocusFirstField;
  final OtpController? controller;
  final Color? borderColor;

  const OtpTextField({
    super.key,
    this.length = 5,
    required this.onCompleted,
    this.inputFormatters,
    this.fontSize,
    this.focusnode,
    this.autoFocusFirstField = false,
    this.controller,
    this.borderColor,
  });

  @override
  State<OtpTextField> createState() => _OtpTextFieldState();
}

class _OtpTextFieldState extends State<OtpTextField> {
  late final List<TextEditingController> controllers;
  late final List<FocusNode> focusNodes;
  bool _hasCompleted = false;

  @override
  void initState() {
    super.initState();
    controllers = List.generate(widget.length, (_) => TextEditingController());
    focusNodes = List.generate(widget.length, (_) => FocusNode());
    widget.controller?._attach(this);
    for (int i = 0; i < focusNodes.length; i++) {
      final index = i;

      focusNodes[index].addListener(() {
        if (!focusNodes[index].hasFocus) return;

        _selectValueOnFocus(index);
      });
    }
    if (widget.autoFocusFirstField) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || focusNodes.isEmpty) return;

        focusNodes[0].requestFocus();
      });
    }
  }

  @override
  void dispose() {
    widget.controller?._detach(this);
    for (final controller in controllers) {
      controller.dispose();
    }
    for (final focusNode in focusNodes) {
      focusNode.dispose();
    }
    super.dispose();
  }

  String get otp {
    return controllers.map((controller) => controller.text).join();
  }

  void _selectValueOnFocus(int index) {
    if (index < 0 || index >= controllers.length) return;

    final controller = controllers[index];

    // Don't select anything if the field is empty.
    if (controller.text.isEmpty) return;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !focusNodes[index].hasFocus) return;

      controller.selection = TextSelection(
        baseOffset: 0,
        extentOffset: controller.text.length,
      );
    });
  }

  void clear() {
    for (final controller in controllers) {
      controller.clear();
    }

    _hasCompleted = false;

    if (mounted) {
      setState(() {});
    }

    if (focusNodes.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;

        focusNodes[0].requestFocus();
      });
    }
  }

  void _moveToNext(int index) {
    if (index < widget.length - 1) {
      focusNodes[index + 1].requestFocus();
    } else {
      FocusScope.of(context).unfocus();
    }
  }

  void _moveToPreviousAndSelect(int index) {
    if (index <= 0) return;

    final previousIndex = index - 1;
    final previousController = controllers[previousIndex];

    focusNodes[previousIndex].requestFocus();

    if (previousController.text.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || !focusNodes[previousIndex].hasFocus) {
          return;
        }

        previousController.selection = TextSelection(
          baseOffset: 0,
          extentOffset: previousController.text.length,
        );
      });
    }

    _hasCompleted = false;
  }

  void _onChanged(String value, int index) {
    if (value.isNotEmpty) {
      _moveToNext(index);
    }
    final currentOtp = otp;
    if (!_hasCompleted && currentOtp.length == widget.length) {
      _hasCompleted = true;

      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;

        widget.onCompleted(currentOtp);
      });
    }
    if (currentOtp.length != widget.length) {
      _hasCompleted = false;
    }
  }

  KeyEventResult _onKeyEvent(KeyEvent event, int index) {
    if (event is! KeyDownEvent) {
      return KeyEventResult.ignored;
    }

    final controller = controllers[index];

    // ==========================================================
    // BACKSPACE
    // ==========================================================

    if (event.logicalKey == LogicalKeyboardKey.backspace) {
      if (controller.text.isNotEmpty) {
        return KeyEventResult.ignored;
      }
      if (index > 0) {
        _moveToPreviousAndSelect(index);
        return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
    }

    // ==========================================================
    // DIGIT WHILE VALUE IS SELECTED
    // ==========================================================

    final keyLabel = event.logicalKey.keyLabel;
    final isDigit =
        keyLabel.length == 1 && RegExp(r'^[0-9]$').hasMatch(keyLabel);
    if (!isDigit) {
      return KeyEventResult.ignored;
    }
    final selection = controller.selection;
    final isFullySelected =
        controller.text.isNotEmpty &&
        selection.baseOffset == 0 &&
        selection.extentOffset == controller.text.length;
    if (!isFullySelected) {
      return KeyEventResult.ignored;
    }
    controller.value = TextEditingValue(
      text: keyLabel,
      selection: const TextSelection.collapsed(offset: 1),
    );
    _hasCompleted = false;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _moveToNext(index);
    });
    return KeyEventResult.handled;
  }

  @override
  Widget build(BuildContext context) {
    final cursorColor = AppThemeColors.otptextFieldCursorColor(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(widget.length, (index) {
        return SizedBox(
          width: 45,
          child: Focus(
            onKeyEvent: (FocusNode node, KeyEvent event) {
              return _onKeyEvent(event, index);
            },
            child: TextSelectionTheme(
              data: TextSelectionThemeData(
                // Selection highlight.
                selectionColor: AppColors.selection.withValues(alpha: 0.4),
                selectionHandleColor: Colors.transparent,
              ),
              child: TextField(
                controller: controllers[index],
                focusNode: focusNodes[index],
                keyboardType: TextInputType.number,
                textAlign: TextAlign.center,
                cursorColor: cursorColor,
                inputFormatters:
                    widget.inputFormatters ??
                    [FilteringTextInputFormatter.digitsOnly],
                maxLength: 1,
                style: widget.fontSize != null
                    ? Theme.of(context).textTheme.headlineLarge!.copyWith(
                        fontSize: widget.fontSize,
                      )
                    : Theme.of(context).textTheme.headlineLarge,
                decoration: InputDecoration(
                  counterText: "",
                  border: const OutlineInputBorder(),
                  focusedBorder: const OutlineInputBorder(
                    borderSide: BorderSide(
                      color: AppColors.selection,
                      width: 2,
                    ),
                  ),
                  enabledBorder: widget.borderColor != null
                      ? OutlineInputBorder(
                          borderSide: BorderSide(color: widget.borderColor!),
                        )
                      : null,
                ),
                onChanged: (value) {
                  _onChanged(value, index);
                },
              ),
            ),
          ),
        );
      }),
    );
  }
}
