/// Formats integer prices in Chill Ghar's `Rs X,XXX` format.
String formatRs(int amount) {
  final raw = amount.toString();
  final buffer = StringBuffer();
  for (var i = 0; i < raw.length; i++) {
    final remaining = raw.length - i;
    if (i > 0 && remaining % 3 == 0) {
      buffer.write(',');
    }
    buffer.write(raw[i]);
  }
  return 'Rs ${buffer.toString()}';
}
