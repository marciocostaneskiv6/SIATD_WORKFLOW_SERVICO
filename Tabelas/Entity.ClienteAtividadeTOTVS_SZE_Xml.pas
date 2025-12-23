unit Entity.ClienteAtividadeTOTVS_SZE_Xml;

interface

uses
    System.SysUtils, SimpleAttributes;

type

    [Tabela('SZE', 'SZE', '1'), OrderByTable('ZE_FILIAL;ZE_ATIVIDA')]
    TClienteAtividade_TOTVS_SZE_Xml = class
        private
            FZE_FILIAL: String;
            FZE_CODIGO: String;
            FZE_ATIVIDA: String;
            FZE_EXPORT: String;
            FZE_USERID: String;
            FZE_MSEXP: String;
            FD_E_L_E_T_: string;
            FR_E_C_N_O_: integer;
            procedure SetZE_FILIAL(const Value: String);
            procedure SetZE_CODIGO(const Value: String);
            procedure SetZE_ATIVIDA(const Value: String);
            procedure SetZE_EXPORT(const Value: String);
            procedure SetZE_USERID(const Value: String);
            procedure SetZE_MSEXP(const Value: String);
            procedure SetD_E_L_E_T_(const Value: string);
            procedure SetR_E_C_N_O_(const Value: integer);
        public
            constructor Create();
            destructor Destroy; override;

            [Campo('ZE_FILIAL', '', 'Filial do Sistema', ''), FormatAtt(2), NotNull, NotMostrarGrid]
            property ZE_FILIAL: String read FZE_FILIAL write SetZE_FILIAL;

            [Campo('ZE_CODIGO', '', 'Codigo', ''), FormatAtt(5), NotNull]
            property ZE_CODIGO: String read FZE_CODIGO write SetZE_CODIGO;

            [Campo('ZE_ATIVIDA', '', 'Descricao da Atividade', ''), FormatAtt(23), NotNull]
            property ZE_ATIVIDA: String read FZE_ATIVIDA write SetZE_ATIVIDA;

            [Campo('ZE_EXPORT', '', 'Exportacao', ''), FormatAtt(50), NotNull]
            property ZE_EXPORT: String read FZE_EXPORT write SetZE_EXPORT;

            [Campo('ZE_USERID', '', 'Usuario', ''), FormatAtt(50), NotNull]
            property ZE_USERID: String read FZE_USERID write SetZE_USERID;

            [Campo('ZE_MSEXP', '', 'Ident.Exp.Dados', ''), FormatAtt(8), NotMostrarGrid]
            property ZE_MSEXP: String read FZE_MSEXP write SetZE_MSEXP;

            [Campo('D_E_L_E_T_', '', 'D_E_L_E_T_', ''), FormatAtt(1), DeleteCampo]
            property D_E_L_E_T_: string read FD_E_L_E_T_ write SetD_E_L_E_T_;

            [Campo('R_E_C_N_O_', '', 'R_E_C_N_O_', ''), PK, AutoInc, NumberOnly]
            property R_E_C_N_O_: integer read FR_E_C_N_O_ write SetR_E_C_N_O_;

    end;

type
    TClienteAtividade_TOTVS_SZE_Xml_lista = array of TClienteAtividade_TOTVS_SZE_Xml;

implementation

uses
    SimpleRTTI;

{ TClienteAtividade_TOTVS_SZE_Xml }

constructor TClienteAtividade_TOTVS_SZE_Xml.Create();
begin

    TSimpleRTTI<TClienteAtividade_TOTVS_SZE_Xml>.New(Self).CarregarValorPadrao(Self);

end;

destructor TClienteAtividade_TOTVS_SZE_Xml.Destroy;
begin

    inherited;
end;

procedure TClienteAtividade_TOTVS_SZE_Xml.SetZE_FILIAL(const Value: String);
begin
    FZE_FILIAL := Value;
end;

procedure TClienteAtividade_TOTVS_SZE_Xml.SetZE_CODIGO(const Value: String);
begin
    FZE_CODIGO := Value;
end;

procedure TClienteAtividade_TOTVS_SZE_Xml.SetD_E_L_E_T_(const Value: string);
begin
    FD_E_L_E_T_ := Value;
end;

procedure TClienteAtividade_TOTVS_SZE_Xml.SetR_E_C_N_O_(const Value: integer);
begin
    FR_E_C_N_O_ := Value;
end;

procedure TClienteAtividade_TOTVS_SZE_Xml.SetZE_ATIVIDA(const Value: String);
begin
    FZE_ATIVIDA := Value;
end;

procedure TClienteAtividade_TOTVS_SZE_Xml.SetZE_EXPORT(const Value: String);
begin
    FZE_EXPORT := Value;
end;

procedure TClienteAtividade_TOTVS_SZE_Xml.SetZE_USERID(const Value: String);
begin
    FZE_USERID := Value;
end;

procedure TClienteAtividade_TOTVS_SZE_Xml.SetZE_MSEXP(const Value: String);
begin
    FZE_MSEXP := Value;
end;

end.
