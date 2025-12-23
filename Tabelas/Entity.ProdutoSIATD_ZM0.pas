unit Entity.ProdutoSIATD_ZM0;

interface

uses
    System.SysUtils, SimpleAttributes;

type

    [Tabela('ZM0', 'ZM0', '1'), OrderByTable('')]
    TProduto_ZM0 = class
        private
            FZM0_FILIAL: string;
            FZM0_COD: string;
            FZM0_DESC: string;
            FZM0_ATVDA: string;
            FZM0_MSBLQL: string;
            FZM0_TDTIPO: string;
            FZM0_FAMIL: string;
            FZM0_GRPO: string;
            FZM0_SGRUPO: string;
            FZM0_FABRIC: string;
            FZM0_PESO: currency;
            FZM0_TDLIN: string;
            FZM0_PROETD: string;
            FZM0_STATUS: string;
            FD_E_L_E_T_: string;
            FR_E_C_N_O_: integer;
            FR_E_C_D_E_L_: integer;
            procedure SetZM0_FILIAL(const Value: string);
            procedure SetZM0_COD(const Value: string);
            procedure SetZM0_DESC(const Value: string);
            procedure SetZM0_ATVDA(const Value: string);
            procedure SetZM0_MSBLQL(const Value: string);
            procedure SetZM0_TDTIPO(const Value: string);
            procedure SetZM0_FAMIL(const Value: string);
            procedure SetZM0_GRPO(const Value: string);
            procedure SetZM0_SGRUPO(const Value: string);
            procedure SetZM0_FABRIC(const Value: string);
            procedure SetZM0_PESO(const Value: currency);
            procedure SetZM0_TDLIN(const Value: string);
            procedure SetZM0_PROETD(const Value: string);
            procedure SetZM0_STATUS(const Value: string);
            procedure SetD_E_L_E_T_(const Value: string);
            procedure SetR_E_C_N_O_(const Value: integer);
            procedure SetR_E_C_D_E_L_(const Value: integer);
        public
            constructor Create();
            destructor Destroy; override;

            [Campo('ZM0_FILIAL', '', 'ZM0_FILIAL', ''), FormatAtt(2)]
            property ZM0_FILIAL: string read FZM0_FILIAL write SetZM0_FILIAL;

            [Campo('ZM0_COD', '', 'ZM0_COD', ''), FormatAtt(15)]
            property ZM0_COD: string read FZM0_COD write SetZM0_COD;

            [Campo('ZM0_DESC', '', 'ZM0_DESC', ''), FormatAtt(60)]
            property ZM0_DESC: string read FZM0_DESC write SetZM0_DESC;

            [Campo('ZM0_ATVDA', 'S|N| ', 'ZM0_ATVDA', ''), FormatAtt(1)]
            property ZM0_ATVDA: string read FZM0_ATVDA write SetZM0_ATVDA;

            // '1=Sim', '2=Não'
            [Campo('ZM0_MSBLQL', '1|2| ', 'ZM0_MSBLQL', '2'), FormatAtt(1)]
            property ZM0_MSBLQL: string read FZM0_MSBLQL write SetZM0_MSBLQL;

            // '1=Normal', '2=SelfColor', '3=Hidrometro', '4=Curso', '5=Seguro'
            [Campo('ZM0_TDTIPO', '1|2|3|4|5| ', 'ZM0_TDTIPO', ''), FormatAtt(1)]
            property ZM0_TDTIPO: string read FZM0_TDTIPO write SetZM0_TDTIPO;

            [Campo('ZM0_FAMIL', '', 'ZM0_FAMIL', ''), FormatAtt(3)]
            property ZM0_FAMIL: string read FZM0_FAMIL write SetZM0_FAMIL;

            [Campo('ZM0_GRPO', '', 'ZM0_GRPO', ''), FormatAtt(3)]
            property ZM0_GRPO: string read FZM0_GRPO write SetZM0_GRPO;

            [Campo('ZM0_SGRUPO', '', 'ZM0_SGRUPO', ''), FormatAtt(3)]
            property ZM0_SGRUPO: string read FZM0_SGRUPO write SetZM0_SGRUPO;

            [Campo('ZM0_FABRIC', '', 'ZM0_FABRIC', ''), FormatAtt(20)]
            property ZM0_FABRIC: string read FZM0_FABRIC write SetZM0_FABRIC;

            [Campo('ZM0_PESO', '', 'ZM0_PESO', ''), FormatAtt(15, 2), NumberOnly]
            property ZM0_PESO: currency read FZM0_PESO write SetZM0_PESO;

            [Campo('ZM0_TDLIN', 'S|N| ', 'ZM0_TDLIN', ''), FormatAtt(1)]
            property ZM0_TDLIN: string read FZM0_TDLIN write SetZM0_TDLIN;

            [Campo('ZM0_PROETD', 'S|N| ', 'ZM0_PROETD', ''), FormatAtt(1)]
            property ZM0_PROETD: string read FZM0_PROETD write SetZM0_PROETD;

            [Campo('ZM0_STATUS', '', 'ZM0_STATUS', ''), FormatAtt(50)]
            property ZM0_STATUS: string read FZM0_STATUS write SetZM0_STATUS;

            [Campo('D_E_L_E_T_', '', 'D_E_L_E_T_', ''), FormatAtt(1), DeleteCampo]
            property D_E_L_E_T_: string read FD_E_L_E_T_ write SetD_E_L_E_T_;

            [Campo('R_E_C_N_O_', '', 'R_E_C_N_O_', ''), PK, AutoInc, NumberOnly]
            property R_E_C_N_O_: integer read FR_E_C_N_O_ write SetR_E_C_N_O_;

            [Campo('R_E_C_D_E_L_', '', 'R_E_C_D_E_L_', ''), FormatAtt(8, 0), NumberOnly]
            property R_E_C_D_E_L_: integer read FR_E_C_D_E_L_ write SetR_E_C_D_E_L_;

    end;

type
    TProduto_ZM0_lista = array of TProduto_ZM0;

implementation

uses
    SimpleRTTI;

{ TProduto_ZM0 }

constructor TProduto_ZM0.Create();
begin

    TSimpleRTTI<TProduto_ZM0>.New(Self).CarregarValorPadrao(Self);

end;

destructor TProduto_ZM0.Destroy;
begin

    inherited;
end;

procedure TProduto_ZM0.SetZM0_FILIAL(const Value: string);
begin
    FZM0_FILIAL := Value;
end;

procedure TProduto_ZM0.SetZM0_COD(const Value: string);
begin
    FZM0_COD := Value;
end;

procedure TProduto_ZM0.SetZM0_DESC(const Value: string);
begin
    FZM0_DESC := Value;
end;

procedure TProduto_ZM0.SetZM0_ATVDA(const Value: string);
begin
    FZM0_ATVDA := Value;
end;

procedure TProduto_ZM0.SetZM0_MSBLQL(const Value: string);
begin
    FZM0_MSBLQL := Value;
end;

procedure TProduto_ZM0.SetZM0_TDTIPO(const Value: string);
begin
    FZM0_TDTIPO := Value;
end;

procedure TProduto_ZM0.SetZM0_FAMIL(const Value: string);
begin
    FZM0_FAMIL := Value;
end;

procedure TProduto_ZM0.SetZM0_GRPO(const Value: string);
begin
    FZM0_GRPO := Value;
end;

procedure TProduto_ZM0.SetZM0_SGRUPO(const Value: string);
begin
    FZM0_SGRUPO := Value;
end;

procedure TProduto_ZM0.SetZM0_FABRIC(const Value: string);
begin
    FZM0_FABRIC := Value;
end;

procedure TProduto_ZM0.SetZM0_PESO(const Value: currency);
begin
    FZM0_PESO := Value;
end;

procedure TProduto_ZM0.SetZM0_TDLIN(const Value: string);
begin
    FZM0_TDLIN := Value;
end;

procedure TProduto_ZM0.SetZM0_PROETD(const Value: string);
begin
    FZM0_PROETD := Value;
end;

procedure TProduto_ZM0.SetZM0_STATUS(const Value: string);
begin
    FZM0_STATUS := Value;
end;

procedure TProduto_ZM0.SetD_E_L_E_T_(const Value: string);
begin
    FD_E_L_E_T_ := Value;
end;

procedure TProduto_ZM0.SetR_E_C_N_O_(const Value: integer);
begin
    FR_E_C_N_O_ := Value;
end;

procedure TProduto_ZM0.SetR_E_C_D_E_L_(const Value: integer);
begin
    FR_E_C_D_E_L_ := Value;
end;

end.
