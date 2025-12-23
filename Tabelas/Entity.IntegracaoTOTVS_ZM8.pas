unit Entity.IntegracaoTOTVS_ZM8;

interface

uses
    System.SysUtils, SimpleAttributes;

type

    [Tabela('ZM8', 'ZM8', '1'), OrderByTable('ZM8_FILIAL;ZM8_SITUA;R_E_C_N_O_'), XmlAlteracaoPorRecLock]
    TIntegracaoTOTVS_ZM8 = class
        private
            FZM8_FILIAL: string;
            FZM8_TABELA: string;
            FZM8_RECNO: integer;
            FZM8_TIPO: string;
            FZM8_SITUA: string;
            // FD_E_L_E_T_: string;
            FR_E_C_N_O_: Integer;
            // FR_E_C_D_E_L_: Integer;
            procedure SetZM8_FILIAL(const Value: string);
            procedure SetZM8_TABELA(const Value: string);
            procedure SetZM8_RECNO(const Value: integer);
            procedure SetZM8_TIPO(const Value: string);
            procedure SetZM8_SITUA(const Value: string);
            // procedure SetD_E_L_E_T_(const Value: string);
            procedure SetR_E_C_N_O_(const Value: Integer);
            // procedure SetR_E_C_D_E_L_(const Value: Integer);
        public
            constructor Create();
            destructor Destroy; override;

            [Campo('ZM8_FILIAL', '', 'ZM8_FILIAL', ''), FormatAtt(2)]
            property ZM8_FILIAL: string read FZM8_FILIAL write SetZM8_FILIAL;

            [Campo('ZM8_TABELA', '', 'ZM8_TABELA', ''), FormatAtt(20)]
            property ZM8_TABELA: string read FZM8_TABELA write SetZM8_TABELA;

            [Campo('ZM8_RECNO', '', 'ZM8_RECNO', ''), NumberOnly, FormatAtt(15,0)]
            property ZM8_RECNO: integer read FZM8_RECNO write SetZM8_RECNO;

            [Campo('ZM8_TIPO', '', 'ZM8_TIPO', ''), FormatAtt(1)]
            property ZM8_TIPO: string read FZM8_TIPO write SetZM8_TIPO;

            [Campo('ZM8_SITUA', '', 'ZM8_SITUA', ''), FormatAtt(2)]
            property ZM8_SITUA: string read FZM8_SITUA write SetZM8_SITUA;

            // [Campo('D_E_L_E_T_', '', 'D_E_L_E_T_', ''), FormatAtt(1), DeleteCampo]
            // property D_E_L_E_T_: string read FD_E_L_E_T_ write SetD_E_L_E_T_;

            [Campo('R_E_C_N_O_', '', 'R_E_C_N_O_', ''), PK, AutoInc, NumberOnly, XmlFiltro]
            property R_E_C_N_O_: Integer read FR_E_C_N_O_ write SetR_E_C_N_O_;

            // property R_E_C_D_E_L_: Integer read FR_E_C_D_E_L_ write SetR_E_C_D_E_L_;

    end;

type
    TIntegracaoTOTVS_ZM8_lista = array of TIntegracaoTOTVS_ZM8;

implementation

uses
    SimpleRTTI;

{ TIntegracaoTOTVS_ZM8 }

constructor TIntegracaoTOTVS_ZM8.Create();
begin

    TSimpleRTTI<TIntegracaoTOTVS_ZM8>.New(Self).CarregarValorPadrao(Self);

end;

destructor TIntegracaoTOTVS_ZM8.Destroy;
begin

    inherited;
end;

procedure TIntegracaoTOTVS_ZM8.SetZM8_FILIAL(const Value: string);
begin
    FZM8_FILIAL := Value;
end;

procedure TIntegracaoTOTVS_ZM8.SetZM8_TABELA(const Value: string);
begin
    FZM8_TABELA := Value;
end;

procedure TIntegracaoTOTVS_ZM8.SetZM8_RECNO(const Value: integer);
begin
    FZM8_RECNO := Value;
end;

procedure TIntegracaoTOTVS_ZM8.SetZM8_TIPO(const Value: string);
begin
    FZM8_TIPO := Value;
end;

procedure TIntegracaoTOTVS_ZM8.SetZM8_SITUA(const Value: string);
begin
    FZM8_SITUA := Value;
end;

procedure TIntegracaoTOTVS_ZM8.SetR_E_C_N_O_(const Value: Integer);
begin
    FR_E_C_N_O_ := Value;
end;

end.
