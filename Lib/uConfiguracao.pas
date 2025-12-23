unit uConfiguracao;

interface

type
    TConfig = class
        private
            FEmpresaStartCodigo: String;
            FFilialStartCodigo: String;
            FLogNomeArquivo: String;
            FLogDiretorio: String;
            FLogRequisicoes: Boolean;
            FLogDataArquivoAtual: String;
            FDataBase_UserDataBase: String;
            FDataBase_DataBaseName: String;
            FDataBase_ServerName: String;
            FDataBase_ProviderName: String;
            FDataBase_IPNumber: String;
            FDataBase_IPWorkStation: String;
            FWorkflow_TempoLooping: integer;
            FWorkflow_EmailExecutar: Boolean;
            FWorkflow_EmailIntervalo: TDateTime;
            FWorkflow_EmailHoraUltimaExecucao: TDateTime;
            FWorkflow_IntegracaoTotvsExecutar: Boolean;
            FWorkflow_IntegracaoTotvsIntervalo: TDateTime;
            FWorkflow_IntegracaoTotvsHoraUltimaExecucao: TDateTime;
            FWorkflow_LinkPagamentoExecutar: Boolean;
            FWorkflow_LinkPagamentoIntervalo: TDateTime;
            FWorklfow_LinkPagamentoHoraUltimaExecucao: TDateTime;
            FWorkflow_RotinasDiasSeguinte: Boolean;
            FWorkflow_RotinasDiasSeguinteForcar: Boolean;
            procedure SetEmpresaStartCodigo(const Value: String);
            procedure SetFilialStartCodigo(const Value: String);
            procedure SetLogNomeArquivo(const Value: String);
            procedure SetLogDiretorio(const Value: String);
            procedure SetDataBase_UserDataBase(const Value: String);
            procedure SetDataBase_DataBaseName(const Value: String);
            procedure SetDataBase_ServerName(const Value: String);
            procedure SetDataBase_ProviderName(const Value: String);
            procedure SetDataBase_IPNumber(const Value: String);
            procedure SetDataBase_IPWorkStation(const Value: String);
            procedure SetWorkflow_TempoLooping(const Value: integer);
            procedure SetWorkflow_EmailExecutar(const Value: Boolean);
            procedure SetWorkflow_IntegracaoTotvsExecutar(const Value: Boolean);
            procedure SetWorkflow_LinkPagamentoExecutar(const Value: Boolean);
            procedure SetWorkflow_RotinasDiasSeguinte(const Value: Boolean);
            procedure SetWorkflow_RotinasDiasSeguinteForcar(const Value: Boolean);
            procedure SetWorkflow_EmailIntervalo(const Value: TDateTime);
            procedure SetWorkflow_IntegracaoTotvsIntervalo(const Value: TDateTime);
            procedure SetWorkflow_LinkPagamentoIntervalo(const Value: TDateTime);
            procedure SetLogRequisicoes(const Value: Boolean);
            procedure SetWorkflow_EmailHoraUltimaExecucao(const Value: TDateTime);
            procedure SetWorkflow_IntegracaoTotvsHoraUltimaExecucao(const Value: TDateTime);
            procedure SetWorklfow_LinkPagamentoHoraUltimaExecucao(const Value: TDateTime);
    procedure SetLogDataArquivoAtual(const Value: String);
        public
            constructor Create;
            destructor Destroy; override;

            property EmpresaStartCodigo: String read FEmpresaStartCodigo write SetEmpresaStartCodigo;
            property FilialStartCodigo: String read FFilialStartCodigo write SetFilialStartCodigo;

            property LogNomeArquivo: String read FLogNomeArquivo write SetLogNomeArquivo;
            property LogDiretorio: String read FLogDiretorio write SetLogDiretorio;
            property LogRequisicoes: Boolean read FLogRequisicoes write SetLogRequisicoes;
            property LogDataArquivoAtual: String read FLogDataArquivoAtual write SetLogDataArquivoAtual;

            property DataBase_UserDataBase: String read FDataBase_UserDataBase write SetDataBase_UserDataBase;
            property DataBase_DataBaseName: String read FDataBase_DataBaseName write SetDataBase_DataBaseName;
            property DataBase_ServerName: String read FDataBase_ServerName write SetDataBase_ServerName;
            property DataBase_ProviderName: String read FDataBase_ProviderName write SetDataBase_ProviderName;
            property DataBase_IPNumber: String read FDataBase_IPNumber write SetDataBase_IPNumber;
            property DataBase_IPWorkStation: String read FDataBase_IPWorkStation write SetDataBase_IPWorkStation;

            // Milesegundos
            property Workflow_TempoLooping: integer read FWorkflow_TempoLooping write SetWorkflow_TempoLooping;
            // Boolean S/N
            property Workflow_EmailExecutar: Boolean read FWorkflow_EmailExecutar write SetWorkflow_EmailExecutar;
            property Workflow_IntegracaoTotvsExecutar: Boolean read FWorkflow_IntegracaoTotvsExecutar write SetWorkflow_IntegracaoTotvsExecutar;
            property Workflow_LinkPagamentoExecutar: Boolean read FWorkflow_LinkPagamentoExecutar write SetWorkflow_LinkPagamentoExecutar;
            property Workflow_RotinasDiasSeguinte: Boolean read FWorkflow_RotinasDiasSeguinte write SetWorkflow_RotinasDiasSeguinte;
            // ;Mesmo que não seja o dia seguinte executar assim mesmo
            property Workflow_RotinasDiasSeguinteForcar: Boolean read FWorkflow_RotinasDiasSeguinteForcar write SetWorkflow_RotinasDiasSeguinteForcar;
            // ;Tempo em formato hora
            property Workflow_EmailIntervalo: TDateTime read FWorkflow_EmailIntervalo write SetWorkflow_EmailIntervalo;
            property Workflow_IntegracaoTotvsIntervalo: TDateTime read FWorkflow_IntegracaoTotvsIntervalo write SetWorkflow_IntegracaoTotvsIntervalo;
            property Workflow_LinkPagamentoIntervalo: TDateTime read FWorkflow_LinkPagamentoIntervalo write SetWorkflow_LinkPagamentoIntervalo;
            //
            property Workflow_EmailHoraUltimaExecucao: TDateTime read FWorkflow_EmailHoraUltimaExecucao write SetWorkflow_EmailHoraUltimaExecucao;
            property Workflow_IntegracaoTotvsHoraUltimaExecucao: TDateTime read FWorkflow_IntegracaoTotvsHoraUltimaExecucao write SetWorkflow_IntegracaoTotvsHoraUltimaExecucao;
            property Worklfow_LinkPagamentoHoraUltimaExecucao: TDateTime read FWorklfow_LinkPagamentoHoraUltimaExecucao write SetWorklfow_LinkPagamentoHoraUltimaExecucao;
    end;

implementation

{ TConfig }

constructor TConfig.Create;
begin

end;

destructor TConfig.Destroy;
begin

    inherited;
end;

procedure TConfig.SetDataBase_DataBaseName(const Value: String);
begin
    FDataBase_DataBaseName := Value;
end;

procedure TConfig.SetDataBase_IPNumber(const Value: String);
begin
    FDataBase_IPNumber := Value;
end;

procedure TConfig.SetDataBase_IPWorkStation(const Value: String);
begin
    FDataBase_IPWorkStation := Value;
end;

procedure TConfig.SetDataBase_ProviderName(const Value: String);
begin
    FDataBase_ProviderName := Value;
end;

procedure TConfig.SetDataBase_ServerName(const Value: String);
begin
    FDataBase_ServerName := Value;
end;

procedure TConfig.SetDataBase_UserDataBase(const Value: String);
begin
    FDataBase_UserDataBase := Value;
end;

procedure TConfig.SetEmpresaStartCodigo(const Value: String);
begin
    FEmpresaStartCodigo := Value;
end;

procedure TConfig.SetFilialStartCodigo(const Value: String);
begin
    FFilialStartCodigo := Value;
end;

procedure TConfig.SetLogRequisicoes(const Value: Boolean);
begin
    FLogRequisicoes := Value;
end;

procedure TConfig.SetLogDataArquivoAtual(const Value: String);
begin
  FLogDataArquivoAtual := Value;
end;

procedure TConfig.SetLogDiretorio(const Value: String);
begin
    FLogDiretorio := Value;
end;

procedure TConfig.SetLogNomeArquivo(const Value: String);
begin
    FLogNomeArquivo := Value;
end;

procedure TConfig.SetWorkflow_EmailExecutar(const Value: Boolean);
begin
    FWorkflow_EmailExecutar := Value;
end;

procedure TConfig.SetWorkflow_EmailHoraUltimaExecucao(const Value: TDateTime);
begin
    FWorkflow_EmailHoraUltimaExecucao := Value;
end;

procedure TConfig.SetWorkflow_EmailIntervalo(const Value: TDateTime);
begin
    FWorkflow_EmailIntervalo := Value;
end;

procedure TConfig.SetWorkflow_IntegracaoTotvsExecutar(const Value: Boolean);
begin
    FWorkflow_IntegracaoTotvsExecutar := Value;
end;

procedure TConfig.SetWorkflow_IntegracaoTotvsHoraUltimaExecucao(const Value: TDateTime);
begin
    FWorkflow_IntegracaoTotvsHoraUltimaExecucao := Value;
end;

procedure TConfig.SetWorkflow_IntegracaoTotvsIntervalo(const Value: TDateTime);
begin
    FWorkflow_IntegracaoTotvsIntervalo := Value;
end;

procedure TConfig.SetWorkflow_LinkPagamentoExecutar(const Value: Boolean);
begin
    FWorkflow_LinkPagamentoExecutar := Value;
end;

procedure TConfig.SetWorkflow_LinkPagamentoIntervalo(const Value: TDateTime);
begin
    FWorkflow_LinkPagamentoIntervalo := Value;
end;

procedure TConfig.SetWorkflow_RotinasDiasSeguinte(const Value: Boolean);
begin
    FWorkflow_RotinasDiasSeguinte := Value;
end;

procedure TConfig.SetWorkflow_RotinasDiasSeguinteForcar(const Value: Boolean);
begin
    FWorkflow_RotinasDiasSeguinteForcar := Value;
end;

procedure TConfig.SetWorkflow_TempoLooping(const Value: integer);
begin
    FWorkflow_TempoLooping := Value;
end;

procedure TConfig.SetWorklfow_LinkPagamentoHoraUltimaExecucao(const Value: TDateTime);
begin
    FWorklfow_LinkPagamentoHoraUltimaExecucao := Value;
end;

end.
