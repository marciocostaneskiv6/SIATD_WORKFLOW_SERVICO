unit Entity.ProdutoComissaoAplicadaTOTVS_Z87_Xml;

interface

uses
    System.SysUtils, SimpleAttributes;

type

    [Tabela('Z87', 'Z87', '1'), OrderByTable('Z87_FILIAL;Z87_NUMERO;Z87_ITENS')]
    TProdutoComissaoAplicadaTOTVS_Z87_Xml = class
        private
            FZ87_FILIAL: String;
            FZ87_NUMERO: String;
            FZ87_ITENS: String;
            FZ87_PZINIC: Currency;
            FZ87_PZFIM: Currency;
            FZ87_VLINIC: Currency;
            FZ87_VLFIM: Currency;
            FZ87_FATOR: Currency;
            FD_E_L_E_T_: string;
            FR_E_C_N_O_: Integer;
            procedure SetZ87_FILIAL(const Value: String);
            procedure SetZ87_NUMERO(const Value: String);
            procedure SetZ87_ITENS(const Value: String);
            procedure SetZ87_PZINIC(const Value: Currency);
            procedure SetZ87_PZFIM(const Value: Currency);
            procedure SetZ87_VLINIC(const Value: Currency);
            procedure SetZ87_VLFIM(const Value: Currency);
            procedure SetZ87_FATOR(const Value: Currency);
            procedure SetD_E_L_E_T_(const Value: string);
            procedure SetR_E_C_N_O_(const Value: Integer);
        public
            constructor Create();
            destructor Destroy; override;

            [Campo('Z87_FILIAL', '', 'Filial do Sistema', ''), FormatAtt(2), NotMostrarGrid]
            property Z87_FILIAL: String read FZ87_FILIAL write SetZ87_FILIAL;

            [Campo('Z87_NUMERO', '', 'Numero da Regra', ''), FormatAtt(6), NotMostrarGrid]
            property Z87_NUMERO: String read FZ87_NUMERO write SetZ87_NUMERO;

            [Campo('Z87_ITENS', '', 'Codgio do Itens', ''), FormatAtt(3)]
            property Z87_ITENS: String read FZ87_ITENS write SetZ87_ITENS;

            [Campo('Z87_PZINIC', '', 'Prazo De', ''), FormatAtt(15, 2), NumberOnly, NotMostrarGrid]
            property Z87_PZINIC: Currency read FZ87_PZINIC write SetZ87_PZINIC;

            [Campo('Z87_PZFIM', '', 'Prazo Ate', ''), FormatAtt(15, 2), NumberOnly, NotMostrarGrid]
            property Z87_PZFIM: Currency read FZ87_PZFIM write SetZ87_PZFIM;

            [Campo('Z87_VLINIC', '', 'Percentual Preco De', ''), FormatAtt(15, 2), NumberOnly]
            property Z87_VLINIC: Currency read FZ87_VLINIC write SetZ87_VLINIC;

            [Campo('Z87_VLFIM', '', 'Percentaul Preco Ate', ''), FormatAtt(15, 2), NumberOnly]
            property Z87_VLFIM: Currency read FZ87_VLFIM write SetZ87_VLFIM;

            [Campo('Z87_FATOR', '', 'Fator Aplicado', ''), FormatAtt(15, 4), NumberOnly]
            property Z87_FATOR: Currency read FZ87_FATOR write SetZ87_FATOR;

            [Campo('D_E_L_E_T_', '', 'D_E_L_E_T_', ''), FormatAtt(1), DeleteCampo]
            property D_E_L_E_T_: string read FD_E_L_E_T_ write SetD_E_L_E_T_;

            [Campo('R_E_C_N_O_', '', 'R_E_C_N_O_', ''), PK, AutoInc, NumberOnly]
            property R_E_C_N_O_: Integer read FR_E_C_N_O_ write SetR_E_C_N_O_;

    end;

type
    TProdutoComissaoAplicadaTOTVS_Z87_Xml_lista = array of TProdutoComissaoAplicadaTOTVS_Z87_Xml;

implementation

uses
    SimpleRTTI;

{ TProdutoComissaoAplicadaTOTVS_Z87_Xml }

constructor TProdutoComissaoAplicadaTOTVS_Z87_Xml.Create();
begin

    TSimpleRTTI<TProdutoComissaoAplicadaTOTVS_Z87_Xml>.New(Self).CarregarValorPadrao(Self);

end;

destructor TProdutoComissaoAplicadaTOTVS_Z87_Xml.Destroy;
begin

    inherited;
end;

procedure TProdutoComissaoAplicadaTOTVS_Z87_Xml.SetZ87_FILIAL(const Value: String);
begin
    FZ87_FILIAL := Value;
end;

procedure TProdutoComissaoAplicadaTOTVS_Z87_Xml.SetZ87_NUMERO(const Value: String);
begin
    FZ87_NUMERO := Value;
end;

procedure TProdutoComissaoAplicadaTOTVS_Z87_Xml.SetZ87_ITENS(const Value: String);
begin
    FZ87_ITENS := Value;
end;

procedure TProdutoComissaoAplicadaTOTVS_Z87_Xml.SetZ87_PZINIC(const Value: Currency);
begin
    FZ87_PZINIC := Value;
end;

procedure TProdutoComissaoAplicadaTOTVS_Z87_Xml.SetZ87_PZFIM(const Value: Currency);
begin
    FZ87_PZFIM := Value;
end;

procedure TProdutoComissaoAplicadaTOTVS_Z87_Xml.SetZ87_VLINIC(const Value: Currency);
begin
    FZ87_VLINIC := Value;
end;

procedure TProdutoComissaoAplicadaTOTVS_Z87_Xml.SetZ87_VLFIM(const Value: Currency);
begin
    FZ87_VLFIM := Value;
end;

procedure TProdutoComissaoAplicadaTOTVS_Z87_Xml.SetD_E_L_E_T_(const Value: string);
begin
    FD_E_L_E_T_ := Value;
end;

procedure TProdutoComissaoAplicadaTOTVS_Z87_Xml.SetR_E_C_N_O_(const Value: Integer);
begin
    FR_E_C_N_O_ := Value;
end;

procedure TProdutoComissaoAplicadaTOTVS_Z87_Xml.SetZ87_FATOR(const Value: Currency);
begin
    FZ87_FATOR := Value;
end;

end.
