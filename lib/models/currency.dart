class Currency {
  final String code;
  final String name;
  final String country;
  final String region;
  final String flagCode; // kode negara ISO 2 huruf untuk bendera
  final double rateToIdr; // nilai 1 unit mata uang dalam Rupiah (DUMMY)
  final double changePercent; // perubahan harian (DUMMY)
  final String fact; // fakta edukatif

  const Currency({
    required this.code,
    required this.name,
    required this.country,
    required this.region,
    required this.flagCode,
    required this.rateToIdr,
    required this.changePercent,
    required this.fact,
  });

  bool get isUp => changePercent >= 0;
  String get flagUrl => 'https://flagcdn.com/w80/$flagCode.png';
}
