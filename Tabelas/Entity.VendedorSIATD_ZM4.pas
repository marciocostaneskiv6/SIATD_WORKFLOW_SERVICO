unit Entity.VendedorSIATD_ZM4;

interface

uses
    System.SysUtils, SimpleAttributes;

type

    [Tabela('ZM4', 'ZM4', '1'), OrderByTable('')]
    TVendedor_ZM4 = class
        private
            FZM4_FILIAL: string;
            FZM4_COD: string;
            FZM4_NREDUZ: string;
            FZM4_TCOMIS: string;
            FZM4_NOME: string;
            FD_E_L_E_T_: string;
            FR_E_C_N_O_: integer;
            FR_E_C_D_E_L_: integer;
            procedure SetZM4_FILIAL(const Value: string);
            procedure SetZM4_COD(const Value: string);
            procedure SetZM4_NREDUZ(const Value: string);
            procedure SetZM4_TCOMIS(const Value: string);
            procedure SetZM4_NOME(const Value: string);
            procedure SetD_E_L_E_T_(const Value: string);
            procedure SetR_E_C_N_O_(const Value: integer);
            procedure SetR_E_C_D_E_L_(const Value: integer);
        public
            constructor Create();
            destructor Destroy; override;

            [Campo('ZM4_FILIAL', '', 'ZM4_FILIAL', ''), FormatAtt(2)]
            property ZM4_FILIAL: string read FZM4_FILIAL write SetZM4_FILIAL;

            [Campo('ZM4_COD', '', 'ZM4_COD', ''), FormatAtt(6)]
            property ZM4_COD: string read FZM4_COD write SetZM4_COD;

            [Campo('ZM4_NREDUZ', '', 'ZM4_NREDUZ', ''), FormatAtt(15)]
            property ZM4_NREDUZ: string read FZM4_NREDUZ write SetZM4_NREDUZ;

            [Campo('ZM4_TCOMIS', '', 'ZM4_TCOMIS', ''), FormatAtt(10)]
            property ZM4_TCOMIS: string read FZM4_TCOMIS write SetZM4_TCOMIS;

            [Campo('ZM4_NOME', '', 'ZM4_NOME', ''), FormatAtt(40)]
            property ZM4_NOME: string read FZM4_NOME write SetZM4_NOME;

            [Campo('D_E_L_E_T_', '', 'D_E_L_E_T_', ''), FormatAtt(1), DeleteCampo]
            property D_E_L_E_T_: string read FD_E_L_E_T_ write SetD_E_L_E_T_;

            [Campo('R_E_C_N_O_', '', 'R_E_C_N_O_', ''), PK, AutoInc, NumberOnly]
            property R_E_C_N_O_: integer read FR_E_C_N_O_ write SetR_E_C_N_O_;

            [Campo('R_E_C_D_E_L_', '', 'R_E_C_D_E_L_', ''), FormatAtt(8, 0), NumberOnly]
            property R_E_C_D_E_L_: integer read FR_E_C_D_E_L_ write SetR_E_C_D_E_L_;

    end;

type
    TVendedor_ZM4_lista = array of TVendedor_ZM4;

implementation

uses
    SimpleRTTI;

{ TVendedor_ZM4 }

constructor TVendedor_ZM4.Create();
begin

    TSimpleRTTI<TVendedor_ZM4>.New(Self).CarregarValorPadrao(Self);

end;

destructor TVendedor_ZM4.Destroy;
begin

    inherited;
end;

procedure TVendedor_ZM4.SetZM4_FILIAL(const Value: string);
begin
    FZM4_FILIAL := Value;
end;

procedure TVendedor_ZM4.SetZM4_COD(const Value: string);
begin
    FZM4_COD := Value;
end;

procedure TVendedor_ZM4.SetZM4_NREDUZ(const Value: string);
begin
    FZM4_NREDUZ := Value;
end;

procedure TVendedor_ZM4.SetZM4_TCOMIS(const Value: string);
begin
    FZM4_TCOMIS := Value;
end;

procedure TVendedor_ZM4.SetZM4_NOME(const Value: string);
begin
    FZM4_NOME := Value;
end;

procedure TVendedor_ZM4.SetD_E_L_E_T_(const Value: string);
begin
    FD_E_L_E_T_ := Value;
end;

procedure TVendedor_ZM4.SetR_E_C_N_O_(const Value: integer);
begin
    FR_E_C_N_O_ := Value;
end;

procedure TVendedor_ZM4.SetR_E_C_D_E_L_(const Value: integer);
begin
    FR_E_C_D_E_L_ := Value;
end;

end.
