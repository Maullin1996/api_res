// To parse this JSON data, do
//
//     final photos = photosFromJson(jsonString);

class Photos {
    final String id;
    final String author;
    final String downloadUrl;

    Photos({
        required this.id,
        required this.author,
        required this.downloadUrl,
    });

    factory Photos.fromJson(Map<String, dynamic> json) {
      return Photos(
        id: json['id'] as String, 
        author: json['author'] as String, 
        downloadUrl: json['download_url'] as String);

      }
    }
