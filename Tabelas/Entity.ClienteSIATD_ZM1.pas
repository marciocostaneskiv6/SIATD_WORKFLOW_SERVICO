unit Entity.ClienteSIATD_ZM1;

interface

uses
    System.SysUtils, SimpleAttributes;

type

    [Tabela('ZM1', 'ZM1', '1'), OrderByTable('')]
    TCliente_ZM1 = class
        private
            FZM1_FILIAL: string;
            FZM1_COD: string;
            FZM1_LOJA: string;
            FZM1_NOME: string;
            FZM1_CGC: string;
            FD_E_L_E_T_: string;
            FR_E_C_N_O_: integer;
            FR_E_C_D_E_L_: integer;
            procedure SetZM1_FILIAL(const Value: string);
            procedure SetZM1_COD(const Value: string);
            procedure SetZM1_LOJA(const Value: string);
            procedure SetZM1_NOME(const Value: string);
            procedure SetZM1_CGC(const Value: string);
            procedure SetD_E_L_E_T_(const Value: string);
            procedure SetR_E_C_N_O_(const Value: integer);
            procedure SetR_E_C_D_E_L_(const Value: integer);
        public
            constructor Create();
            destructor Destroy; override;

            [Campo('ZM1_FILIAL', '', 'ZM1_FILIAL', ''), FormatAtt(2)]
            property ZM1_FILIAL: string read FZM1_FILIAL write SetZM1_FILIAL;

            [Campo('ZM1_COD', '', 'ZM1_COD', ''), FormatAtt(6)]
            property ZM1_COD: string read FZM1_COD write SetZM1_COD;

            [Campo('ZM1_LOJA', '', 'ZM1_LOJA', ''), FormatAtt(2)]
            property ZM1_LOJA: string read FZM1_LOJA write SetZM1_LOJA;

            [Campo('ZM1_NOME', '', 'ZM1_NOME', ''), FormatAtt(65)]
            property ZM1_NOME: string read FZM1_NOME write SetZM1_NOME;

            [Campo('ZM1_CGC', '', 'ZM1_CGC', ''), FormatAtt(14)]
            property ZM1_CGC: string read FZM1_CGC write SetZM1_CGC;

            [Campo('D_E_L_E_T_', '', 'D_E_L_E_T_', ''), FormatAtt(1), DeleteCampo]
            property D_E_L_E_T_: string read FD_E_L_E_T_ write SetD_E_L_E_T_;

            [Campo('R_E_C_N_O_', '', 'R_E_C_N_O_', ''), PK, AutoInc, NumberOnly]
            property R_E_C_N_O_: integer read FR_E_C_N_O_ write SetR_E_C_N_O_;

            [Campo('R_E_C_D_E_L_', '', 'R_E_C_D_E_L_', ''), FormatAtt(8, 0), NumberOnly]
            property R_E_C_D_E_L_: integer read FR_E_C_D_E_L_ write SetR_E_C_D_E_L_;

    end;

type
    TCliente_ZM1_lista = array of TCliente_ZM1;

implementation

uses
    SimpleRTTI;

{ TCliente_ZM1 }

constructor TCliente_ZM1.Create();
begin

    TSimpleRTTI<TCliente_ZM1>.New(Self).CarregarValorPadrao(Self);

end;

destructor TCliente_ZM1.Destroy;
begin

    inherited;
end;

procedure TCliente_ZM1.SetZM1_FILIAL(const Value: string);
begin
    FZM1_FILIAL := Value;
end;

procedure TCliente_ZM1.SetZM1_COD(const Value: string);
begin
    FZM1_COD := Value;
end;

procedure TCliente_ZM1.SetZM1_LOJA(const Value: string);
begin
    FZM1_LOJA := Value;
end;

procedure TCliente_ZM1.SetZM1_NOME(const Value: string);
begin
    FZM1_NOME := Value;
end;

procedure TCliente_ZM1.SetZM1_CGC(const Value: string);
begin
    FZM1_CGC := Value;
end;

procedure TCliente_ZM1.SetD_E_L_E_T_(const Value: string);
begin
    FD_E_L_E_T_ := Value;
end;

procedure TCliente_ZM1.SetR_E_C_N_O_(const Value: integer);
begin
    FR_E_C_N_O_ := Value;
end;

procedure TCliente_ZM1.SetR_E_C_D_E_L_(const Value: integer);
begin
    FR_E_C_D_E_L_ := Value;
end;

end.
