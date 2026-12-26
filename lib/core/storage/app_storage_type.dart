enum AppStorageType {
  images('images'),
  videos('videos'),
  documents('documents'),
  audio('audio');

  final String folderName;

  const AppStorageType(this.folderName);
}