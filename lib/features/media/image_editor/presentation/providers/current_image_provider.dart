import 'dart:io';
import 'package:flowchat/features/media/image_editor/presentation/viewmodel/current_image_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CurrentImageNotifier extends Notifier<CurrentImageState?> {
  @override
  CurrentImageState? build() => null;

  void setImage(File file) {
    if (state == null) {
      state = CurrentImageState(
        file: file,
        revision: 1,
      );
      return;
    }

    state = state!.copyWith(
      file: file,
      revision: state!.revision + 1,
    );
  }

   void setIsEdited(bool value) {
    state = state?.copyWith(isEdited: value);
  }
}
final currentImageProvider =
    NotifierProvider.autoDispose<
        CurrentImageNotifier,
        CurrentImageState?>(
      CurrentImageNotifier.new,
    );