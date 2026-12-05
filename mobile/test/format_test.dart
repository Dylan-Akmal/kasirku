import 'package:flutter_test/flutter_test.dart';
import 'package:kasirku_mobile/core/format.dart';

void main() {
  group('rupiah', () {
    test('memberi pemisah ribuan gaya Indonesia', () {
      expect(rupiah(1000), 'Rp 1.000');
      expect(rupiah(1500000), 'Rp 1.500.000');
    });

    test('tidak menampilkan angka desimal', () {
      expect(rupiah(0), 'Rp 0');
      expect(rupiah(12500.4), 'Rp 12.500');
    });
  });

  group('paymentLabel', () {
    test('menerjemahkan metode yang dikenal', () {
      expect(paymentLabel('cash'), 'Tunai');
      expect(paymentLabel('qris'), 'QRIS');
      expect(paymentLabel('transfer'), 'Transfer');
    });

    test('mengembalikan nilai asli untuk metode tak dikenal', () {
      expect(paymentLabel('ewallet'), 'ewallet');
    });
  });
}