import 'dart:io';

class CurrentImageState {
  final File file;
  final int revision;
  final bool isEdited;

  const CurrentImageState({
    required this.file,
    required this.revision,
    this.isEdited = false,
  });

  CurrentImageState copyWith({
    File? file,
    int? revision,
    bool? isEdited,
  }) {
    return CurrentImageState(
      file: file ?? this.file,
      revision: revision ?? this.revision,
      isEdited: isEdited ?? this.isEdited,
    );
  }
}