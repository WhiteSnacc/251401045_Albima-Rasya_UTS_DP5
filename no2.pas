program tebakangkarahasia; (*Menandai awal program*)
uses crt; (*Memanggil kumpulan fungsi CRT (Cathode Ray Tube)*)
var (*variabel*)
    angka, tebak: integer; (*variabel untuk menyimpan angka rahasia dan tebakan*)
begin
clrscr; (*membersihkan layar terminal (clearscreen)*)
    angka := 13; (*menetapkan angka rahasia*)

    repeat (*perulangan untuk menebak angka*)
        write('Masukkan Tebakan : '); readln(tebak); (*input tebakan*)
        if (tebak < angka) then (*cek apakah tebakan terlalu rendah*)
            begin 
                writeln('Terlalu Rendah!'); (*outputnya jika tebakan < angka*)
            end
        else if (tebak > angka) then (*cek apakah tebakan terlalu tinggi*)
            begin 
                writeln('Terlalu Tinggi!'); (*outputnya jika tebakan > angka*)
            end
        else (*selain itu*)
            begin (*'begin' fungsinya sebagai awal dari suatu blok kode*)
                writeln('Selamat, Kamu Benar!');
            end; (*dan 'end' adalah akhir dari blok kode*)
    until (tebak = angka); (*mengulangi hingga tebakan benar*)
end. (*akhir dari program*)