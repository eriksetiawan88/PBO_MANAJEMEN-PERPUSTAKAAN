import 'dart:io';

abstract class Koleksi {
  int _id;
  String _judul;
  double _hargaSewa;
  Koleksi(this._id, this._judul, this._hargaSewa);
  int get id => _id;
  String get judul => _judul;
  double get hargaSewa => _hargaSewa;
}

mixin Denda {
  double _totalDenda = 0;
  double hitungDenda(int hariTelat, double tarif) => hariTelat * tarif;
  double get totalDenda => _totalDenda;
  set totalDenda(double val) => _totalDenda = val;
}

class BukuFisik extends Koleksi with Denda {
  String _sampul;
  BukuFisik(int id, String judul, double harga, this._sampul) : super(id, judul, harga);
  String get sampul => _sampul;
}

class Majalah extends Koleksi {
  String _edisi;
  Majalah(int id, String judul, double harga, this._edisi) : super(id, judul, harga);
  String get edisi => _edisi;
}

void main() {
  List<Koleksi> katalog = [];
  int nomor = 1;
  while (true) {
    print('\n-- Perpustakaan --\n(1) Tambah (2) Lihat (3) Hapus');
    stdout.write('Pilih: ');
    switch (stdin.readLineSync()) {
      case '1':
        stdout.write('Jenis (1. Buku Fisik / 2. Majalah): ');
        var j = stdin.readLineSync();
        stdout.write('Judul: '); var judul = stdin.readLineSync() ?? '';
        stdout.write('Harga Sewa: '); var harga = double.tryParse(stdin.readLineSync() ?? '0') ?? 0;
        if (j == '1') {
          stdout.write('Sampul (1. Hardcover / 2. Softcover): ');
          var s = stdin.readLineSync();
          String sampul = s == '1' ? 'Hardcover' : (s == '2' ? 'Softcover' : '');
          var buku = BukuFisik(nomor, judul, harga, sampul);
          stdout.write('Ada denda telat? (ya/tidak): ');
          if (stdin.readLineSync()?.toLowerCase() == 'ya') {
            stdout.write('Jumlah hari telat: ');
            int hari = int.tryParse(stdin.readLineSync() ?? '0') ?? 0;
            if (hari > 0) buku.totalDenda = buku.hitungDenda(hari, 2000);
          }
          katalog.add(buku);
        } else if (j == '2') {
          stdout.write('Edisi: '); var edisi = stdin.readLineSync() ?? '';
          katalog.add(Majalah(nomor, judul, harga, edisi));
        }
        nomor++;
        print('Koleksi berhasil ditambahkan');
        break;
      case '2':
        if (katalog.isEmpty) { print('Katalog masih kosong'); break; }
        for (int i = 0; i < katalog.length; i++) {
          var item = katalog[i];
          if (item is BukuFisik) {
            String infoDenda = item.totalDenda > 0 ? 'Denda: ${item.totalDenda}' : 'Tidak ada Denda';
            print('${i + 1}. id: ${item.id} | ${item.judul} | ${item.hargaSewa} | ${item.sampul} | $infoDenda');
          } else if (item is Majalah) {
            print('${i + 1}. id: ${item.id} | ${item.judul} | ${item.hargaSewa} | ${item.edisi}');
          }
        }
        break;
      case '3':
        if (katalog.isEmpty) { print('Katalog masih kosong'); break; }
        for (var item in katalog) { print('id: ${item.id} | ${item.judul}'); }
        stdout.write('Masukkan ID hapus: ');
        int idHapus = int.tryParse(stdin.readLineSync() ?? '-1') ?? -1;
        int idx = katalog.indexWhere((e) => e.id == idHapus);
        if (idx == -1) { print('Koleksi tidak ada dalam list'); }
        else {
          stdout.write('Apakah Anda yakin hapus ${katalog[idx].judul}? (ya/tidak): ');
          if (stdin.readLineSync()?.toLowerCase() == 'ya') {
            katalog.removeAt(idx);
            print('Koleksi berhasil dihapus');
          } else { print('Koleksi tidak jadi dihapus'); }
        }
        break;
    }
  }
}