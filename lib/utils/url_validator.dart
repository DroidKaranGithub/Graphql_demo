bool isValidImageUrl(String? url) {
  if (url == null || url.isEmpty) return false;
  return Uri.tryParse(url) != null &&
      (url.startsWith('http://') || url.startsWith('https://'));
}
