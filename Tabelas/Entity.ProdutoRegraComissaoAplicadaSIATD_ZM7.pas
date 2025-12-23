unit Entity.ProdutoRegraComissaoAplicadaSIATD_ZM7;

interface

uses
    System.SysUtils, SimpleAttributes;

type

    [Tabela('ZM7', 'ZM7', '1'), OrderByTable('')]
    TProdutoRegraComissaAplicada_ZM7 = class
        private
            FZM7_FILIAL: string;
            FZM7_NUMERO: string;
            FZM7_ITENS: string;
            FZM7_PZINIC: currency;
            FZM7_PZFIM: currency;
            FZM7_VLINIC: currency;
            FZM7_VLFIM: currency;
            FZM7_FATOR: currency;
            FD_E_L_E_T_: string;
            FR_E_C_N_O_: integer;
            FR_E_C_D_E_L_: integer;
            procedure SetZM7_FILIAL(const Value: string);
            procedure SetZM7_NUMERO(const Value: string);
            procedure SetZM7_ITENS(const Value: string);
            procedure SetZM7_PZINIC(const Value: currency);
            procedure SetZM7_PZFIM(const Value: currency);
            procedure SetZM7_VLINIC(const Value: currency);
            procedure SetZM7_VLFIM(const Value: currency);
            procedure SetZM7_FATOR(const Value: currency);
            procedure SetD_E_L_E_T_(const Value: string);
            procedure SetR_E_C_N_O_(const Value: integer);
            procedure SetR_E_C_D_E_L_(const Value: integer);
        public
            constructor Create();
            destructor Destroy; override;

            [Campo('ZM7_FILIAL', '', 'ZM7_FILIAL', ''), FormatAtt(2)]
            property ZM7_FILIAL: string read FZM7_FILIAL write SetZM7_FILIAL;

            [Campo('ZM7_NUMERO', '', 'ZM7_NUMERO', ''), FormatAtt(6)]
            property ZM7_NUMERO: string read FZM7_NUMERO write SetZM7_NUMERO;

            [Campo('ZM7_ITENS', '', 'ZM7_ITENS', ''), FormatAtt(3)]
            property ZM7_ITENS: string read FZM7_ITENS write SetZM7_ITENS;

            [Campo('ZM7_PZINIC', '', 'ZM7_PZINIC', ''), FormatAtt(15, 2), NumberOnly]
            property ZM7_PZINIC: currency read FZM7_PZINIC write SetZM7_PZINIC;

            [Campo('ZM7_PZFIM', '', 'ZM7_PZFIM', ''), FormatAtt(15, 2), NumberOnly]
            property ZM7_PZFIM: currency read FZM7_PZFIM write SetZM7_PZFIM;

            [Campo('ZM7_VLINIC', '', 'ZM7_VLINIC', ''), FormatAtt(15, 2), NumberOnly]
            property ZM7_VLINIC: currency read FZM7_VLINIC write SetZM7_VLINIC;

            [Campo('ZM7_VLFIM', '', 'ZM7_VLFIM', ''), FormatAtt(15, 2), NumberOnly]
            property ZM7_VLFIM: currency read FZM7_VLFIM write SetZM7_VLFIM;

            [Campo('ZM7_FATOR', '', 'ZM7_FATOR', ''), FormatAtt(15, 2), NumberOnly]
            property ZM7_FATOR: currency read FZM7_FATOR write SetZM7_FATOR;

            [Campo('D_E_L_E_T_', '', 'D_E_L_E_T_', ''), FormatAtt(1), DeleteCampo]
            property D_E_L_E_T_: string read FD_E_L_E_T_ write SetD_E_L_E_T_;

            [Campo('R_E_C_N_O_', '', 'R_E_C_N_O_', ''), PK, AutoInc, NumberOnly]
            property R_E_C_N_O_: integer read FR_E_C_N_O_ write SetR_E_C_N_O_;

            [Campo('R_E_C_D_E_L_', '', 'R_E_C_D_E_L_', ''), FormatAtt(8, 0), NumberOnly]
            property R_E_C_D_E_L_: integer read FR_E_C_D_E_L_ write SetR_E_C_D_E_L_;

    end;

type
    TProdutoRegraComissaAplicada_ZM7_lista = array of TProdutoRegraComissaAplicada_ZM7;

implementation

uses
    SimpleRTTI;

{ TProdutoRegraComissaAplicada_ZM7 }

constructor TProdutoRegraComissaAplicada_ZM7.Create();
begin

    TSimpleRTTI<TProdutoRegraComissaAplicada_ZM7>.New(Self).CarregarValorPadrao(Self);

end;

destructor TProdutoRegraComissaAplicada_ZM7.Destroy;
begin

    inherited;
end;

procedure TProdutoRegraComissaAplicada_ZM7.SetZM7_FILIAL(const Value: string);
begin
    FZM7_FILIAL := Value;
end;

procedure TProdutoRegraComissaAplicada_ZM7.SetZM7_NUMERO(const Value: string);
begin
    FZM7_NUMERO := Value;
end;

procedure TProdutoRegraComissaAplicada_ZM7.SetZM7_ITENS(const Value: string);
begin
    FZM7_ITENS := Value;
end;

procedure TProdutoRegraComissaAplicada_ZM7.SetZM7_PZINIC(const Value: currency);
begin
    FZM7_PZINIC := Value;
end;

procedure TProdutoRegraComissaAplicada_ZM7.SetZM7_PZFIM(const Value: currency);
begin
    FZM7_PZFIM := Value;
end;

procedure TProdutoRegraComissaAplicada_ZM7.SetZM7_VLINIC(const Value: currency);
begin
    FZM7_VLINIC := Value;
end;

procedure TProdutoRegraComissaAplicada_ZM7.SetZM7_VLFIM(const Value: currency);
begin
    FZM7_VLFIM := Value;
end;

procedure TProdutoRegraComissaAplicada_ZM7.SetZM7_FATOR(const Value: currency);
begin
    FZM7_FATOR := Value;
end;

procedure TProdutoRegraComissaAplicada_ZM7.SetD_E_L_E_T_(const Value: string);
begin
    FD_E_L_E_T_ := Value;
end;

procedure TProdutoRegraComissaAplicada_ZM7.SetR_E_C_N_O_(const Value: integer);
begin
    FR_E_C_N_O_ := Value;
end;

procedure TProdutoRegraComissaAplicada_ZM7.SetR_E_C_D_E_L_(const Value: integer);
begin
    FR_E_C_D_E_L_ := Value;
end;

end.
