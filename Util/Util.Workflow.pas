unit Util.Workflow;

interface

type TWorkflowUtil_Variaveis = Class
    public
        constructor Create;
        destructor Destroy; override;

        var
        TempoLooping: Integer;

        EmailExecutar:Boolean;
        EmailIntervalo: TDateTime;
        EmailHoraUltimaExecucao: TDateTime;

        IntegracaoTotvsExecutar: Boolean;
        IntegracaoTotvsIntervalo: TDateTime;
        IntegracaoTotvsHoraUltimaExecucao: TDateTime;

        LinkPagamentoExecutar: Boolean;
        LinkPagamentoIntervalo: TDateTime;
        LinkPagamentoHoraUltimaExecucao: TDateTime;

        RotinasDiasSeguinte: Boolean;
        RotinasDiasSeguinteForcar: Boolean;

        DataLog: String;
        //NomeArquivoLog: String;
End;

implementation

uses
  System.SysUtils;

{ TWorkflowUtil_Variaveis }

constructor TWorkflowUtil_Variaveis.Create;
begin
    Self.TempoLooping := 60000; // 1 minuto
    Self.EmailExecutar := False;
    Self.EmailIntervalo := Time;
    Self.EmailHoraUltimaExecucao := Time - StrToDateTime('00:05:00');

    Self.IntegracaoTotvsExecutar := False;
    Self.IntegracaoTotvsIntervalo := Time;
    Self.IntegracaoTotvsHoraUltimaExecucao :=  - StrToDateTime('00:05:00');

    Self.LinkPagamentoExecutar := False;
    Self.LinkPagamentoIntervalo := Time;
    Self.LinkPagamentoHoraUltimaExecucao :=  - StrToDateTime('00:30:00');

    Self.RotinasDiasSeguinte := True;
    Self.RotinasDiasSeguinteForcar := False;

    Self.DataLog := '';
//    Self.NomeArquivoLog := 'Log.txt';
end;

destructor TWorkflowUtil_Variaveis.Destroy;
begin

  inherited;
end;

end.
