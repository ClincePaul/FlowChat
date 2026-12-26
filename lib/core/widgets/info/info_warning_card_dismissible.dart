import 'package:flowchat/core/widgets/info/info_warning_card.dart';
import 'package:flutter/widgets.dart';

class DismissibleInfoWarningCard extends StatefulWidget {

  final String title;
  final String message;
  final Color backgroundColor;
  final Color iconBorderColor;
  final IconData icon;
  final Color iconColor;
  final double iconSize;
  final ValueChanged<bool>? onVisibilityChanged;

  const DismissibleInfoWarningCard({
    super.key,
    required this.title,
    required this.message,
    required this.backgroundColor,
    required this.iconBorderColor,
    required this.icon,
    required this.iconColor,
    required this.iconSize,
    this.onVisibilityChanged,
    
  });

  @override
  State<DismissibleInfoWarningCard> createState() =>
      _DismissibleInfoWarningCardState();
}

class _DismissibleInfoWarningCardState
    extends State<DismissibleInfoWarningCard> {
  bool _isVisible = true;

  @override
  Widget build(BuildContext context) {
    if (!_isVisible) {
      return const SizedBox.shrink();
    }

    return InfoWarningCard(
      title: widget.title,
      message: widget.message,
      backgroundColor: widget.backgroundColor,
      iconBorderColor: widget.iconBorderColor,
      icon: widget.icon,
      iconColor: widget.iconColor,
      iconSize: widget.iconSize,
      onClose: () {
        setState(() {
          _isVisible = false;
        });
        widget.onVisibilityChanged?.call(false);
      },
    );
  }
}