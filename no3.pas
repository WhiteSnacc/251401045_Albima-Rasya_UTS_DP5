program bintangidamanku;
uses crt;
var
    i, j: integer;
begin
clrscr;
    for i := 1 to 8 do {i sebagai baris atau sumbu y}
    begin
        for j := 1 to i do {j sebagai kolom atau sumbu x}
        begin
            if (j = 4) and (i = 4) then {situasi khusus untuk baris ke-4 dan kolom ke-4}
                begin
                    write('*****');
                end
            else if (j = 5) and (i = 5) then {situasi khusus untuk baris ke-5 dan kolom ke-5}
                begin
                    write('***');
                end
            else {situasi umum}
                begin
                    write('*');
                end;
        end;
        writeln(); {pindah ke baris berikutnya}
    end;
end.