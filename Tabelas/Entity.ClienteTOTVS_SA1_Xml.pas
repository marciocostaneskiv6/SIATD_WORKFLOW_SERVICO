unit Entity.ClienteTOTVS_SA1_Xml;

interface

uses
    System.SysUtils, SimpleAttributes;

type

    [Tabela('SA1', 'TDAPICliente/Listar', '1'), OrderByTable('A1_NOME;A1_LOJA')]
    TClienteTOTVS_SA1_Xml = class
        private
            FA1_MSBLQL: string;
            FA1_CONTRIB: string;
            FA1_CEP: string;
            FA1_EXPORT: string;
            FA1_TEL: string;
            FA1_LOJA: string;
            FD_E_L_E_T_: string;
            FA1_DTNASC: string;
            FA1_COD: string;
            FA1_NOME: string;
            FA1_DDI: string;
            FA1_INSCR: string;
            FA1_CGC: string;
            FA1_TIPO: string;
            FA1_ATIVIDA: string;
            FA1_XCODBAI: string;
            FA1_END: string;
            FA1_CELULAR: string;
            FR_E_C_N_O_: Integer;
            FA1_EST: string;
            FA1_RG: string;
            FA1_FILIAL: string;
            FA1_MAILNTD: string;
            FA1_BAIRRO: string;
            FA1_EMAIL: string;
            FA1_PESSOA: string;
            FA1_DDD: string;
            FA1_MUN: string;
            procedure SetA1_ATIVIDA(const Value: string);
            procedure SetA1_BAIRRO(const Value: string);
            procedure SetA1_CELULAR(const Value: string);
            procedure SetA1_CEP(const Value: string);
            procedure SetA1_CGC(const Value: string);
            procedure SetA1_COD(const Value: string);
            procedure SetA1_CONTRIB(const Value: string);
            procedure SetA1_DDD(const Value: string);
            procedure SetA1_DDI(const Value: string);
            procedure SetA1_DTNASC(const Value: string);
            procedure SetA1_EMAIL(const Value: string);
            procedure SetA1_END(const Value: string);
            procedure SetA1_EST(const Value: string);
            procedure SetA1_EXPORT(const Value: string);
            procedure SetA1_FILIAL(const Value: string);
            procedure SetA1_INSCR(const Value: string);
            procedure SetA1_LOJA(const Value: string);
            procedure SetA1_MAILNTD(const Value: string);
            procedure SetA1_MSBLQL(const Value: string);
            procedure SetA1_MUN(const Value: string);
            procedure SetA1_NOME(const Value: string);
            procedure SetA1_PESSOA(const Value: string);
            procedure SetA1_RG(const Value: string);
            procedure SetA1_TEL(const Value: string);
            procedure SetA1_TIPO(const Value: string);
            procedure SetA1_XCODBAI(const Value: string);
            procedure SetD_E_L_E_T_(const Value: string);
            procedure SetR_E_C_N_O_(const Value: Integer);
        public
            constructor Create();
            destructor Destroy; override;

            [Campo('A1_FILIAL', '', 'A1_FILIAL', ''), FormatAtt(2)]
            property A1_FILIAL: string read FA1_FILIAL write SetA1_FILIAL;

            [Campo('A1_COD', '', 'A1_COD', ''), FormatAtt(6)]
            property A1_COD: string read FA1_COD write SetA1_COD;

            [Campo('A1_LOJA', '', 'A1_LOJA', ''), FormatAtt(2)]
            property A1_LOJA: string read FA1_LOJA write SetA1_LOJA;

            [Campo('A1_PESSOA', '', 'A1_PESSOA', ''), FormatAtt(1)]
            property A1_PESSOA: string read FA1_PESSOA write SetA1_PESSOA;

            [Campo('A1_NOME', '', 'A1_NOME', ''), FormatAtt(65)]
            property A1_NOME: string read FA1_NOME write SetA1_NOME;

            [Campo('A1_TIPO', '', 'A1_TIPO', ''), FormatAtt(1)]
            property A1_TIPO: string read FA1_TIPO write SetA1_TIPO;

            [Campo('A1_CGC', '', 'A1_CGC', ''), FormatAtt(14)]
            property A1_CGC: string read FA1_CGC write SetA1_CGC;

            [Campo('A1_DTNASC', '', 'A1_DTNASC', ''), FormatAtt(8), DataTOTVS]
            property A1_DTNASC: string read FA1_DTNASC write SetA1_DTNASC;

            [Campo('A1_RG', '', 'A1_RG', ''), FormatAtt(15)]
            property A1_RG: string read FA1_RG write SetA1_RG;

            [Campo('A1_MAILNTD', '', 'A1_MAILNTD', ''), FormatAtt(100)]
            property A1_MAILNTD: string read FA1_MAILNTD write SetA1_MAILNTD;

            [Campo('A1_EMAIL', '', 'A1_EMAIL', ''), FormatAtt(80)]
            property A1_EMAIL: string read FA1_EMAIL write SetA1_EMAIL;

            [Campo('A1_CEP', '', 'A1_CEP', ''), FormatAtt(8)]
            property A1_CEP: string read FA1_CEP write SetA1_CEP;

            [Campo('A1_EST', '', 'A1_EST', ''), FormatAtt(2)]
            property A1_EST: string read FA1_EST write SetA1_EST;

            [Campo('A1_MUN', '', 'A1_MUN', ''), FormatAtt(60)]
            property A1_MUN: string read FA1_MUN write SetA1_MUN;

            [Campo('A1_XCODBAI', '', 'A1_XCODBAI', ''), FormatAtt(8)]
            property A1_XCODBAI: string read FA1_XCODBAI write SetA1_XCODBAI;

            [Campo('A1_BAIRRO', '', 'A1_BAIRRO', ''), FormatAtt(30)]
            property A1_BAIRRO: string read FA1_BAIRRO write SetA1_BAIRRO;

            [Campo('A1_END', '', 'A1_END', ''), FormatAtt(60)]
            property A1_END: string read FA1_END write SetA1_END;

            [Campo('A1_INSCR', '', 'A1_INSCR', ''), FormatAtt(18)]
            property A1_INSCR: string read FA1_INSCR write SetA1_INSCR;

            [Campo('A1_DDI', '', 'A1_DDI', ''), FormatAtt(6)]
            property A1_DDI: string read FA1_DDI write SetA1_DDI;

            [Campo('A1_DDD', '', 'A1_DDD', ''), FormatAtt(3)]
            property A1_DDD: string read FA1_DDD write SetA1_DDD;

            [Campo('A1_TEL', '', 'A1_TEL', ''), FormatAtt(15)]
            property A1_TEL: string read FA1_TEL write SetA1_TEL;

            [Campo('A1_CELULAR', '', 'A1_CELULAR', ''), FormatAtt(15)]
            property A1_CELULAR: string read FA1_CELULAR write SetA1_CELULAR;

            [Campo('A1_ATIVIDA', '', 'A1_ATIVIDA', ''), FormatAtt(5)]
            property A1_ATIVIDA: string read FA1_ATIVIDA write SetA1_ATIVIDA;

            [Campo('A1_EXPORT', '', 'A1_EXPORT', ''), FormatAtt(50)]
            property A1_EXPORT: string read FA1_EXPORT write SetA1_EXPORT;

            [Campo('A1_MSBLQL', '', 'A1_MSBLQL', ''), FormatAtt(1)]
            property A1_MSBLQL: string read FA1_MSBLQL write SetA1_MSBLQL;

            [Campo('A1_CONTRIB', '', 'A1_CONTRIB', ''), FormatAtt(1)]
            property A1_CONTRIB: string read FA1_CONTRIB write SetA1_CONTRIB;

            [Campo('D_E_L_E_T_', '', 'D_E_L_E_T_', ''), FormatAtt(1), DeleteCampo]
            property D_E_L_E_T_: string read FD_E_L_E_T_ write SetD_E_L_E_T_;

            [Campo('R_E_C_N_O_', '', 'R_E_C_N_O_', ''), PK, AutoInc, NumberOnly]
            property R_E_C_N_O_: Integer read FR_E_C_N_O_ write SetR_E_C_N_O_;
    end;

type
    TClienteTOTVS_SA1_Xml_lista = array of TClienteTOTVS_SA1_Xml;

implementation

uses
    SimpleRTTI;

{ TClienteTOTVS_SA1_Xml }

constructor TClienteTOTVS_SA1_Xml.Create();
begin

    TSimpleRTTI<TClienteTOTVS_SA1_Xml>.New(Self).CarregarValorPadrao(Self);

end;

destructor TClienteTOTVS_SA1_Xml.Destroy;
begin

    inherited;
end;

procedure TClienteTOTVS_SA1_Xml.SetA1_ATIVIDA(const Value: string);
begin
    FA1_ATIVIDA := Value;
end;

procedure TClienteTOTVS_SA1_Xml.SetA1_BAIRRO(const Value: string);
begin
    FA1_BAIRRO := Value;
end;

procedure TClienteTOTVS_SA1_Xml.SetA1_CELULAR(const Value: string);
begin
    FA1_CELULAR := Value;
end;

procedure TClienteTOTVS_SA1_Xml.SetA1_CEP(const Value: string);
begin
    FA1_CEP := Value;
end;

procedure TClienteTOTVS_SA1_Xml.SetA1_CGC(const Value: string);
begin
    FA1_CGC := Value;
end;

procedure TClienteTOTVS_SA1_Xml.SetA1_COD(const Value: string);
begin
    FA1_COD := Value;
end;

procedure TClienteTOTVS_SA1_Xml.SetA1_CONTRIB(const Value: string);
begin
    FA1_CONTRIB := Value;
end;

procedure TClienteTOTVS_SA1_Xml.SetA1_DDD(const Value: string);
begin
    FA1_DDD := Value;
end;

procedure TClienteTOTVS_SA1_Xml.SetA1_DDI(const Value: string);
begin
    FA1_DDI := Value;
end;

procedure TClienteTOTVS_SA1_Xml.SetA1_DTNASC(const Value: string);
begin
    FA1_DTNASC := Value;
end;

procedure TClienteTOTVS_SA1_Xml.SetA1_EMAIL(const Value: string);
begin
    FA1_EMAIL := Value;
end;

procedure TClienteTOTVS_SA1_Xml.SetA1_END(const Value: string);
begin
    FA1_END := Value;
end;

procedure TClienteTOTVS_SA1_Xml.SetA1_EST(const Value: string);
begin
    FA1_EST := Value;
end;

procedure TClienteTOTVS_SA1_Xml.SetA1_EXPORT(const Value: string);
begin
    FA1_EXPORT := Value;
end;

procedure TClienteTOTVS_SA1_Xml.SetA1_FILIAL(const Value: string);
begin
    FA1_FILIAL := Value;
end;

procedure TClienteTOTVS_SA1_Xml.SetA1_INSCR(const Value: string);
begin
    FA1_INSCR := Value;
end;

procedure TClienteTOTVS_SA1_Xml.SetA1_LOJA(const Value: string);
begin
    FA1_LOJA := Value;
end;

procedure TClienteTOTVS_SA1_Xml.SetA1_MAILNTD(const Value: string);
begin
    FA1_MAILNTD := Value;
end;

procedure TClienteTOTVS_SA1_Xml.SetA1_MSBLQL(const Value: string);
begin
    FA1_MSBLQL := Value;
end;

procedure TClienteTOTVS_SA1_Xml.SetA1_MUN(const Value: string);
begin
    FA1_MUN := Value;
end;

procedure TClienteTOTVS_SA1_Xml.SetA1_NOME(const Value: string);
begin
    FA1_NOME := Value;
end;

procedure TClienteTOTVS_SA1_Xml.SetA1_PESSOA(const Value: string);
begin
    FA1_PESSOA := Value;
end;

procedure TClienteTOTVS_SA1_Xml.SetA1_RG(const Value: string);
begin
    FA1_RG := Value;
end;

procedure TClienteTOTVS_SA1_Xml.SetA1_TEL(const Value: string);
begin
    FA1_TEL := Value;
end;

procedure TClienteTOTVS_SA1_Xml.SetA1_TIPO(const Value: string);
begin
    FA1_TIPO := Value;
end;

procedure TClienteTOTVS_SA1_Xml.SetA1_XCODBAI(const Value: string);
begin
    FA1_XCODBAI := Value;
end;

procedure TClienteTOTVS_SA1_Xml.SetD_E_L_E_T_(const Value: string);
begin
    FD_E_L_E_T_ := Value;
end;

procedure TClienteTOTVS_SA1_Xml.SetR_E_C_N_O_(const Value: Integer);
begin
    FR_E_C_N_O_ := Value;
end;

end.
