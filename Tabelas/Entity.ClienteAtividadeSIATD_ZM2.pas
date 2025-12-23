unit Entity.ClienteAtividadeSIATD_ZM2;

interface

uses
    System.SysUtils, SimpleAttributes;

type

    [Tabela('ZM2', 'ZM2', '1'), OrderByTable('')]
    TClienteAtividade_ZM2 = class
        private
            FZM2_FILIAL: string;
            FZM2_COD: string;
            FZM2_ATIVID: string;
            FD_E_L_E_T_: string;
            FR_E_C_N_O_: integer;
            FR_E_C_D_E_L_: integer;
            procedure SetZM2_FILIAL(const Value: string);
            procedure SetZM2_COD(const Value: string);
            procedure SetZM2_ATIVID(const Value: string);
            procedure SetD_E_L_E_T_(const Value: string);
            procedure SetR_E_C_N_O_(const Value: integer);
            procedure SetR_E_C_D_E_L_(const Value: integer);
        public
            constructor Create();
            destructor Destroy; override;

            [Campo('ZM2_FILIAL', '', 'ZM2_FILIAL', ''), FormatAtt(2)]
            property ZM2_FILIAL: string read FZM2_FILIAL write SetZM2_FILIAL;

            [Campo('ZM2_COD', '', 'ZM2_COD', ''), FormatAtt(5)]
            property ZM2_COD: string read FZM2_COD write SetZM2_COD;

            [Campo('ZM2_ATIVID', '', 'ZM2_ATIVID', ''), FormatAtt(23)]
            property ZM2_ATIVID: string read FZM2_ATIVID write SetZM2_ATIVID;

            [Campo('D_E_L_E_T_', '', 'D_E_L_E_T_', ''), FormatAtt(1), DeleteCampo]
            property D_E_L_E_T_: string read FD_E_L_E_T_ write SetD_E_L_E_T_;

            [Campo('R_E_C_N_O_', '', 'R_E_C_N_O_', ''), PK, AutoInc, NumberOnly]
            property R_E_C_N_O_: integer read FR_E_C_N_O_ write SetR_E_C_N_O_;

            [Campo('R_E_C_D_E_L_', '', 'R_E_C_D_E_L_', ''), FormatAtt(8, 0), NumberOnly]
            property R_E_C_D_E_L_: integer read FR_E_C_D_E_L_ write SetR_E_C_D_E_L_;

    end;

type
    TClienteAtividade_ZM2_lista = array of TClienteAtividade_ZM2;

implementation

uses
    SimpleRTTI;

{ TClienteAtividade_ZM2 }

constructor TClienteAtividade_ZM2.Create();
begin

    TSimpleRTTI<TClienteAtividade_ZM2>.New(Self).CarregarValorPadrao(Self);

end;

destructor TClienteAtividade_ZM2.Destroy;
begin

    inherited;
end;

procedure TClienteAtividade_ZM2.SetZM2_FILIAL(const Value: string);
begin
    FZM2_FILIAL := Value;
end;

procedure TClienteAtividade_ZM2.SetZM2_COD(const Value: string);
begin
    FZM2_COD := Value;
end;

procedure TClienteAtividade_ZM2.SetZM2_ATIVID(const Value: string);
begin
    FZM2_ATIVID := Value;
end;

procedure TClienteAtividade_ZM2.SetD_E_L_E_T_(const Value: string);
begin
    FD_E_L_E_T_ := Value;
end;

procedure TClienteAtividade_ZM2.SetR_E_C_N_O_(const Value: integer);
begin
    FR_E_C_N_O_ := Value;
end;

procedure TClienteAtividade_ZM2.SetR_E_C_D_E_L_(const Value: integer);
begin
    FR_E_C_D_E_L_ := Value;
end;

end.
