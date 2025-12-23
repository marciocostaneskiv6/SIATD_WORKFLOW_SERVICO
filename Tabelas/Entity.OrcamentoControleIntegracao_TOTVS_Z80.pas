unit Entity.OrcamentoControleIntegracao_TOTVS_Z80;

interface

uses
    SimpleAttributes;

type

    [Tabela('Z80', 'TDAPIOrcamento/ControleIntegracaoSIATD_Z80', '')]
    TOrcamentoControleIntegracao_Z80_TOTVS = class
    private
        Frecno: Integer;
        Ffilial: String;
        ForcSZ3SIATD: String;
        ForcSZ3Protheus: String;
        FstatusSIATD: String;
        FstatusProtheus: String;
        Fdata: String;
        ForcSL1: String;
        FfaturadoProtheus: String;
        FtemReserva: String;
        procedure Setrecno(const Value: Integer);
        procedure Setfilial(const Value: String);
        procedure SetorcSZ3SIATD(const Value: String);
        procedure SetorcSZ3Protheus(const Value: String);
        procedure SetstatusSIATD(const Value: String);
        procedure SetstatusProtheus(const Value: String);
        procedure Setdata(const Value: String);
        procedure SetorcSL1(const Value: String);
        procedure SetfaturadoProtheus(const Value: String);
        procedure SettemReserva(const Value: String);
    public
        constructor Create;
        destructor Destroy; override;

        [Campo('R_E_C_N_O_', '', 'Recno', ''), PK, AutoInc]
        property recno: Integer read Frecno write Setrecno;
        //
        // [Campo('D_E_L_E_T_'), FormatAtt(1), Delete]
        // property delete: String read Fdelete write Setdelete;

        [Campo('Z80_FILIAL', '', 'Filial', ''), FormatAtt(2)]
        property filial: String read Ffilial write Setfilial;

        [Campo('Z80_ORCSIA', '', 'Orçamento SIATD', ''), FormatAtt(6)]
        property orcSZ3SIATD: String read ForcSZ3SIATD write SetorcSZ3SIATD;

        [Campo('Z80_ORC', '', 'Orçamento TOTVS', ''), FormatAtt(6)]
        property orcSZ3Protheus: String read ForcSZ3Protheus write SetorcSZ3Protheus;

        [Campo('Z80_SIATD', '', 'Status SIATD', ''), FormatAtt(2)]
        property statusSIATD: String read FstatusSIATD write SetstatusSIATD;

        [Campo('Z80_TOTVS', '', 'Status TOTVS', ''), FormatAtt(2)]
        property statusProtheus: String read FstatusProtheus write SetstatusProtheus;

        [Campo('Z80_DATA', '', 'Data gravação', ''), FormatAtt(8), DataTOTVS]
        property data: String read Fdata write Setdata;

        [Campo('Z80_L1_NUM', '', 'Orçamentos Caixa TOTVS', ''), FormatAtt(6)]
        property orcSL1: String read ForcSL1 write SetorcSL1;

        [Campo('STATUS_SL1', 'S|N| ', 'Faturado TOTVS', ''), FormatAtt(1)]
        property faturadoProtheus: String read FfaturadoProtheus write SetfaturadoProtheus;

        [Campo('TEMRESERVA_ESTOQUE', 'S|N| ', 'Tem reserva estoque', ''), FormatAtt(1)]
        property temReserva: String read FtemReserva write SettemReserva;
    end;

type
    TOrcamentoControleIntegracao_Z80_TOTVSLista = array of TOrcamentoControleIntegracao_Z80_TOTVS;

implementation

{ TOrcamentoControleIntegracao_Z80_TOTVS }

constructor TOrcamentoControleIntegracao_Z80_TOTVS.Create;
begin

end;

destructor TOrcamentoControleIntegracao_Z80_TOTVS.Destroy;
begin

    inherited;
end;

procedure TOrcamentoControleIntegracao_Z80_TOTVS.Setdata(const Value: String);
begin
    Fdata := Value;
end;

procedure TOrcamentoControleIntegracao_Z80_TOTVS.SetfaturadoProtheus(const Value: String);
begin
    FfaturadoProtheus := Value;
end;

procedure TOrcamentoControleIntegracao_Z80_TOTVS.Setfilial(const Value: String);
begin
    Ffilial := Value;
end;

procedure TOrcamentoControleIntegracao_Z80_TOTVS.SetorcSL1(const Value: String);
begin
    ForcSL1 := Value;
end;

procedure TOrcamentoControleIntegracao_Z80_TOTVS.SetorcSZ3Protheus(const Value: String);
begin
    ForcSZ3Protheus := Value;
end;

procedure TOrcamentoControleIntegracao_Z80_TOTVS.SetorcSZ3SIATD(const Value: String);
begin
    ForcSZ3SIATD := Value;
end;

procedure TOrcamentoControleIntegracao_Z80_TOTVS.Setrecno(const Value: Integer);
begin
    Frecno := Value;
end;

procedure TOrcamentoControleIntegracao_Z80_TOTVS.SetstatusProtheus(const Value: String);
begin
    FstatusProtheus := Value;
end;

procedure TOrcamentoControleIntegracao_Z80_TOTVS.SetstatusSIATD(const Value: String);
begin
    FstatusSIATD := Value;
end;

procedure TOrcamentoControleIntegracao_Z80_TOTVS.SettemReserva(const Value: String);
begin
    FtemReserva := Value;
end;

end.
