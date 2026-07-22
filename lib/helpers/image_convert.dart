class ImageConvert {
  static String urlConvert(String url, String id) {
    const String width = '220';
    const String height = '200';
    return 'https://picsum.photos/id/$id/$width/$height';
  }
}
