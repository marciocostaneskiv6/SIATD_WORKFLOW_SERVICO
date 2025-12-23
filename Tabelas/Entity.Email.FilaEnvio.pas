unit Entity.Email.FilaEnvio;

Interface

uses
    SimpleAttributes;

type

    [Tabela('ZA2', 'ZA2', '1'), OrderByTable('ZA2_STATUS')]
    TEmailFilaEnvioZA2 = class
        private
            FR_E_C_N_O_: integer;
            FZA2_EMAIL: string;
            FZA2_CC: string;
            FZA2_ASSUNT: string;
            FZA2_CORPO: string;
            FZA2_STATUS: string;
            FZA2_TOKEN: string;
            FZA2_ORC: string;
            FZA2_FILIAL: string;
            FD_E_L_E_T_: string;
            procedure SetR_E_C_N_O_(const Value: integer);
            procedure SetZA2_EMAIL(const Value: string);
            procedure SetZA2_CC(const Value: string);
            procedure SetZA2_ASSUNT(const Value: string);
            procedure SetZA2_CORPO(const Value: string);
            procedure SetZA2_STATUS(const Value: string);
            procedure SetZA2_TOKEN(const Value: string);
            procedure SetZA2_ORC(const Value: string);
            procedure SetZA2_FILIAL(const Value: string);
            procedure SetD_E_L_E_T_(const Value: string);
        public
            constructor Create();
            destructor Destroy; override;

            [Campo('R_E_C_N_O_', '', 'R_E_C_N_O_', ''), PK, AutoInc, NumberOnly]
            property R_E_C_N_O_: integer read FR_E_C_N_O_ write SetR_E_C_N_O_;

            [Campo('ZA2_EMAIL', '', 'ZA2_EMAIL', ''), FormatAtt(200)]
            property ZA2_EMAIL: string read FZA2_EMAIL write SetZA2_EMAIL;

            [Campo('ZA2_CC', '', 'ZA2_CC', ''), FormatAtt(200)]
            property ZA2_CC: string read FZA2_CC write SetZA2_CC;

            [Campo('ZA2_ASSUNT', '', 'ZA2_ASSUNT', ''), FormatAtt(100)]
            property ZA2_ASSUNT: string read FZA2_ASSUNT write SetZA2_ASSUNT;

            [Campo('ZA2_CORPO', '', 'ZA2_CORPO', ''), FormatAtt(-1)]
            property ZA2_CORPO: string read FZA2_CORPO write SetZA2_CORPO;

            [Campo('ZA2_STATUS', '', 'ZA2_STATUS', ''), FormatAtt(10)]
            property ZA2_STATUS: string read FZA2_STATUS write SetZA2_STATUS;

            [Campo('ZA2_TOKEN', '', 'ZA2_TOKEN', ''), FormatAtt(6)]
            property ZA2_TOKEN: string read FZA2_TOKEN write SetZA2_TOKEN;

            [Campo('ZA2_ORC', '', 'ZA2_ORC', ''), FormatAtt(6)]
            property ZA2_ORC: string read FZA2_ORC write SetZA2_ORC;

            [Campo('ZA2_FILIAL', '', 'ZA2_FILIAL', ''), FormatAtt(2)]
            property ZA2_FILIAL: string read FZA2_FILIAL write SetZA2_FILIAL;

            [Campo('D_E_L_E_T_', '', 'D_E_L_E_T_', ''), FormatAtt(1), DeleteCampo]
            property D_E_L_E_T_: string read FD_E_L_E_T_ write SetD_E_L_E_T_;

    end;

type
    TEmailFilaEnvioZA2_lista = array of TEmailFilaEnvioZA2;

implementation

uses
    SimpleRTTI, System.SysUtils;

{ TEmailFilaEnvioZA2 }

constructor TEmailFilaEnvioZA2.Create();
begin

    TSimpleRTTI<TEmailFilaEnvioZA2>.New(Self).CarregarValorPadrao(Self);

end;

destructor TEmailFilaEnvioZA2.Destroy;
begin

    inherited;
end;

procedure TEmailFilaEnvioZA2.SetR_E_C_N_O_(const Value: integer);
begin
    FR_E_C_N_O_ := Value;
end;

procedure TEmailFilaEnvioZA2.SetZA2_EMAIL(const Value: string);
begin
    FZA2_EMAIL := Value;
end;

procedure TEmailFilaEnvioZA2.SetZA2_CC(const Value: string);
begin
    FZA2_CC := Value;
end;

procedure TEmailFilaEnvioZA2.SetZA2_ASSUNT(const Value: string);
begin
    FZA2_ASSUNT := Value;
end;

procedure TEmailFilaEnvioZA2.SetZA2_CORPO(const Value: string);
begin
    FZA2_CORPO := Value;
end;

procedure TEmailFilaEnvioZA2.SetZA2_STATUS(const Value: string);
begin
    FZA2_STATUS := Value;
end;

procedure TEmailFilaEnvioZA2.SetZA2_TOKEN(const Value: string);
begin
    FZA2_TOKEN := Value;
end;

procedure TEmailFilaEnvioZA2.SetZA2_ORC(const Value: string);
begin
    FZA2_ORC := Value;
end;

procedure TEmailFilaEnvioZA2.SetZA2_FILIAL(const Value: string);
begin
    FZA2_FILIAL := Value;
end;

procedure TEmailFilaEnvioZA2.SetD_E_L_E_T_(const Value: string);
begin
    FD_E_L_E_T_ := Value;
end;

end.
