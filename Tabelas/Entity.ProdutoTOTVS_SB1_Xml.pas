unit Entity.ProdutoTOTVS_SB1_Xml;

interface

uses
    System.SysUtils, SimpleAttributes;

type

    [Tabela('SB1', 'SB1', '1'), OrderByTable('B1_DESC')]
    TProdutoTOTVS_SB1_Xml = class
        private
            FB1_FILIAL: String;
            FB1_COD: String;
            FB1_DESC: String;
            FB1_TDCOMIS: String;
            FB1_TDPERCE: Currency;
            FB1_COMIS: Currency;
            FB1_TDTIPO: String;
            FB1_ATVDA: String;
            FB1_MSBLQL: String;
            FB1_FAMIL: String;
            FB1_GRPO: String;
            FB1_SGRUPO: String;
            FB1_FABRIC: String;
            FB1_PESO: Currency;
            FB1_TDLIN: String;
            FB1_PRODETD: String;
            FB1_STATUS: String;
            FD_E_L_E_T_: string;
            FR_E_C_N_O_: Integer;
            procedure SetB1_FILIAL(const Value: String);
            procedure SetB1_COD(const Value: String);
            procedure SetB1_DESC(const Value: String);
            procedure SetB1_TDCOMIS(const Value: String);
            procedure SetB1_TDPERCE(const Value: Currency);
            procedure SetB1_COMIS(const Value: Currency);
            procedure SetB1_TDTIPO(const Value: String);
            procedure SetB1_ATVDA(const Value: String);
            procedure SetB1_MSBLQL(const Value: String);
            procedure SetB1_FAMIL(const Value: String);
            procedure SetB1_GRPO(const Value: String);
            procedure SetB1_SGRUPO(const Value: String);
            procedure SetB1_FABRIC(const Value: String);
            procedure SetB1_PESO(const Value: Currency);
            procedure SetB1_TDLIN(const Value: String);
            procedure SetB1_PRODETD(const Value: String);
            procedure SetB1_STATUS(const Value: String);
            procedure SetD_E_L_E_T_(const Value: string);
            procedure SetR_E_C_N_O_(const Value: Integer);
        public
            constructor Create();
            destructor Destroy; override;

            [Campo('B1_FILIAL', '', 'Filial do Sistema', ''), FormatAtt(2), NotNull, NotMostrarGrid]
            property B1_FILIAL: String read FB1_FILIAL write SetB1_FILIAL;

            [Campo('B1_COD', '', 'Codigo do Produto', ''), FormatAtt(15), NotNull]
            property B1_COD: String read FB1_COD write SetB1_COD;

            [Campo('B1_DESC', '', 'Descricao do Produto', ''), FormatAtt(60), NotNull]
            property B1_DESC: String read FB1_DESC write SetB1_DESC;

            [Campo('B1_TDCOMIS', '', 'Codigo Comissao Aplicada', ''), FormatAtt(5), NotMostrarGrid]
            property B1_TDCOMIS: String read FB1_TDCOMIS write SetB1_TDCOMIS;

            [Campo('B1_TDPERCE', '', '% De Comissao Aplicado', ''), FormatAtt(15, 2), NumberOnly, NotMostrarGrid]
            property B1_TDPERCE: Currency read FB1_TDPERCE write SetB1_TDPERCE;

            [Campo('B1_COMIS', '', 'Percentual de Comissao', ''), FormatAtt(15, 2), NumberOnly, NotMostrarGrid]
            property B1_COMIS: Currency read FB1_COMIS write SetB1_COMIS;

            [Campo('B1_TDTIPO', '1=Normal|2=SelfColor|3=Hidrometro|4=Curso|5=Seguro', 'Tipo Todimo', ''), FormatAtt(1), NotMostrarGrid]
            property B1_TDTIPO: String read FB1_TDTIPO write SetB1_TDTIPO;

            [Campo('B1_ATVDA', 'S=Sim|N=Nao', 'Ativo Venda', ''), FormatAtt(1), NotNull]
            property B1_ATVDA: String read FB1_ATVDA write SetB1_ATVDA;

            [Campo('B1_MSBLQL', '1=Sim|2=Não', 'Bloqueia o uso do produto', ''), FormatAtt(1), NotNull]
            property B1_MSBLQL: String read FB1_MSBLQL write SetB1_MSBLQL;

            [Campo('B1_FAMIL', '', 'Familia do Produto', ''), FormatAtt(3), NotNull, NotMostrarGrid]
            property B1_FAMIL: String read FB1_FAMIL write SetB1_FAMIL;

            [Campo('B1_GRPO', '', 'Grupo de Gerenciamento', ''), FormatAtt(3), NotNull, NotMostrarGrid]
            property B1_GRPO: String read FB1_GRPO write SetB1_GRPO;

            [Campo('B1_SGRUPO', '', 'SubGrupo de Gerenciamento', ''), FormatAtt(3), NotNull, NotMostrarGrid]
            property B1_SGRUPO: String read FB1_SGRUPO write SetB1_SGRUPO;

            [Campo('B1_FABRIC', '', 'Fabricante', ''), FormatAtt(20), NotMostrarGrid]
            property B1_FABRIC: String read FB1_FABRIC write SetB1_FABRIC;

            [Campo('B1_PESO', '', 'Peso Liquido p/ calc N.F.', ''), FormatAtt(15, 4), NumberOnly, NotNull, NotMostrarGrid]
            property B1_PESO: Currency read FB1_PESO write SetB1_PESO;

            [Campo('B1_TDLIN', 'S=Sim|N=Nao', '', ''), FormatAtt(1), NotMostrarGrid]
            property B1_TDLIN: String read FB1_TDLIN write SetB1_TDLIN;

            [Campo('B1_PRODETD', 'S=Sim|N=Nao', '', ''), FormatAtt(1), NotMostrarGrid]
            property B1_PRODETD: String read FB1_PRODETD write SetB1_PRODETD;

            [Campo('B1_STATUS', '', 'STATUS', ''), FormatAtt(50), NotMostrarGrid]
            property B1_STATUS: String read FB1_STATUS write SetB1_STATUS;

            [Campo('D_E_L_E_T_', '', 'D_E_L_E_T_', ''), FormatAtt(1), DeleteCampo]
            property D_E_L_E_T_: string read FD_E_L_E_T_ write SetD_E_L_E_T_;

            [Campo('R_E_C_N_O_', '', 'R_E_C_N_O_', ''), PK, AutoInc, NumberOnly]
            property R_E_C_N_O_: Integer read FR_E_C_N_O_ write SetR_E_C_N_O_;
    end;

type
    TProdutoTOTVS_SB1_Xml_lista = array of TProdutoTOTVS_SB1_Xml;

implementation

uses
    SimpleRTTI;

{ TProdutoTOTVS_SB1_Xml }

constructor TProdutoTOTVS_SB1_Xml.Create();
begin

    TSimpleRTTI<TProdutoTOTVS_SB1_Xml>.New(Self).CarregarValorPadrao(Self);

end;

destructor TProdutoTOTVS_SB1_Xml.Destroy;
begin

    inherited;
end;

procedure TProdutoTOTVS_SB1_Xml.SetB1_FILIAL(const Value: String);
begin
    FB1_FILIAL := Value;
end;

procedure TProdutoTOTVS_SB1_Xml.SetB1_COD(const Value: String);
begin
    FB1_COD := Value;
end;

procedure TProdutoTOTVS_SB1_Xml.SetB1_DESC(const Value: String);
begin
    FB1_DESC := Value;
end;

procedure TProdutoTOTVS_SB1_Xml.SetB1_TDCOMIS(const Value: String);
begin
    FB1_TDCOMIS := Value;
end;

procedure TProdutoTOTVS_SB1_Xml.SetB1_TDPERCE(const Value: Currency);
begin
    FB1_TDPERCE := Value;
end;

procedure TProdutoTOTVS_SB1_Xml.SetB1_COMIS(const Value: Currency);
begin
    FB1_COMIS := Value;
end;

procedure TProdutoTOTVS_SB1_Xml.SetB1_TDTIPO(const Value: String);
begin
    FB1_TDTIPO := Value;
end;

procedure TProdutoTOTVS_SB1_Xml.SetD_E_L_E_T_(const Value: string);
begin
    FD_E_L_E_T_ := Value;
end;

procedure TProdutoTOTVS_SB1_Xml.SetR_E_C_N_O_(const Value: Integer);
begin
    FR_E_C_N_O_ := Value;
end;

procedure TProdutoTOTVS_SB1_Xml.SetB1_ATVDA(const Value: String);
begin
    FB1_ATVDA := Value;
end;

procedure TProdutoTOTVS_SB1_Xml.SetB1_MSBLQL(const Value: String);
begin
    FB1_MSBLQL := Value;
end;

procedure TProdutoTOTVS_SB1_Xml.SetB1_FAMIL(const Value: String);
begin
    FB1_FAMIL := Value;
end;

procedure TProdutoTOTVS_SB1_Xml.SetB1_GRPO(const Value: String);
begin
    FB1_GRPO := Value;
end;

procedure TProdutoTOTVS_SB1_Xml.SetB1_SGRUPO(const Value: String);
begin
    FB1_SGRUPO := Value;
end;

procedure TProdutoTOTVS_SB1_Xml.SetB1_FABRIC(const Value: String);
begin
    FB1_FABRIC := Value;
end;

procedure TProdutoTOTVS_SB1_Xml.SetB1_PESO(const Value: Currency);
begin
    FB1_PESO := Value;
end;

procedure TProdutoTOTVS_SB1_Xml.SetB1_TDLIN(const Value: String);
begin
    FB1_TDLIN := Value;
end;

procedure TProdutoTOTVS_SB1_Xml.SetB1_PRODETD(const Value: String);
begin
    FB1_PRODETD := Value;
end;

procedure TProdutoTOTVS_SB1_Xml.SetB1_STATUS(const Value: String);
begin
    FB1_STATUS := Value;
end;

end.
