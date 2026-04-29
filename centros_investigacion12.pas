
program centros;

type
    registro = record
        nombre: string[25];
        uni: string[25];
        cant: integer;   { investigadores }
        cantB: integer;  { becarios }
    end;

procedure leer(var es: registro);
begin
    writeln('Ingrese nombre: ');
    readln(es.nombre);
    writeln('Ingrese universidad: ');
    readln(es.uni);
    writeln('Ingrese investigadores: ');
    readln(es.cant);
    writeln('Ingrese becarios: ');
    readln(es.cantB);
end;

var
    es: registro;
    actual: string;
    cantC: integer;
    cantTotal: integer;
    max: integer;
    uniMax: string;

    min1, min2: integer;
    nomMin1, nomMin2: string;

begin
    max := -1;
    min1 := 9999;
    min2 := 9999;

    leer(es);

    while (es.cant <> 0) do
    begin
        actual := es.uni;
        cantC := 0;
        cantTotal := 0;

        while (es.cant <> 0) and (es.uni = actual) do
        begin
            cantC := cantC + 1;
            cantTotal := cantTotal + es.cant;

            { mínimos de becarios (por centro) }
            if (es.cantB < min1) then
            begin
                min2 := min1;
                nomMin2 := nomMin1;

                min1 := es.cantB;
                nomMin1 := es.nombre;
            end
            else if (es.cantB < min2) then
            begin
                min2 := es.cantB;
                nomMin2 := es.nombre;
            end;

            leer(es);
        end;

        writeln('Cantidad de centros de ', actual, ': ', cantC);

        { máximo de investigadores por universidad }
         if (cantTotal > max) then
        begin
            max := cantTotal;
            uniMax := actual;
        end;
    end;

    writeln('Universidad con mas investigadores: ', uniMax);
    writeln('Centro con menor becarios: ', nomMin1);
    writeln('Segundo centro con menor becarios: ', nomMin2);
end.