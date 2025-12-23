unit Entity.VendedorTOTVS_SA3_Xml;

interface

uses
    System.SysUtils, SimpleAttributes;

type

    [Tabela('SA3', 'SA3', '1'), OrderByTable('A3_FILIAL;A3_NREDUZ')]
    TVendedor_TOTVS_SA3_Xml = class
        private
            FA3_FILIAL: String;
            FA3_COD: String;
            FA3_NOME: String;
            FA3_NREDUZ: String;
            FA3_TCOMIS: String;
            FD_E_L_E_T_: string;
            FR_E_C_N_O_: Integer;
            procedure SetA3_FILIAL(const Value: String);
            procedure SetA3_COD(const Value: String);
            procedure SetA3_NOME(const Value: String);
            procedure SetA3_NREDUZ(const Value: String);
            procedure SetA3_TCOMIS(const Value: String);
            procedure SetD_E_L_E_T_(const Value: string);
            procedure SetR_E_C_N_O_(const Value: Integer);
        public
            constructor Create();
            destructor Destroy; override;

            [Campo('A3_FILIAL', '', 'Filial do Sistema', ''), FormatAtt(2), NotNull, NotMostrarGrid]
            property A3_FILIAL: String read FA3_FILIAL write SetA3_FILIAL;

            [Campo('A3_COD', '', 'Codigo do Vendedor', ''), FormatAtt(6), NotNull]
            property A3_COD: String read FA3_COD write SetA3_COD;

            [Campo('A3_NOME', '', 'Nome do Vendedor', ''), FormatAtt(40), NotNull]
            property A3_NOME: String read FA3_NOME write SetA3_NOME;

            [Campo('A3_NREDUZ', '', 'Nome Reduzido do Vendedor', ''), FormatAtt(15), NotNull]
            property A3_NREDUZ: String read FA3_NREDUZ write SetA3_NREDUZ;

            [Campo('A3_TCOMIS', 'T1=Comissao Padrao MT|T3=Comissao Padrao PR', 'Tab. Comiss', ''), FormatAtt(10), NotMostrarGrid]
            property A3_TCOMIS: String read FA3_TCOMIS write SetA3_TCOMIS;

            [Campo('D_E_L_E_T_', '', 'D_E_L_E_T_', ''), FormatAtt(1), DeleteCampo]
            property D_E_L_E_T_: string read FD_E_L_E_T_ write SetD_E_L_E_T_;

            [Campo('R_E_C_N_O_', '', 'R_E_C_N_O_', ''), PK, AutoInc, NumberOnly]
            property R_E_C_N_O_: Integer read FR_E_C_N_O_ write SetR_E_C_N_O_;
    end;

type
    TVendedor_TOTVS_SA3_Xml_lista = array of TVendedor_TOTVS_SA3_Xml;

implementation

uses
    SimpleRTTI;

{ TVendedor_TOTVS_SA3_Xml }

constructor TVendedor_TOTVS_SA3_Xml.Create();
begin

    TSimpleRTTI<TVendedor_TOTVS_SA3_Xml>.New(Self).CarregarValorPadrao(Self);

end;

destructor TVendedor_TOTVS_SA3_Xml.Destroy;
begin

    inherited;
end;

procedure TVendedor_TOTVS_SA3_Xml.SetA3_FILIAL(const Value: String);
begin
    FA3_FILIAL := Value;
end;

procedure TVendedor_TOTVS_SA3_Xml.SetA3_COD(const Value: String);
begin
    FA3_COD := Value;
end;

procedure TVendedor_TOTVS_SA3_Xml.SetA3_NOME(const Value: String);
begin
    FA3_NOME := Value;
end;

procedure TVendedor_TOTVS_SA3_Xml.SetA3_NREDUZ(const Value: String);
begin
    FA3_NREDUZ := Value;
end;

procedure TVendedor_TOTVS_SA3_Xml.SetA3_TCOMIS(const Value: String);
begin
    FA3_TCOMIS := Value;
end;

procedure TVendedor_TOTVS_SA3_Xml.SetD_E_L_E_T_(const Value: string);
begin
    FD_E_L_E_T_ := Value;
end;

procedure TVendedor_TOTVS_SA3_Xml.SetR_E_C_N_O_(const Value: Integer);
begin
    FR_E_C_N_O_ := Value;
end;

end.
