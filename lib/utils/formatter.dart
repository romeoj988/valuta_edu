String _group(String digits) {
  final buf = StringBuffer();
  for (var i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) buf.write('.');
    buf.write(digits[i]);
  }
  return buf.toString();
}

/// 16200 -> "Rp 16.200", 11.8 -> "Rp 11,80"
String formatIdr(double value) {
  if (value >= 100) return 'Rp ${_group(value.round().toString())}';
  final parts = value.toStringAsFixed(2).split('.');
  return 'Rp ${_group(parts[0])},${parts[1]}';
}
