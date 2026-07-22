import 'package:flutter_api_homework/mappers/image_map.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_api_homework/providers/image_api_provides.dart'
    as image_api_provider;

Future<List<Photos>> dataBase(int page) async {
  return image_api_provider.fetchAlbum(page, http.Client());
}
