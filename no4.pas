program fibonacci;
uses crt;
var
    n, i: integer; {variabel untuk suku-sukuan}
    a, b, total: longint; {variabel untuk nilai suku dan total dari nya}
begin
clrscr;
    a := 0;
    b := 1;
    total := a + b;
    write('N = '); readln(n);

    write('Sequence = ');
    for i := 1 to n do
    begin
        if (i = 1) then {situasi khusus suku awal atau a}
            begin
                if (i <> n) then {situasi jika suku awal tidak sama dengan suku akhir (n)}
                    begin
                        write(a, ', ');
                    end
                else {situasi jika a = n}
                    begin
                        write(a);
                    end;
            end
        else if (i = 2) then {situasi untuk suku kedua}
            begin
                if (i <> n) then {situasi jika suku kedua tidak sama dengan suku akhir (n)}
                    begin
                        write(b, ', ');
                    end
                else {situasi jika suku kedua = n}
                    begin
                        write(b);
                    end;
            end
        else if (i mod 2 = 1) and (i <> 1) then {situasi jika suku tertentu (i) ganjil dan tidak sama dengan 1}
            begin
                a := a + b;
                if (i <> n) then {situasi jika suku i tidak sama dengan suku akhir (n)}
                    begin
                        write(a, ', ');
                    end
                else {situasi jika suku i = n}
                    begin
                        write(a);
                    end;
                total := total + a;
            end
        else {situasi umum}
            begin
                b := a + b;
                if (i <> n) then
                    begin
                        write(b, ', ');
                    end
                else
                    begin
                        write(b);
                    end;
                total := total + b;
            end;       
    end;
    writeln();
    if (n = 0) or (n = 1) then
        begin
            total := 0;
        end;
    writeln('Total = ', total);
end.