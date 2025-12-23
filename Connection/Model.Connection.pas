unit Model.Connection;

interface

uses
    System.JSON,
    System.Generics.Collections,
    System.Classes,
    Data.DB,
    Firedac.DApt,
    Firedac.Stan.Option,
    Firedac.Stan.Intf,
    Firedac.UI.Intf,
    Firedac.Stan.Error,
    Firedac.Phys.Intf,
    Firedac.Stan.Def,
    Firedac.Stan.Pool,
    Firedac.Stan.Async,
    Firedac.Phys,
    Firedac.Comp.Client,
    Firedac.Phys.FB,
    Firedac.Phys.SQLite,
    Firedac.Phys.SQLiteDef,
    Firedac.Phys.FBDef,
    Firedac.Phys.MySQLDef,
    Firedac.Phys.MySQL,
    Firedac.VCLUI.Wait,
    Firedac.Comp.UI,
    Firedac.Phys.MSSQL,
    uCore;

function Connect: TFDConnection;
procedure Disconnected(aConn: TFDConnection);

implementation

uses
    System.SysUtils,
    System.IniFiles,
    Vcl.Forms,
    uServico,
    uCriptografia, dmSistema;

function Connect: TFDConnection;
var
    cNomeDoSistema: String;
    SIATD_PSW: TextFile;
    cLinha: String;

    cPath: string;
    cPasswordConexao: string;
    cUserNameConexao: string;
    cDataBaseConexao: string;
    cServerConexao: string;
    cDriverConexao: string;
begin
    Result := nil;
    // cProvider := '';
    cPasswordConexao := '';
    cUserNameConexao := '';
    cDataBaseConexao := '';
    cServerConexao := '';
    cDriverConexao := 'MSSQL';

    try
        try

            cPath := ExtractFilePath(Application.ExeName);
            // Cria a conexao
            Result := TFDConnection.Create(nil);

            // Pega a senha do usuario
            if FileExists(cPath + 'SIATD.psw') then
            begin
                AssignFile(SIATD_PSW, cPath + 'SIATD.psw');
                Reset(SIATD_PSW);
                while not Eof(SIATD_PSW) do
                begin
                    ReadLn(SIATD_PSW, cLinha);
                    if Trim(cLinha) <> '' then
                    begin
                        if dmSistemas.FConfig.LogRequisicoes then
                            LogWrite('PasswordConexao: ' + cLinha);
                        cPasswordConexao := DesCriptografar(Trim(cLinha));
                    end;
                end;
                CloseFile(SIATD_PSW);
            end
            else
            begin
                if FileExists(cPath + 'SIATD.psw_') then
                begin
                    LogWriteLinhaInicio;
                    LogWrite('Sistema em manutenção!');
                    LogWriteLinhaFinal;
                end
                else
                begin
                    LogWriteLinhaInicio;
                    LogWrite('O Arquivo PSW não foi encontrado. Informe ao Departamento de T.I.');
                    LogWriteLinhaFinal;
                end;
                Exit;
            end;

            // -> Valida senha da conexão a base de dados local
            if cPasswordConexao = '' then
            begin
                LogWriteLinhaInicio;
                LogWrite('Houve problemas com a senha de conexão a Base de dados Local.');
                LogWrite('Entre em contato com o administrador do sistema.');
                LogWriteLinhaFinal;
                Exit;
            end;

            cUserNameConexao := dmSistemas.FConfig.DataBase_UserDataBase;
            if dmSistemas.FConfig.LogRequisicoes then
                LogWrite('UserNameConexao: ' + cUserNameConexao);

            cDataBaseConexao := dmSistemas.FConfig.DataBase_DataBaseName;
            if dmSistemas.FConfig.LogRequisicoes then
                LogWrite('DataBaseConexao: ' + cDataBaseConexao);

            cServerConexao := dmSistemas.FConfig.DataBase_IPNumber;
            if dmSistemas.FConfig.LogRequisicoes then
                LogWrite('ServerConexao: ' + cServerConexao);

            // if pos('PRODUCAO', UpperCase(cDataBaseConexao)) > 0 then
            // F_Inicializacao.TipoBase := tbProducao
            // else
            // F_Inicializacao.TipoBase := tbTeste;

            cNomeDoSistema := Application.Title;
            if dmSistemas.FConfig.LogRequisicoes then
                LogWrite('NomeDoSistema: ' + cNomeDoSistema);

            // cDadosDaConexao := GetEnvironmentVariable('COMPUTERNAME') + ' - Filial: ' + dmSistemas.FilialCodigo + ' - UserWin: ' + GetEnvironmentVariable('USERNAME') + ' - UserSiaTD: ';
            // + Trim(F_Inicializacao.Usuario);

            // Provider := 'MSOLEDBSQL.1';

            // cStringConexao := 'Provider=' + cProvider;
            // cStringConexao := cStringConexao + ';Password=' + cPasswordConexao;
            // cStringConexao := cStringConexao + ';Persist Security Info=True';
            // // StringConexao := StringConexao + ';Persist Security Info=False';
            // cStringConexao := cStringConexao + ';User ID=' + cUserNameConexao;
            // cStringConexao := cStringConexao + ';Initial Catalog=' + cDataBaseConexao;
            // cStringConexao := cStringConexao + ';Data Source=' + cServerConexao;
            // cStringConexao := cStringConexao + ';Use Procedure for Prepare=1;Auto Translate=True;Packet Size=4096';
            // cStringConexao := cStringConexao + ';Workstation ID=' + cDadosDaConexao;
            // cStringConexao := cStringConexao + ';Use Encryption for Data=False;';
            // cStringConexao := cStringConexao + 'Tag with column collation when possible=False';
            // cStringConexao := cStringConexao + ';Application Name=' + cNomeDoSistema;

            // StringConexao := StringConexao + ';Integrated Security=SSPI;Initial File Name="";Server SPN="";Authentication="";Access Token=""';

            if dmSistemas.FConfig.LogRequisicoes then
                LogWrite('DriverConexao: ' + cDriverConexao);

            Result.Params.DriverID := cDriverConexao;
            Result.Params.Database := cDataBaseConexao;
            Result.Params.UserName := cUserNameConexao;
            Result.Params.Password := cPasswordConexao;
            Result.Params.Add('Server=' + cServerConexao);
            Result.Params.Add('OSAuthent=No');
            Result.Params.Add('ApplicationName=' + cNomeDoSistema);
            Result.Params.Add('ODBCAdvanced=TrustServerCertificate=yes');
            // ODBCAdvanced=TrustServerCertificate=yes
            Result.Connected;

        except
            on E: Exception do
            begin
                // LogWriteLinhaInicio;
                LogWrite('Não foi prossível estabelecer conexão com a Base de Dados.');
                LogWrite(E.Message);
                // LogWriteLinhaFinal;
            end;
        end;
    finally
    end;
end;

procedure Disconnected(aConn: TFDConnection);
begin
    try
        if aConn <> nil then
        begin
            aConn.Connected := False;
            FreeAndNil(aConn);
        end;
    except
    end;
end;

// function Connected: Integer;
// var
// IndexConn: Integer;
// begin
// if not Assigned(FConnList) then
// FConnList := TObjectList<TFDConnection>.Create;
//
// FConnList.Add(TFDConnection.Create(nil));
// IndexConn := Pred(FConnList.Count);
//
// FConnList.Items[IndexConn].Params.DriverID := SIATDService._cDriverID;
// FConnList.Items[IndexConn].Params.Database := SIATDService._cDatabase;
// FConnList.Items[IndexConn].Params.UserName := SIATDService._cUserName;
// FConnList.Items[IndexConn].Params.Password := SIATDService._cPassword;
// FConnList.Items[IndexConn].Params.Add('Server=' + SIATDService._cServer);
// FConnList.Items[IndexConn].Params.Add('OSAuthent=No');
// FConnList.Items[IndexConn].Params.Add('ApplicationName=Enterprise/Architect/Ultimate');
//
// FConnList.Items[IndexConn].Connected;
// Result := IndexConn;
// end;

// procedure Disconnected(IndexConn: Integer);
// begin
// if FConnList <> nil then
// begin
// FConnList.Items[IndexConn].Connected := false;
// FConnList.Delete(IndexConn);
// //FConnList.Items[IndexConn].Destroy;
// FConnList.TrimExcess;
// if FConnList.Count <= 1 then
// begin
// if Assigned(FConnList) then
// begin
// FConnList.Destroy;
// FConnList := nil;
// end;
// end;
// end;
// end;

end.
