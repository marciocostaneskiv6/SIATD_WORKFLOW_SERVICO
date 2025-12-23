unit Entity.FuncionarioSIATD_ZM3;

interface

uses
    System.SysUtils, SimpleAttributes;

type

    [Tabela('ZM3', 'ZM3', '1'), OrderByTable('')]
    TFuncionario_ZM3 = class
        private
            FZM3_FILIAL: string;
            FZM3_MAT: string;
            FZM3_NOME: string;
            FZM3_SITFOL: string;
            FZM3_VEND: string;
            FD_E_L_E_T_: string;
            FR_E_C_N_O_: integer;
            FR_E_C_D_E_L_: integer;
            procedure SetZM3_FILIAL(const Value: string);
            procedure SetZM3_MAT(const Value: string);
            procedure SetZM3_NOME(const Value: string);
            procedure SetZM3_SITFOL(const Value: string);
            procedure SetZM3_VEND(const Value: string);
            procedure SetD_E_L_E_T_(const Value: string);
            procedure SetR_E_C_N_O_(const Value: integer);
            procedure SetR_E_C_D_E_L_(const Value: integer);
        public
            constructor Create();
            destructor Destroy; override;

            [Campo('ZM3_FILIAL', '', 'ZM3_FILIAL', ''), FormatAtt(2)]
            property ZM3_FILIAL: string read FZM3_FILIAL write SetZM3_FILIAL;

            [Campo('ZM3_MAT', '', 'ZM3_MAT', ''), FormatAtt(6)]
            property ZM3_MAT: string read FZM3_MAT write SetZM3_MAT;

            [Campo('ZM3_NOME', '', 'ZM3_NOME', ''), FormatAtt(30)]
            property ZM3_NOME: string read FZM3_NOME write SetZM3_NOME;

            [Campo('ZM3_SITFOL', '', 'ZM3_SITFOL', ''), FormatAtt(1)]
            property ZM3_SITFOL: string read FZM3_SITFOL write SetZM3_SITFOL;

            [Campo('ZM3_VEND', '', 'ZM3_VEND', ''), FormatAtt(6)]
            property ZM3_VEND: string read FZM3_VEND write SetZM3_VEND;

            [Campo('D_E_L_E_T_', '', 'D_E_L_E_T_', ''), FormatAtt(1), DeleteCampo]
            property D_E_L_E_T_: string read FD_E_L_E_T_ write SetD_E_L_E_T_;

            [Campo('R_E_C_N_O_', '', 'R_E_C_N_O_', ''), PK, AutoInc, NumberOnly]
            property R_E_C_N_O_: integer read FR_E_C_N_O_ write SetR_E_C_N_O_;

            [Campo('R_E_C_D_E_L_', '', 'R_E_C_D_E_L_', ''), FormatAtt(8, 0), NumberOnly]
            property R_E_C_D_E_L_: integer read FR_E_C_D_E_L_ write SetR_E_C_D_E_L_;

    end;

implementation

uses
    SimpleRTTI;

{ TFuncionario_ZM3 }

constructor TFuncionario_ZM3.Create();
begin

    TSimpleRTTI<TFuncionario_ZM3>.New(Self).CarregarValorPadrao(Self);

end;

destructor TFuncionario_ZM3.Destroy;
begin

    inherited;
end;

procedure TFuncionario_ZM3.SetZM3_FILIAL(const Value: string);
begin
    FZM3_FILIAL := Value;
end;

procedure TFuncionario_ZM3.SetZM3_MAT(const Value: string);
begin
    FZM3_MAT := Value;
end;

procedure TFuncionario_ZM3.SetZM3_NOME(const Value: string);
begin
    FZM3_NOME := Value;
end;

procedure TFuncionario_ZM3.SetZM3_SITFOL(const Value: string);
begin
    FZM3_SITFOL := Value;
end;

procedure TFuncionario_ZM3.SetZM3_VEND(const Value: string);
begin
    FZM3_VEND := Value;
end;

procedure TFuncionario_ZM3.SetD_E_L_E_T_(const Value: string);
begin
    FD_E_L_E_T_ := Value;
end;

procedure TFuncionario_ZM3.SetR_E_C_N_O_(const Value: integer);
begin
    FR_E_C_N_O_ := Value;
end;

procedure TFuncionario_ZM3.SetR_E_C_D_E_L_(const Value: integer);
begin
    FR_E_C_D_E_L_ := Value;
end;

end.
