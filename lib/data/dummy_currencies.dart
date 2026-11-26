import '../models/currency.dart';

// Seluruh nilai kurs di bawah ini adalah DATA DUMMY untuk keperluan belajar.
const List<Currency> dummyCurrencies = [
  Currency(
    code: 'USD', name: 'Dolar AS', country: 'Amerika Serikat',
    region: 'Amerika', flagCode: 'us', rateToIdr: 18250, changePercent: 0.35,
    fact: 'Mata uang cadangan utama dunia dan paling banyak dipakai dalam perdagangan global.',
  ),
  Currency(
    code: 'EUR', name: 'Euro', country: 'Zona Euro',
    region: 'Eropa', flagCode: 'eu', rateToIdr: 19900, changePercent: -0.18,
    fact: 'Dipakai oleh 20 negara Uni Eropa dan menjadi mata uang cadangan terbesar kedua.',
  ),
  Currency(
    code: 'GBP', name: 'Poundsterling', country: 'Inggris',
    region: 'Eropa', flagCode: 'gb', rateToIdr: 23770, changePercent: 0.12,
    fact: 'Salah satu mata uang tertua di dunia yang masih digunakan hingga sekarang.',
  ),
  Currency(
    code: 'JPY', name: 'Yen Jepang', country: 'Jepang',
    region: 'Asia', flagCode: 'jp', rateToIdr: 114.3, changePercent: -0.42,
    fact: 'Sering dianggap aset "safe haven" saat pasar keuangan global sedang tidak pasti.',
  ),
  Currency(
    code: 'SGD', name: 'Dolar Singapura', country: 'Singapura',
    region: 'Asia', flagCode: 'sg', rateToIdr: 14170, changePercent: 0.08,
    fact: 'Dikelola dengan sistem keranjang mata uang oleh bank sentral Singapura (MAS).',
  ),
  Currency(
    code: 'MYR', name: 'Ringgit Malaysia', country: 'Malaysia',
    region: 'Asia', flagCode: 'my', rateToIdr: 4425, changePercent: 0.21,
    fact: 'Kata "ringgit" berarti bergerigi, merujuk pada tepi koin perak zaman dulu.',
  ),
  Currency(
    code: 'CNY', name: 'Yuan Tiongkok', country: 'Tiongkok',
    region: 'Asia', flagCode: 'cn', rateToIdr: 2750, changePercent: -0.05,
    fact: 'Nilainya dikelola ketat oleh bank sentral dan makin sering dipakai dalam perdagangan.',
  ),
  Currency(
    code: 'KRW', name: 'Won Korea', country: 'Korea Selatan',
    region: 'Asia', flagCode: 'kr', rateToIdr: 13.5, changePercent: 0.27,
    fact: 'Nominalnya besar karena satuan terkecil yang beredar bernilai sangat kecil.',
  ),
  Currency(
    code: 'AUD', name: 'Dolar Australia', country: 'Australia',
    region: 'Oseania', flagCode: 'au', rateToIdr: 12130, changePercent: -0.31,
    fact: 'Termasuk mata uang komoditas karena sangat dipengaruhi harga tambang dan ekspor.',
  ),
  Currency(
    code: 'SAR', name: 'Riyal Saudi', country: 'Arab Saudi',
    region: 'Timur Tengah', flagCode: 'sa', rateToIdr: 4820, changePercent: 0.02,
    fact: 'Dipatok (pegged) ke dolar AS sehingga nilainya sangat stabil terhadap USD.',
  ),
  Currency(
    code: 'CHF', name: 'Franc Swiss', country: 'Swiss',
    region: 'Eropa', flagCode: 'ch', rateToIdr: 21680, changePercent: 0.15,
    fact: 'Dikenal stabil dan sering dipilih investor sebagai tempat berlindung saat krisis.',
  ),
  Currency(
    code: 'THB', name: 'Baht Thailand', country: 'Thailand',
    region: 'Asia', flagCode: 'th', rateToIdr: 538, changePercent: -0.10,
    fact: 'Pariwisata adalah salah satu faktor besar yang memengaruhi permintaan baht.',
  ),
];
