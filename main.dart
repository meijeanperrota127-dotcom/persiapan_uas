import 'dart:io';
import 'produksususteril.dart';
import 'produksusuuht.dart';
import 'produk.dart';

bool pilih = true;
List<Produk> katalog = [];
int nomor = 1;

void main (){
  void menu(){
    print('=============================');
    print('--Supermarket Apa Adanya--');
    print('=============================');
    print('1. Tambah Produk');
    print('2. Lihat Produk');
    print('3. Hapus Produk');
    print('=============================');
    stdout.write('Pilih Menu : (1/2/3) : ');
  }

  void tambahproduk(){
    print('--Tambah Produk--');
    print('=============================');
    print('1. Produk Susu Steril');
    print('2. Produk Susu UHT');
    print('=============================');
    stdout.write('Pilih Produk (1/2) : ');
    var input = int.parse(stdin.readLineSync()!);
    switch (input){
        case 1 : 
        stdout.write('Nama Produk Susu Steril : ');
        var  inputnama = stdin.readLineSync()!;
        stdout.write('Harga Produk Susu Steril : ');
        var inputharga = double.parse(stdin.readLineSync()!);
        stdout.write('Kemasan Produk Susu Steril (1. Kaca / 2. Kaleng) : ');
        var inputkemasan = int.parse(stdin.readLineSync()!);
        stdout.write('Apakah ada Diskon (ya/tidak) : ');
        var diskon = stdin.readLineSync()!;
        var inputdiskon = 0;
        if (diskon == 'ya') {
          stdout.write('Berapa persen Diskon (tanpa %) : ');
          inputdiskon = int.parse(stdin.readLineSync()!);
        }
        var kemasan;
        if (inputkemasan == 1){
          kemasan == 'Kaca';
        } else if( inputkemasan == 2){
          kemasan == 'Kaleng';
        }else {
          
        }

        var produkbaru = Produksususteril(
          id : nomor,
          nama : inputnama,
          harga : inputharga,
          kemasan : kemasan,
        );

        if (inputdiskon > 0) {
          produkbaru.sethargadiskon = produkbaru.hargaDiskon(
            inputdiskon,
            produkbaru.getharga,
          );
        }katalog.add(produkbaru);

        break;

        case 2 :
        stdout.write('Nama Produk Susu UHT : ');
        var inputnama = stdin.readLineSync()!;

        stdout.write('Harga Produk Susu UHT : ');
        var inputharga = stdin.readLineSync()!;

        stdout.write('Rasa Produk Susu UHT : ');
        var inputrasa = stdin.readLineSync()!;

        var produkbaru = Produksusuuht(
          id : nomor,
          nama : inputnama,
          harga : inputnama,
          rasa : inputrasa,
        );
        katalog.add(produkbaru);
        break;
      }nomor++;
      print('Produk Berhasil Di Tambahkan');
  }

  void lihatproduk(){
    print('--Lihat Produk--');
    print('===========================');
    if (katalog.length == 0){
       print('Katalog Masih Kosong');
    }else{
      
    }
  }

}

