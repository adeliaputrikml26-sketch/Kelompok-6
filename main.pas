program CRUDeCommerce;

uses
  SysUtils;

const
  MaksimalData = 100;
  NamaFile     = 'data_produk.txt';

type
  TTransaksi = record
    NamaProduk: String;
    Kategori: String;
    Harga: Real;
    Stok: Integer;
    NamaPerusahaan: String;
    NamaPembeli: String;
  end;
  TDaftarTransaksi = array[1..MaksimalData] of TTransaksi;

var
  Transaksi: TDaftarTransaksi;
  JumlahData: Integer;
  PilihanMenu: Integer;