unit Entity.ProdutoGrupoTributacaoTOTVS_ZLJ_Xml;

interface

uses
    System.SysUtils, SimpleAttributes;

type

    [Tabela('ZLJ', 'ZLJ', '1'), OrderByTable('ZLJ_FILIAL;ZLJ_UF;ZLJ_UFDEST')]
    TProdutoGrupoTributacaoTOTVS_ZLJ_Xml = class
        private
            FZLJ_FILIAL: String;
            FZLJ_UF: String;
            FZLJ_UFDEST: String;
            FZLJ_PICM: Currency;
            FD_E_L_E_T_: string;
            FR_E_C_N_O_: Integer;
            procedure SetZLJ_FILIAL(const Value: String);
            procedure SetZLJ_UF(const Value: String);
            procedure SetZLJ_UFDEST(const Value: String);
            procedure SetZLJ_PICM(const Value: Currency);
            procedure SetD_E_L_E_T_(const Value: string);
            procedure SetR_E_C_N_O_(const Value: Integer);
        public
            constructor Create();
            destructor Destroy; override;

            [Campo('ZLJ_FILIAL', '', 'Filial do Sistema', ''), FormatAtt(2), NotNull, NotMostrarGrid]
            property ZLJ_FILIAL: String read FZLJ_FILIAL write SetZLJ_FILIAL;

            [Campo('ZLJ_UF', '', 'UF Origem', ''), FormatAtt(5), NotNull]
            property ZLJ_UF: String read FZLJ_UF write SetZLJ_UF;

            [Campo('ZLJ_UFDEST', '', 'UF Destino', ''), FormatAtt(2), NotNull]
            property ZLJ_UFDEST: String read FZLJ_UFDEST write SetZLJ_UFDEST;

            [Campo('ZLJ_PICM', '', 'Aliquota interestadual', ''), FormatAtt(15, 2), NumberOnly]
            property ZLJ_PICM: Currency read FZLJ_PICM write SetZLJ_PICM;

            [Campo('D_E_L_E_T_', '', 'D_E_L_E_T_', ''), FormatAtt(1), DeleteCampo]
            property D_E_L_E_T_: string read FD_E_L_E_T_ write SetD_E_L_E_T_;

            [Campo('R_E_C_N_O_', '', 'R_E_C_N_O_', ''), PK, AutoInc, NumberOnly]
            property R_E_C_N_O_: Integer read FR_E_C_N_O_ write SetR_E_C_N_O_;

    end;

type
    TProdutoGrupoTributacaoTOTVS_ZLJ_Xml_lista = array of TProdutoGrupoTributacaoTOTVS_ZLJ_Xml;

implementation

uses
    SimpleRTTI;

{ TProdutoGrupoTributacaoTOTVS_ZLJ_Xml }

constructor TProdutoGrupoTributacaoTOTVS_ZLJ_Xml.Create();
begin

    TSimpleRTTI<TProdutoGrupoTributacaoTOTVS_ZLJ_Xml>.New(Self).CarregarValorPadrao(Self);

end;

destructor TProdutoGrupoTributacaoTOTVS_ZLJ_Xml.Destroy;
begin

    inherited;
end;

procedure TProdutoGrupoTributacaoTOTVS_ZLJ_Xml.SetD_E_L_E_T_(const Value: string);
begin
    FD_E_L_E_T_ := Value;
end;

procedure TProdutoGrupoTributacaoTOTVS_ZLJ_Xml.SetZLJ_FILIAL(const Value: String);
begin
    FZLJ_FILIAL := Value;
end;

procedure TProdutoGrupoTributacaoTOTVS_ZLJ_Xml.SetZLJ_UF(const Value: String);
begin
    FZLJ_UF := Value;
end;

procedure TProdutoGrupoTributacaoTOTVS_ZLJ_Xml.SetZLJ_UFDEST(const Value: String);
begin
    FZLJ_UFDEST := Value;
end;

procedure TProdutoGrupoTributacaoTOTVS_ZLJ_Xml.SetR_E_C_N_O_(const Value: Integer);
begin
    FR_E_C_N_O_ := Value;
end;

procedure TProdutoGrupoTributacaoTOTVS_ZLJ_Xml.SetZLJ_PICM(const Value: Currency);
begin
    FZLJ_PICM := Value;
end;

end.
