unit uCriptografia;

interface

type
    TDArray = array of array of string;

function Criptografar(pValor: String): string;
function DesCriptografar(pValor: String): string;
procedure GetArray;

implementation

var
    aCriptografia: TDArray;

procedure GetArray;
begin
    SetLength(aCriptografia, 75, 2);
    aCriptografia[0, 0] := 'A';
    aCriptografia[0, 1] := '9OA5';
    aCriptografia[1, 0] := 'B';
    aCriptografia[1, 1] := 'G+*0';
    aCriptografia[2, 0] := 'C';
    aCriptografia[2, 1] := '3316';
    aCriptografia[3, 0] := 'D';
    aCriptografia[3, 1] := '6548';
    aCriptografia[4, 0] := 'E';
    aCriptografia[4, 1] := 'I6rm';
    aCriptografia[5, 0] := 'F';
    aCriptografia[5, 1] := '98IR';
    aCriptografia[6, 0] := 'G';
    aCriptografia[6, 1] := '9VÇY';
    aCriptografia[7, 0] := 'H';
    aCriptografia[7, 1] := 'Z\31';
    aCriptografia[8, 0] := 'I';
    aCriptografia[8, 1] := '+.65';
    aCriptografia[09, 0] := 'J';
    aCriptografia[09, 1] := 'BA56';
    aCriptografia[10, 0] := 'K';
    aCriptografia[10, 1] := '9GYT';
    aCriptografia[11, 0] := 'L';
    aCriptografia[11, 1] := '9CX5';
    aCriptografia[12, 0] := 'M';
    aCriptografia[12, 1] := 'BB98';
    aCriptografia[13, 0] := 'N';
    aCriptografia[13, 1] := 'WQ78';
    aCriptografia[14, 0] := 'O';
    aCriptografia[14, 1] := '45TR';
    aCriptografia[15, 0] := 'P';
    aCriptografia[15, 1] := '8965';
    aCriptografia[16, 0] := 'Q';
    aCriptografia[16, 1] := '|ASR';
    aCriptografia[17, 0] := 'R';
    aCriptografia[17, 1] := '89*/';
    aCriptografia[18, 0] := 'S';
    aCriptografia[18, 1] := 'PO2-';
    aCriptografia[19, 0] := 'T';
    aCriptografia[19, 1] := '\SFG';
    aCriptografia[20, 0] := 'U';
    aCriptografia[20, 1] := '90Gh';
    aCriptografia[21, 0] := 'V';
    aCriptografia[21, 1] := '4OgH';
    aCriptografia[22, 0] := 'X';
    aCriptografia[22, 1] := 'N8A5';
    aCriptografia[23, 0] := 'Z';
    aCriptografia[23, 1] := '9U75';
    aCriptografia[24, 0] := 'W';
    aCriptografia[24, 1] := 'TOaA';
    aCriptografia[25, 0] := 'Y';
    aCriptografia[25, 1] := '9565';
    aCriptografia[26, 0] := 'a';
    aCriptografia[26, 1] := '98i5';
    aCriptografia[27, 0] := 'b';
    aCriptografia[27, 1] := 'GWrt';
    aCriptografia[28, 0] := 'c';
    aCriptografia[28, 1] := '5rty';
    aCriptografia[29, 0] := 'd';
    aCriptografia[29, 1] := '*yhk';
    aCriptografia[30, 0] := 'e';
    aCriptografia[30, 1] := 'k67W';
    aCriptografia[31, 0] := 'f';
    aCriptografia[31, 1] := ',=yt';
    aCriptografia[32, 0] := 'g';
    aCriptografia[32, 1] := 'kkl7';
    aCriptografia[33, 0] := 'h';
    aCriptografia[33, 1] := 'C(6G';
    aCriptografia[34, 0] := 'i';
    aCriptografia[34, 1] := ')(hh';
    aCriptografia[35, 0] := 'j';
    aCriptografia[35, 1] := 'hjP_';
    aCriptografia[36, 0] := 'k';
    aCriptografia[36, 1] := '-*kq';
    aCriptografia[37, 0] := 'l';
    aCriptografia[37, 1] := '7G+.';
    aCriptografia[38, 0] := 'm';
    aCriptografia[38, 1] := '<mhy';
    aCriptografia[39, 0] := 'n';
    aCriptografia[39, 1] := 'wer)';
    aCriptografia[40, 0] := 'o';
    aCriptografia[40, 1] := '67_U';
    aCriptografia[41, 0] := 'p';
    aCriptografia[41, 1] := 'ttY.';
    aCriptografia[42, 0] := 'q';
    aCriptografia[42, 1] := 'jjqw';
    aCriptografia[43, 0] := 'r';
    aCriptografia[43, 1] := '$#qa';
    aCriptografia[44, 0] := 's';
    aCriptografia[44, 1] := 'ergn';
    aCriptografia[45, 0] := 't';
    aCriptografia[45, 1] := '(*hh';
    aCriptografia[46, 0] := 'u';
    aCriptografia[46, 1] := '*uiY';
    aCriptografia[47, 0] := 'v';
    aCriptografia[47, 1] := 'H-=H';
    aCriptografia[48, 0] := 'x';
    aCriptografia[48, 1] := 'GTR,';
    aCriptografia[49, 0] := 'z';
    aCriptografia[49, 1] := 'vccA';
    aCriptografia[50, 0] := 'w';
    aCriptografia[50, 1] := '+pkh';
    aCriptografia[51, 0] := 'y';
    aCriptografia[51, 1] := 'pp56';
    aCriptografia[52, 0] := '0';
    aCriptografia[52, 1] := 'izK6';
    aCriptografia[53, 0] := '1';
    aCriptografia[53, 1] := '_(*J';
    aCriptografia[54, 0] := '2';
    aCriptografia[54, 1] := '(*65';
    aCriptografia[55, 0] := '3';
    aCriptografia[55, 1] := '|7*9';
    aCriptografia[56, 0] := '4';
    aCriptografia[56, 1] := 'qIvj';
    aCriptografia[57, 0] := '5';
    aCriptografia[57, 1] := '*7y\';
    aCriptografia[58, 0] := '6';
    aCriptografia[58, 1] := '1@gw';
    aCriptografia[59, 0] := '7';
    aCriptografia[59, 1] := 'jh(F';
    aCriptografia[60, 0] := '8';
    aCriptografia[60, 1] := '+_0o';
    aCriptografia[61, 0] := '9';
    aCriptografia[61, 1] := 'gB7u';

    aCriptografia[62, 0] := '!';
    aCriptografia[62, 1] := '6Yhn';

    aCriptografia[63, 0] := '@';
    aCriptografia[63, 1] := '2wSX';

    aCriptografia[64, 0] := '#';
    aCriptografia[64, 1] := '0OkN';

    aCriptografia[65, 0] := '$';
    aCriptografia[65, 1] := '1QaZ';

    aCriptografia[66, 0] := '%';
    aCriptografia[66, 1] := '2wAx';

    aCriptografia[67, 0] := '&';
    aCriptografia[67, 1] := '8YgC';

    aCriptografia[68, 0] := '¨';
    aCriptografia[68, 1] := '4eSz';

    aCriptografia[69, 0] := '*';
    aCriptografia[69, 1] := '0fCs';

    aCriptografia[70, 0] := '(';
    aCriptografia[70, 1] := '0x28';
    aCriptografia[71, 0] := ')';
    aCriptografia[71, 1] := '0x29';
    aCriptografia[72, 0] := '_';
    aCriptografia[72, 1] := '0x5f';
    aCriptografia[73, 0] := '+';
    aCriptografia[73, 1] := '0xd9';
    aCriptografia[74, 0] := '?';
    aCriptografia[74, 1] := '0x3f';
end;

function Criptografar(pValor: String): string;
var
    x: integer;
    Y: integer;
    cAux: string;
    cRetorno: string;
begin
    GetArray;

    cAux := pValor;
    cRetorno := '';
    // -> Criptografa
    for x := 1 to Length(cAux) do
    begin
        for Y := 0 to 74 do
        begin
            if cAux[x] = aCriptografia[Y, 0] then
            begin
                cRetorno := cRetorno + aCriptografia[Y, 1];
            end;
        end;
    end;
    Result := cRetorno;
end;

function DesCriptografar(pValor: String): string;
var
    x: integer;
    Y: integer;
    cAux: string;
    cRetorno: string;
begin
    GetArray;

    cAux := pValor;
    cRetorno := '';
    // -> Decriptografa
    x := 1;
    while x <= 10000 do
    begin
        for Y := 0 to 74 do
        begin
            if Copy(cAux, x, 4) = aCriptografia[Y, 1] then
            begin
                cRetorno := cRetorno + aCriptografia[Y, 0];
            end;
        end;
        x := x + 4;
    end;
    Result := cRetorno;
end;

end.
