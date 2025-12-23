unit Entity.ProdutoGrupoTributacaoSIATD_ZM6;

interface

uses
    System.SysUtils, SimpleAttributes;

type

    [Tabela('ZM6', 'ZM6', '1'), OrderByTable('')]
    TProdutoGrupoTributacao_ZM6 = class
        private
            FZM6_FILIAL: string;
            FZM6_UF: string;
            FZM6_UFDEST: string;
            FZM6_PICM: currency;
            FD_E_L_E_T_: string;
            FR_E_C_N_O_: integer;
            FR_E_C_D_E_L_: integer;
            procedure SetZM6_FILIAL(const Value: string);
            procedure SetZM6_UF(const Value: string);
            procedure SetZM6_UFDEST(const Value: string);
            procedure SetZM6_PICM(const Value: currency);
            procedure SetD_E_L_E_T_(const Value: string);
            procedure SetR_E_C_N_O_(const Value: integer);
            procedure SetR_E_C_D_E_L_(const Value: integer);
        public
            constructor Create();
            destructor Destroy; override;

            [Campo('ZM6_FILIAL', '', 'ZM6_FILIAL', ''), FormatAtt(2)]
            property ZM6_FILIAL: string read FZM6_FILIAL write SetZM6_FILIAL;

            [Campo('ZM6_UF', '', 'ZM6_UF', ''), FormatAtt(5)]
            property ZM6_UF: string read FZM6_UF write SetZM6_UF;

            [Campo('ZM6_UFDEST', '', 'ZM6_UFDEST', ''), FormatAtt(2)]
            property ZM6_UFDEST: string read FZM6_UFDEST write SetZM6_UFDEST;

            [Campo('ZM6_PICM', '', 'ZM6_PICM', ''), FormatAtt(15, 2), NumberOnly]
            property ZM6_PICM: currency read FZM6_PICM write SetZM6_PICM;

            [Campo('D_E_L_E_T_', '', 'D_E_L_E_T_', ''), FormatAtt(1), DeleteCampo]
            property D_E_L_E_T_: string read FD_E_L_E_T_ write SetD_E_L_E_T_;

            [Campo('R_E_C_N_O_', '', 'R_E_C_N_O_', ''), PK, AutoInc, NumberOnly]
            property R_E_C_N_O_: integer read FR_E_C_N_O_ write SetR_E_C_N_O_;

            [Campo('R_E_C_D_E_L_', '', 'R_E_C_D_E_L_', ''), FormatAtt(8, 0), NumberOnly]
            property R_E_C_D_E_L_: integer read FR_E_C_D_E_L_ write SetR_E_C_D_E_L_;

    end;

type
    TProdutoGrupoTributacao_ZM6_lista = array of TProdutoGrupoTributacao_ZM6;

implementation

uses
    SimpleRTTI;

{ TProdutoGrupoTributacao_ZM6 }

constructor TProdutoGrupoTributacao_ZM6.Create();
begin

    TSimpleRTTI<TProdutoGrupoTributacao_ZM6>.New(Self).CarregarValorPadrao(Self);

end;

destructor TProdutoGrupoTributacao_ZM6.Destroy;
begin

    inherited;
end;

procedure TProdutoGrupoTributacao_ZM6.SetZM6_FILIAL(const Value: string);
begin
    FZM6_FILIAL := Value;
end;

procedure TProdutoGrupoTributacao_ZM6.SetZM6_UF(const Value: string);
begin
    FZM6_UF := Value;
end;

procedure TProdutoGrupoTributacao_ZM6.SetZM6_UFDEST(const Value: string);
begin
    FZM6_UFDEST := Value;
end;

procedure TProdutoGrupoTributacao_ZM6.SetZM6_PICM(const Value: currency);
begin
    FZM6_PICM := Value;
end;

procedure TProdutoGrupoTributacao_ZM6.SetD_E_L_E_T_(const Value: string);
begin
    FD_E_L_E_T_ := Value;
end;

procedure TProdutoGrupoTributacao_ZM6.SetR_E_C_N_O_(const Value: integer);
begin
    FR_E_C_N_O_ := Value;
end;

procedure TProdutoGrupoTributacao_ZM6.SetR_E_C_D_E_L_(const Value: integer);
begin
    FR_E_C_D_E_L_ := Value;
end;

end.
