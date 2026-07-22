enum FetchAlbumError { notFound, serverError, unKnow }

class FetchAlbumException implements Exception {
  final FetchAlbumError error;
  final String message;

  FetchAlbumException({
    required this.error,
    required this.message,
  });

  @override
  String toString() => 'FetchAlbumException $message';
}
