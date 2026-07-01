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

// ============================================================================
//                                   READ
// ============================================================================

// Menampilkan seluruh data transaksi dalam bentuk tabel yang rapi
procedure TampilkanData(const DataTransaksi: TDaftarTransaksi; Jumlah: Integer);
  var
    i: Integer;
  begin
    if Jumlah = 0 then
    begin
      Writeln('Belum ada data transaksi yang disimpan.');
      Writeln;
      Exit;
    end;

    Writeln('------------------------------------------------------------------------------------------------------------');
    Writeln('| No | Nama Produk            | Kategori        | Harga      | Stok | Nama Perusahaan       | Nama Pembeli        |');
    Writeln('------------------------------------------------------------------------------------------------------------');
    for i := 1 to Jumlah do
    begin
      with DataTransaksi[i] do
      begin
        Writeln('|', i:3, ' | ', NamaProduk:22, ' | ', Kategori:15, ' | ', Harga:10:2, ' | ', Stok:4, ' | ', NamaPerusahaan:21, ' | ', NamaPembeli:19, ' |');
      end;
    end;
    Writeln('------------------------------------------------------------------------------------------------------------');
    Writeln;
  end;