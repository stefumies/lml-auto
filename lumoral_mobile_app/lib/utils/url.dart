String shopUrl(String url) {
  int index = url.indexOf("://");
  final value = index != -1 ? url.substring(index + 3) : url;
  return "offline_$value";
}
