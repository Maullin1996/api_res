import 'dart:convert';

import 'package:flutter_api_homework/errors/errors.dart';
import 'package:flutter_api_homework/mappers/image_map.dart';
import 'package:http/http.dart';

Future<List<Photos>> fetchAlbum(int page, Client client) async {
  try {
    final response = await client.get(
        Uri.parse('https://picsum.photos/v2/list?page=$page'),
        headers: {'Content-Type': 'application/json'});

    if (response.statusCode == 200) {
      final List<dynamic> jsonList = jsonDecode(response.body);
      return jsonList.map((json) => Photos.fromJson(json)).toList();
    } else {
      switch (response.statusCode) {
        case 404:
          throw FetchAlbumException(
              error: FetchAlbumError.notFound, message: 'Image not found');
        case 500:
          throw FetchAlbumException(
              error: FetchAlbumError.serverError, message: 'Server Error');
        default:
          throw FetchAlbumException(
              error: FetchAlbumError.unKnow,
              message: 'Failed to load album (code: ${response.statusCode})');
      }
    }
  } catch (e) {
    if (e is FetchAlbumException)
      rethrow; // <-- deja pasar tus propias excepciones sin envolverlas de nuevo
    throw FetchAlbumException(
        error: FetchAlbumError.unKnow, message: 'Unexpected error $e');
  }
}
