String toInternational(String raw) {
  var d = raw.replaceAll(RegExp(r'[^0-9+]'), '');
  if (d.startsWith('+')) return d.substring(1);
  if (d.startsWith('00')) return d.substring(2);
  if (d.startsWith('0')) return '20${d.substring(1)}';
  return d;
}

String dialable(String raw) => raw.replaceAll(RegExp(r'[^0-9+]'), '');
