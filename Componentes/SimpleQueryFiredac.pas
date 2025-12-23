unit SimpleQueryFiredac;

interface

uses
    SimpleInterface, FireDAC.Comp.Client, System.Classes, Data.DB,
    FireDAC.Stan.Param, FireDAC.DatS,
    FireDAC.DApt.Intf, FireDAC.DApt, FireDAC.Comp.DataSet;

Type
    TSimpleQueryFiredac = class(TInterfacedObject, iSimpleQuery)
        private
            _lConexaoIntera: Boolean;
            FConnection: TFDConnection;
            FQuery: TFDQuery;
            FParams: TParams;
        public
            constructor Create(aConnection: TFDConnection);
            destructor Destroy; override;
            class function New(aConnection: TFDConnection): iSimpleQuery;
            function SQL: TStrings;
            function Params: TParams;
            function ExecSQL: iSimpleQuery; overload;
            function ExecSQL(pQuery: String): iSimpleQuery; overload;
            function DataSet: TDataSet;
            function Open(aSQL: String): iSimpleQuery; overload;
            function Open: iSimpleQuery; overload;
    end;

implementation

uses
    System.SysUtils, Model.Connection, uCore, uServico, dmSistema;

{ TSimpleQuery<T> }

constructor TSimpleQueryFiredac.Create(aConnection: TFDConnection);
begin
    FQuery := TFDQuery.Create(nil);
    Self._lConexaoIntera := False;
    if aConnection = nil then
    begin
        Self._lConexaoIntera := True;
        FConnection := Model.Connection.Connect;
    end
    else
        FConnection := aConnection;
    FQuery.Connection := FConnection;
end;

function TSimpleQueryFiredac.DataSet: TDataSet;
begin
    Result := TDataSet(FQuery);
end;

destructor TSimpleQueryFiredac.Destroy;
begin
    try
        FreeAndNil(FQuery);
    except
    end;

    try
        if Self._lConexaoIntera then
        begin
            Model.Connection.Disconnected(FConnection);
        end;
    except
        on E: Exception do
    end;

    try
        if Assigned(FParams) then
            FreeAndNil(FParams);
    except
    end;
    inherited;
end;

function TSimpleQueryFiredac.ExecSQL(pQuery: String): iSimpleQuery;
begin
    Result := Self;
    try
        FQuery.ExecSQL(pQuery);
    except
        on E: Exception do
        begin
            LogWriteLinhaInicio;
            LogWrite(E.Message);
            LogWrite(FQuery.SQL.Text);
            LogWriteLinhaFinal;
        end;
    end;
end;

function TSimpleQueryFiredac.ExecSQL: iSimpleQuery;
begin
    Result := Self;
    if Assigned(FParams) then
        FQuery.Params.Assign(FParams);

    FQuery.Prepare;
    try
        FQuery.ExecSQL;
    except
        on E: Exception do
        begin
            LogWriteLinhaInicio;
            LogWrite(E.Message);
            LogWrite(FQuery.SQL.Text);
            LogWriteLinhaFinal;
        end;
    end;

    if Assigned(FParams) then
        FreeAndNil(FParams);
end;

class function TSimpleQueryFiredac.New(aConnection: TFDConnection): iSimpleQuery;
begin
    Result := Self.Create(aConnection);
end;

function TSimpleQueryFiredac.Open: iSimpleQuery;
begin
    try
        try
            Result := Self;
            FQuery.Close;

            if Assigned(FParams) then
                FQuery.Params.Assign(FParams);

            FQuery.Prepare;
            FQuery.Open;
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(E.Message);
                LogWrite(FQuery.Text);
                LogWriteLinhaFinal;
            end;
        end;
    finally
        if Assigned(FParams) then
            FreeAndNil(FParams);
    end;
end;

function TSimpleQueryFiredac.Open(aSQL: String): iSimpleQuery;
begin
    try
        Result := Self;
        FQuery.Close;
        if dmSistemas.FConfig.LogRequisicoes then
        begin
            // LogWrite(Self.QualifiedClassName+'.Open');
            LogWrite('Query banco: ');
            LogWrite(aSQL);
        end;
        FQuery.Open(aSQL);
    except
        on E: Exception do
        begin
            LogWriteLinhaInicio;
            LogWrite(E.Message);
            LogWrite(aSQL);
            LogWriteLinhaFinal;
        end;
    end;
end;

function TSimpleQueryFiredac.Params: TParams;
begin
    if not Assigned(FParams) then
    begin
        FParams := TParams.Create(nil);
        FParams.Assign(FQuery.Params);
    end;
    Result := FParams;
end;

function TSimpleQueryFiredac.SQL: TStrings;
begin
    Result := FQuery.SQL;
end;

end.
