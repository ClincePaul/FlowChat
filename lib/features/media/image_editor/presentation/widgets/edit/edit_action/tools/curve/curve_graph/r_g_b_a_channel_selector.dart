import 'package:flowchat/features/media/image_editor/presentation/viewmodel/curve/curve_channel.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';

class ChannelSelector extends StatelessWidget {
  final CurveChannel selectedChannel;
  final ValueChanged<CurveChannel> onChanged;

  const ChannelSelector({
    super.key,
    required this.selectedChannel,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: CurveChannel.values.map((channel) {
        final isSelected = selectedChannel == channel;
        final channelColor = channel.color;

        return GestureDetector(
          onTap: () => onChanged(channel),
          child: SizedBox(
            width: 64,
            height: 26,
          
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: channelColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    Text(
                      channel.label,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight:
                                isSelected ? FontWeight.w500 : FontWeight.w400,
                          ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xxs),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: isSelected ? 50 : 30,
                  height: isSelected ? 1.5 : 0.7,
                  decoration: BoxDecoration(
                    color: channelColor.withValues(
                      alpha: isSelected ? 1 : 0.0,
                    ),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}