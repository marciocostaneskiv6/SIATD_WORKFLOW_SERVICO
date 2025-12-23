unit uServico;

interface

uses
    Winapi.Windows,
    Winapi.Messages,
    System.SysUtils,
    System.Classes,
    System.SyncObjs,
    Vcl.Graphics,
    Vcl.Controls,
    Vcl.SvcMgr,
    Vcl.Dialogs,
    uCore;

type
    TWorkerThread = class(TThread)
        private
            FStopEvent: TEvent;
        protected
            procedure Execute; override;
        public
            constructor Create(AStopEvent: TEvent);
    end;

    TSIATDWF = class(TService)
        procedure ServiceStart(Sender: TService; var Started: Boolean);
        procedure ServiceStop(Sender: TService; var Stopped: Boolean);
        procedure ServiceCreate(Sender: TObject);
        procedure ServiceDestroy(Sender: TObject);
        private
            { Private declarations }
        public
            FStopEvent: TEvent;
            FWorker: TWorkerThread;
            //FConfig: TConfig;
            FStoped: Boolean;
            function GetServiceController: TServiceController; override;
//            function CarregarConfig: Boolean;
            { Public declarations }
    end;

var
    SIATDWF: TSIATDWF;

implementation

{$R *.dfm}

uses System.IniFiles,

    Workflow.Rule,
    dmSistema;

procedure ServiceController(CtrlCode: DWord); stdcall;
begin
    // SIATDWF.Controller(CtrlCode);
    if Assigned(SIATDWF) then
        SIATDWF.Controller(CtrlCode);
end;

//function TSIATDWF.CarregarConfig: Boolean;
//var
//    Ini: TIniFile;
//    CaminhoIni: string;
//begin
//    Result := False;
//    Ini := nil;
//    try
//        try
//            try
//                if FConfig <> nil then
//                    FreeAndNil(FConfig);
//            except
//            end;
//
//            // WriteLog('Serviço: Carregando SIATD.ini');
//
//            CaminhoIni := ExtractFilePath(ParamStr(0)) + 'SIATD.ini';
//            //
//
//            Ini := TIniFile.Create(CaminhoIni);
//            //
//            FConfig := TConfig.Create;
//
//            FConfig.FilialStartCodigo := Ini.ReadString('Sistema', 'Filial', '02');
//            FConfig.EmpresaStartCodigo := Ini.ReadString('Sistema', 'Empresa', '01');
//
//            FConfig.LogNomeArquivo := Ini.ReadString('Sistema', 'LogNome', Copy(ExtractFileName(ParamStr(0)), 1, Length(ExtractFileName(ParamStr(0))) - 4) + '.log');
//            FConfig.LogDiretorio := Ini.ReadString('Sistema', 'DirLog', ExtractFilePath(ParamStr(0)));
//            FConfig.LogRequisicoes := (Ini.ReadString('Sistema', 'LogRequisicoes', '') = 'S');
//
//            FConfig.DataBase_UserDataBase := Ini.ReadString('DataBase', 'UserDataBase', '');
//            FConfig.DataBase_DataBaseName := Ini.ReadString('DataBase', 'DataBaseName', '');
//            FConfig.DataBase_ServerName := Ini.ReadString('DataBase', 'ServerName', '');
//            FConfig.DataBase_ProviderName := Ini.ReadString('DataBase', 'ProviderName', '');
//            FConfig.DataBase_IPNumber := Ini.ReadString('DataBase', 'IPNumber', '');
//            FConfig.DataBase_IPWorkStation := Ini.ReadString('DataBase', 'IPWorkStation', '');
//
//            FConfig.Workflow_TempoLooping := Ini.ReadInteger('Workflow', 'TempoLooping', 10000);
//            FConfig.Workflow_EmailExecutar := (Ini.ReadString('Workflow', 'EmailExecutar', '') = 'S');
//            FConfig.Workflow_IntegracaoTotvsExecutar := (Ini.ReadString('Workflow', 'IntegracaoTotvsExecutar', '') = 'S');
//            FConfig.Workflow_LinkPagamentoExecutar := (Ini.ReadString('Workflow', 'LinkPagamentoExecutar', '') = 'S');
//            FConfig.Workflow_RotinasDiasSeguinte := (Ini.ReadString('Workflow', 'RotinasDiasSeguinte', '') = 'S');
//            FConfig.Workflow_RotinasDiasSeguinteForcar := (Ini.ReadString('Workflow', 'RotinasDiasSeguinteForcar', 'N') = 'S');
//            FConfig.Workflow_EmailIntervalo := Ini.ReadDateTime('Workflow', 'EmailIntervalo', StrToDateTime('00:05:00'));
//            FConfig.Workflow_IntegracaoTotvsIntervalo := Ini.ReadDateTime('Workflow', 'IntegracaoTotvsIntervalo', StrToDateTime('00:05:00'));
//            FConfig.Workflow_LinkPagamentoIntervalo := Ini.ReadDateTime('Workflow', 'LinkPagamentoIntervalo', StrToDateTime('00:30:00'));
//
//            dmSistemas.oWorkFlow.TempoLooping := FConfig.Workflow_TempoLooping;
//            dmSistemas.oWorkFlow.EmailExecutar := FConfig.Workflow_EmailExecutar;
//            dmSistemas.oWorkFlow.EmailIntervalo := FConfig.Workflow_EmailIntervalo;
//            dmSistemas.oWorkFlow.IntegracaoTotvsExecutar := FConfig.Workflow_IntegracaoTotvsExecutar;
//            dmSistemas.oWorkFlow.IntegracaoTotvsIntervalo := FConfig.Workflow_IntegracaoTotvsIntervalo;
//            dmSistemas.oWorkFlow.LinkPagamentoExecutar := FConfig.Workflow_LinkPagamentoExecutar;
//            dmSistemas.oWorkFlow.LinkPagamentoIntervalo := FConfig.Workflow_LinkPagamentoIntervalo;
//            dmSistemas.oWorkFlow.RotinasDiasSeguinte := FConfig.Workflow_RotinasDiasSeguinte;
//            dmSistemas.oWorkFlow.RotinasDiasSeguinteForcar := FConfig.Workflow_RotinasDiasSeguinteForcar;
//
//            LogWrite('Serviço: ' + CaminhoIni);
//
//            LogWrite('FConfig.FilialStartCodigo: ' + FConfig.FilialStartCodigo);
//            LogWrite('FConfig.EmpresaStartCodigo: ' + FConfig.EmpresaStartCodigo);
//
//            LogWrite('FConfig.LogNomeArquivo: ' + FConfig.LogNomeArquivo);
//            LogWrite('FConfig.LogDiretorio: ' + FConfig.LogDiretorio);
//
//            LogWrite('FConfig.DataBase_UserDataBase: ' + FConfig.DataBase_UserDataBase);
//            LogWrite('FConfig.DataBase_DataBaseName: ' + FConfig.DataBase_DataBaseName);
//            LogWrite('FConfig.DataBase_ServerName: ' + FConfig.DataBase_ServerName);
//            LogWrite('FConfig.DataBase_ProviderName: ' + FConfig.DataBase_ProviderName);
//            LogWrite('FConfig.DataBase_IPNumber: ' + FConfig.DataBase_IPNumber);
//            LogWrite('FConfig.DataBase_IPWorkStation: ' + FConfig.DataBase_IPWorkStation);
//
//            LogWrite('FConfig.Workflow_TempoLooping: ' + FConfig.Workflow_TempoLooping.ToString);
//            LogWrite('FConfig.Workflow_EmailExecutar: ' + TTernary.IIF<string>(FConfig.Workflow_EmailExecutar = True, 'S', 'N'));
//            LogWrite('FConfig.Workflow_IntegracaoTotvsExecutar: ' + TTernary.IIF<string>(FConfig.Workflow_IntegracaoTotvsExecutar = True, 'S', 'N'));
//            LogWrite('FConfig.Workflow_LinkPagamentoExecutar: ' + TTernary.IIF<string>(FConfig.Workflow_LinkPagamentoExecutar = True, 'S', 'N'));
//            LogWrite('FConfig.Workflow_RotinasDiasSeguinte: ' + TTernary.IIF<string>(FConfig.Workflow_RotinasDiasSeguinte = True, 'S', 'N'));
//            LogWrite('FConfig.Workflow_RotinasDiasSeguinteForcar: ' + TTernary.IIF<string>(FConfig.Workflow_RotinasDiasSeguinteForcar = True, 'S', 'N'));
//            LogWrite('FConfig.Workflow_EmailIntervalo: ' + TimeToStr(FConfig.Workflow_EmailIntervalo));
//            LogWrite('FConfig.Workflow_IntegracaoTotvsIntervalo: ' + TimeToStr(FConfig.Workflow_IntegracaoTotvsIntervalo));
//            LogWrite('FConfig.Workflow_LinkPagamentoIntervalo: ' + TimeToStr(FConfig.Workflow_LinkPagamentoIntervalo));
//
//            LogWrite('Serviço: SIATD.ini Carregado com sucesso!');
//        except
//            on E: Exception do
//            begin
//                try
//                    if FConfig <> nil then
//                        FreeAndNil(FConfig);
//                except
//                end;
//            end;
//        end;
//    finally
//        try
//            Ini.Free;
//        except
//        end;
//    end;
//end;

function TSIATDWF.GetServiceController: TServiceController;
begin
    Result := ServiceController;
end;

{ TWorkerThread }

constructor TWorkerThread.Create(AStopEvent: TEvent);
begin
    inherited Create(False); // inicia imediatamente
    FreeOnTerminate := False;
    FStopEvent := AStopEvent; // não é proprietário, apenas referência
end;

procedure TWorkerThread.Execute;
// const
// INTERVAL_MS = 5000; // tempo entre execuções
var
    WaitResult: TWaitResult;
    INTERVAL_MS: Integer;
begin
    while not Terminated do
    begin
        INTERVAL_MS := dmSistemas.FConfig.Workflow_TempoLooping; // tempo entre execuções
        // Verifica se foi sinalizado para parar (espera não bloqueante longa)
        if Assigned(FStopEvent) then
        begin
            WaitResult := FStopEvent.WaitFor(0);
            if WaitResult = wrSignaled then
                Exit; // saiu porque serviço pediu parada
        end;

        // Executa a lógica principal
        try
            StartMainProcess;
        except
            on E: Exception do
                LogWrite('WorkerThread exception: ' + E.ClassName + ' - ' + E.Message);
        end;

        // Aguarda intervalo, mas sai imediatamente se evento for sinalizado
        if Assigned(FStopEvent) then
        begin
            WaitResult := FStopEvent.WaitFor(INTERVAL_MS);
            if WaitResult = wrSignaled then
                Exit;
        end
        else
            Sleep(INTERVAL_MS);
    end;
end;

procedure TSIATDWF.ServiceCreate(Sender: TObject);
begin
    //FConfig := nil;
    FStoped := False;

    try
        LogWrite('Serviço: ServiceCreate');
        LogWrite('Serviço: ServiceCreate Alterando nome do serviço: ' + Self.Name + ' Para --> ' + Self.Name + '_' + dmSistemas.FConfig.DataBase_DataBaseName);
        Self.Name := Self.Name + '_' + dmSistemas.FConfig.DataBase_DataBaseName;
        Self.DisplayName := Self.Name;
    except
    end;
end;

procedure TSIATDWF.ServiceDestroy(Sender: TObject);
begin
//    try
//        if FConfig <> nil then
//            FreeAndNil(FConfig);
//    except
//    end;
end;

procedure TSIATDWF.ServiceStart(Sender: TService; var Started: Boolean);
begin
    LogWrite('Serviço: OnStart');
    //dmSistemas.CarregarConfig;
    // Cria o evento manual-reset (True indica manual reset) — não nomeado
    FStopEvent := TEvent.Create(nil, True, False, '');
    // Cria a thread passando o evento (thread não é proprietária do evento)
    FWorker := TWorkerThread.Create(FStopEvent);
    Started := True;
    FStoped := False;

    try
        TWorkflow_Rule.New.SemafaroReiniciar;
    except
    end;

    try
        LogWrite('Versão: ' + dmSistemas.GetAppVersion);
    except
    end;

    LogWrite('Serviço: Thread inicializada.');
end;

procedure TSIATDWF.ServiceStop(Sender: TService; var Stopped: Boolean);
begin
    LogWrite('Serviço: OnStop');

    FStoped := True;

    if Assigned(FWorker) then
    begin
        // Sinaliza parada e aguarda término
        if Assigned(FStopEvent) then
            FStopEvent.SetEvent;

        FWorker.Terminate;
        FWorker.WaitFor;
        FreeAndNil(FWorker);
    end;

    FreeAndNil(FStopEvent);
    Stopped := True;

    LogWrite('Serviço: Thread parada com segurança.');

    // try
    // if FConfig <> nil then
    // FreeAndNil(FConfig);
    // except
    // end;
end;

end.
