unit uUtilsTernary;

interface

uses
    System.SysUtils;

type
    TTernary = record
        class function IIF<T>(Condicao: Boolean; ValorVerdade, ValorFalso: T): T; static; inline;

        class function IIFLazy<T>(Condicao: Boolean; ValorVerdade: TFunc<T>; ValorFalso: TFunc<T>): T; static;
    end;

implementation

class function TTernary.IIF<T>(Condicao: Boolean; ValorVerdade, ValorFalso: T): T;
begin
    if Condicao then
        Result := ValorVerdade
    else
        Result := ValorFalso;
end;

class function TTernary.IIFLazy<T>(Condicao: Boolean; ValorVerdade: TFunc<T>; ValorFalso: TFunc<T>): T;
begin
    if Condicao then
        Result := ValorVerdade()
    else
        Result := ValorFalso();
end;

end.
