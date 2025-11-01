program cicipunyatoko; (*Menandai awal program*)
uses crt; (*Memanggil kumpulan fungsi CRT (Cathode Ray Tube)*)
var (*variabel*)
    buku, pulpen, pensil, penghapus, penggaris: integer; (*variabel untuk menyimpan jumlah barang*)
    total: longint; (*variabel untuk menyimpan total harga*)
    pajak, potdandiskon, totalsetelah : real; (*variabel untuk menyimpan pajak, potongan dan total setelah diskon*)
    metodebayar: string; (*variabel untuk menyimpan metode pembayaran*)
begin
clrscr; (*membersihkan layar terminal(clearscreen)*)

    writeln('===============---------===============');
    writeln('Selamat datang di toko "Cici punya Toko" !');
    writeln('Silakan pilih barang yang ingin dibeli :'); 
    writeln('1. Buku        = Rp. 25.000,-/buah');
    writeln('2. Pulpen      = Rp. 5.000,-/buah');
    writeln('3. Pensil      = Rp. 3.000,-/buah');
    writeln('4. Penghapus   = Rp. 2.000,-/buah');
    writeln('5. Penggaris   = Rp. 4.000,-/buah');
    writeln(''); (*biar ada spasi antara daftar harga dan menu input*)
    write('Masukkan jumlah Buku = '); readln(buku); (*input jumlah buku*)
    write('Masukkan jumlah Pulpen = '); readln(pulpen); (*input jumlah pulpen*)
    write('Masukkan jumlah Pensil = '); readln(pensil); (*input jumlah pensil*)
    write('Masukkan jumlah Penghapus = '); readln(penghapus); (*input jumlah penghapus*)
    write('Masukkan jumlah Penggaris = '); readln(penggaris); (*input jumlah penggaris*)
    writeln(''); (*sama dengan baris 19*)
    write('Metode Pembayaran (QRIS/Tunai) = '); readln(metodebayar); (*input metode pembayaran*)

    total := (buku * 25000) + (pulpen * 5000) + (pensil * 3000) + (penghapus * 2000) + (penggaris * 4000); (*ngitung total sebelum pot, diskon, dan pajak*)
    if (total >= 100000) then (*cek apakah total >= 100000*)
        begin
            potdandiskon := total * 0.1; (*diskon 10% jika total >= 100000*)
        end
    else (*jika total < 100000*)
        begin
            potdandiskon := 0; (*g ad potongan jika total < 100000*)
        end;

    if (metodebayar = 'Tunai') then (*cek metode pembayaran*)
        begin 
            pajak := (total) * 0.05; (*pajak 5% jika bayar tunai*)
        end
    else if (metodebayar = 'QRIS') then (*cek metode pembayaran*)
        begin 
            potdandiskon := potdandiskon + 5000; (*potongan 5000 jika bayar QRIS (pot sama diskon kujadikan 1 variabel biar ringkas)*)
        end
    else (*jika metode pembayaran bukan tunai atau QRIS*)
        begin 
            pajak := 0; (*g ad pajak jika metode pembayaran bukan tunai atau QRIS*)
        end;

    totalsetelah := total + pajak - potdandiskon; (*ngitung total setelah potongan, diskon, dan pajak*)
    writeln('Total Harga Sebelum Diskon = Rp. ', total); (*total harga sebelum diskon*)
    writeln('Potongan dan Diskon        = Rp. ', potdandiskon:0:2); (*potongan dan diskon*)
    writeln('Pajak 10% (jika tunai)     = Rp. ', pajak:0:2); (*pajak*)
    writeln('Total Akhir                = Rp. ', totalsetelah:0:2); (*total akhir setelah potongan, diskon, dan pajak*)

end. (*akhir dari program*)