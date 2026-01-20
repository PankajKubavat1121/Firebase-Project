class StorageState {
  final bool isLoading;
  final String? imageUrl;
  final String? error;

  StorageState({this.isLoading = false, this.imageUrl, this.error});

  StorageState copyWith({
    bool? isLoading,
    String? imageUrl,
    String? error,
  }) {
    return StorageState(
      isLoading: isLoading ?? this.isLoading,
      imageUrl: imageUrl ?? this.imageUrl,
      error: error ?? this.error,
    );
  }
}
