unit dmSistema;

interface

uses
    System.SysUtils,
    System.Classes,
    System.IniFiles,
    Winapi.Windows,
    Vcl.Forms,
    Util.Workflow,
    uConfiguracao;

type
    TdmSistemas = class(TDataModule)
        procedure DataModuleCreate(Sender: TObject);
        procedure DataModuleDestroy(Sender: TObject);
        private
            { Private declarations }
            // _cDiretorioLog: String;
            // _cFilialCodigo: String;
            // _cEmpresaCodigo: String;
            // _lGravaLogRequisicoes: Boolean;
        public
            { Public declarations }

            // oLog: TBackgroundThread;
            //oWorkFlow: TWorkflowUtil_Variaveis;
            FConfig: TConfig;

            function CarregarConfig: Boolean;

            function DiretorioLog: String;
            function GravaLogRequisicoes: Boolean;

            function FilialCodigo: string;

            function EmpresaCodigo: String;

            function UsuarioLogado: String;

            function ModuloLogado: String;

            function NomeSistema: String;

            function GetAppVersion: string;
    end;

var
    dmSistemas: TdmSistemas;

implementation

uses
    clsFuncoes,
    clsEnumeradores,
    uServico,
    uCore,
    uUtilsTernary;

{%CLASSGROUP 'Vcl.Controls.TControl'}
{$R *.dfm}
{ TDataModule1 }

function TdmSistemas.CarregarConfig: Boolean;
var
    Ini: TIniFile;
    CaminhoIni: string;
begin
    Result := False;
    Ini := nil;
    try
        try
            try
                if FConfig <> nil then
                    FreeAndNil(FConfig);
            except
            end;

            // WriteLog('Serviço: Carregando SIATD.ini');

            CaminhoIni := ExtractFilePath(ParamStr(0)) + 'SIATD.ini';
            //

            Ini := TIniFile.Create(CaminhoIni);
            //
            FConfig := TConfig.Create;

            FConfig.FilialStartCodigo := Ini.ReadString('Sistema', 'Filial', '02');
            FConfig.EmpresaStartCodigo := Ini.ReadString('Sistema', 'Empresa', '01');

            FConfig.LogNomeArquivo := Ini.ReadString('Sistema', 'LogNome', Copy(ExtractFileName(ParamStr(0)), 1, Length(ExtractFileName(ParamStr(0))) - 4) + '.log');
            FConfig.LogDiretorio := Ini.ReadString('Sistema', 'DirLog', ExtractFilePath(ParamStr(0)));
            FConfig.LogRequisicoes := (Ini.ReadString('Sistema', 'LogRequisicoes', '') = 'S');

            FConfig.DataBase_UserDataBase := Ini.ReadString('DataBase', 'UserDataBase', '');
            FConfig.DataBase_DataBaseName := Ini.ReadString('DataBase', 'DataBaseName', '');
            FConfig.DataBase_ServerName := Ini.ReadString('DataBase', 'ServerName', '');
            FConfig.DataBase_ProviderName := Ini.ReadString('DataBase', 'ProviderName', '');
            FConfig.DataBase_IPNumber := Ini.ReadString('DataBase', 'IPNumber', '');
            FConfig.DataBase_IPWorkStation := Ini.ReadString('DataBase', 'IPWorkStation', '');

            FConfig.Workflow_TempoLooping := Ini.ReadInteger('Workflow', 'TempoLooping', 10000);
            FConfig.Workflow_EmailExecutar := (Ini.ReadString('Workflow', 'EmailExecutar', '') = 'S');
            FConfig.Workflow_IntegracaoTotvsExecutar := (Ini.ReadString('Workflow', 'IntegracaoTotvsExecutar', '') = 'S');
            FConfig.Workflow_LinkPagamentoExecutar := (Ini.ReadString('Workflow', 'LinkPagamentoExecutar', '') = 'S');
            FConfig.Workflow_RotinasDiasSeguinte := (Ini.ReadString('Workflow', 'RotinasDiasSeguinte', '') = 'S');
            FConfig.Workflow_RotinasDiasSeguinteForcar := (Ini.ReadString('Workflow', 'RotinasDiasSeguinteForcar', 'N') = 'S');
            FConfig.Workflow_EmailIntervalo := Ini.ReadDateTime('Workflow', 'EmailIntervalo', StrToDateTime('00:05:00'));
            FConfig.Workflow_IntegracaoTotvsIntervalo := Ini.ReadDateTime('Workflow', 'IntegracaoTotvsIntervalo', StrToDateTime('00:05:00'));
            FConfig.Workflow_LinkPagamentoIntervalo := Ini.ReadDateTime('Workflow', 'LinkPagamentoIntervalo', StrToDateTime('00:30:00'));

//            dmSistemas.oWorkFlow.TempoLooping := FConfig.Workflow_TempoLooping;
//            dmSistemas.oWorkFlow.EmailExecutar := FConfig.Workflow_EmailExecutar;
//            dmSistemas.oWorkFlow.EmailIntervalo := FConfig.Workflow_EmailIntervalo;
//            dmSistemas.oWorkFlow.IntegracaoTotvsExecutar := FConfig.Workflow_IntegracaoTotvsExecutar;
//            dmSistemas.oWorkFlow.IntegracaoTotvsIntervalo := FConfig.Workflow_IntegracaoTotvsIntervalo;
//            dmSistemas.oWorkFlow.LinkPagamentoExecutar := FConfig.Workflow_LinkPagamentoExecutar;
//            dmSistemas.oWorkFlow.LinkPagamentoIntervalo := FConfig.Workflow_LinkPagamentoIntervalo;
//            dmSistemas.oWorkFlow.RotinasDiasSeguinte := FConfig.Workflow_RotinasDiasSeguinte;
//            dmSistemas.oWorkFlow.RotinasDiasSeguinteForcar := FConfig.Workflow_RotinasDiasSeguinteForcar;

            LogWrite('Serviço: ' + CaminhoIni);

            LogWrite('FConfig.FilialStartCodigo: ' + FConfig.FilialStartCodigo);
            LogWrite('FConfig.EmpresaStartCodigo: ' + FConfig.EmpresaStartCodigo);

            LogWrite('FConfig.LogNomeArquivo: ' + FConfig.LogNomeArquivo);
            LogWrite('FConfig.LogDiretorio: ' + FConfig.LogDiretorio);

            LogWrite('FConfig.DataBase_UserDataBase: ' + FConfig.DataBase_UserDataBase);
            LogWrite('FConfig.DataBase_DataBaseName: ' + FConfig.DataBase_DataBaseName);
            LogWrite('FConfig.DataBase_ServerName: ' + FConfig.DataBase_ServerName);
            LogWrite('FConfig.DataBase_ProviderName: ' + FConfig.DataBase_ProviderName);
            LogWrite('FConfig.DataBase_IPNumber: ' + FConfig.DataBase_IPNumber);
            LogWrite('FConfig.DataBase_IPWorkStation: ' + FConfig.DataBase_IPWorkStation);

            LogWrite('FConfig.Workflow_TempoLooping: ' + FConfig.Workflow_TempoLooping.ToString);
            LogWrite('FConfig.Workflow_EmailExecutar: ' + TTernary.IIF<string>(FConfig.Workflow_EmailExecutar = True, 'S', 'N'));
            LogWrite('FConfig.Workflow_IntegracaoTotvsExecutar: ' + TTernary.IIF<string>(FConfig.Workflow_IntegracaoTotvsExecutar = True, 'S', 'N'));
            LogWrite('FConfig.Workflow_LinkPagamentoExecutar: ' + TTernary.IIF<string>(FConfig.Workflow_LinkPagamentoExecutar = True, 'S', 'N'));
            LogWrite('FConfig.Workflow_RotinasDiasSeguinte: ' + TTernary.IIF<string>(FConfig.Workflow_RotinasDiasSeguinte = True, 'S', 'N'));
            LogWrite('FConfig.Workflow_RotinasDiasSeguinteForcar: ' + TTernary.IIF<string>(FConfig.Workflow_RotinasDiasSeguinteForcar = True, 'S', 'N'));
            LogWrite('FConfig.Workflow_EmailIntervalo: ' + TimeToStr(FConfig.Workflow_EmailIntervalo));
            LogWrite('FConfig.Workflow_IntegracaoTotvsIntervalo: ' + TimeToStr(FConfig.Workflow_IntegracaoTotvsIntervalo));
            LogWrite('FConfig.Workflow_LinkPagamentoIntervalo: ' + TimeToStr(FConfig.Workflow_LinkPagamentoIntervalo));

            LogWrite('Serviço: SIATD.ini Carregado com sucesso!');
        except
            on E: Exception do
            begin
                try
                    if FConfig <> nil then
                        FreeAndNil(FConfig);
                except
                end;
            end;
        end;
    finally
        try
            Ini.Free;
        except
        end;
    end;
end;

procedure TdmSistemas.DataModuleCreate(Sender: TObject);
begin
    FConfig := nil;
//    oWorkFlow := TWorkflowUtil_Variaveis.Create;
end;

procedure TdmSistemas.DataModuleDestroy(Sender: TObject);
begin
    try
        if FConfig <> nil then
            FreeAndNil(FConfig);
    except
    end;

//    try
//        if oWorkFlow <> nil then
//            FreeAndNil(oWorkFlow);
//    except
//    end;
end;

function TdmSistemas.DiretorioLog: String;
begin
    Result := FConfig.LogDiretorio;
end;

function TdmSistemas.EmpresaCodigo: String;
begin
    Result := FConfig.EmpresaStartCodigo;
end;

function TdmSistemas.FilialCodigo: string;
begin
    Result := FConfig.FilialStartCodigo;
end;

function TdmSistemas.GetAppVersion: string;
var
    Size, Handle: DWORD;
    Buffer: TBytes;
    FixedPtr: PVSFixedFileInfo;
begin
    Result := '0.0.0.0';
    Size := GetFileVersionInfoSize(PChar(ParamStr(0)), Handle);
    if Size > 0 then
    begin
        SetLength(Buffer, Size);
        if GetFileVersionInfo(PChar(ParamStr(0)), Handle, Size, Buffer) then
        begin
            if VerQueryValue(Buffer, '\', Pointer(FixedPtr), Size) then
                Result := Format('%d.%d.%d.%d', [HiWord(FixedPtr.dwFileVersionMS), // Major
                    LoWord(FixedPtr.dwFileVersionMS), // Minor
                    HiWord(FixedPtr.dwFileVersionLS), // Release
                    LoWord(FixedPtr.dwFileVersionLS) // Build
                    ]);
        end;
    end;
end;

function TdmSistemas.GravaLogRequisicoes: Boolean;
begin
    Result := FConfig.LogRequisicoes;
end;

function TdmSistemas.ModuloLogado: String;
begin
    Result := 'WORKFLOW.SERVICO';
end;

function TdmSistemas.NomeSistema: String;
begin
    Result := Application.Title;
end;

function TdmSistemas.UsuarioLogado: String;
begin
    Result := 'WORKFLOW.SERVICO';
end;

end.
