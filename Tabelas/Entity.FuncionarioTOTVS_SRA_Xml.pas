unit Entity.FuncionarioTOTVS_SRA_Xml;

interface

uses
    System.SysUtils, SimpleAttributes;

type

    [Tabela('SRA', 'SRA', '1'), OrderByTable('RA_FILIAL;RA_NOME')]
    TFuncionario_TOTVS_SRA_Xml = class
        private
            FRA_FILIAL: String;
            FRA_MAT: String;
            FRA_NOME: String;
            FRA_SITFOLH: String;
            FRA_VEND: String;
            FRA_DEMISSA: String;
            FRA_RESCRAI: String;
            FD_E_L_E_T_: string;
            FR_E_C_N_O_: Integer;
            procedure SetRA_FILIAL(const Value: String);
            procedure SetRA_MAT(const Value: String);
            procedure SetRA_NOME(const Value: String);
            procedure SetRA_SITFOLH(const Value: String);
            procedure SetRA_VEND(const Value: String);
            procedure SetRA_DEMISSA(const Value: String);
            procedure SetRA_RESCRAI(const Value: String);
            procedure SetD_E_L_E_T_(const Value: string);
            procedure SetR_E_C_N_O_(const Value: Integer);
        public
            constructor Create();
            destructor Destroy; override;

            [Campo('RA_FILIAL', '', 'Filial', ''), FormatAtt(2), NotNull, NotMostrarGrid]
            property RA_FILIAL: String read FRA_FILIAL write SetRA_FILIAL;

            [Campo('RA_MAT', '', 'Numero da Matricula', ''), FormatAtt(6), NotNull]
            property RA_MAT: String read FRA_MAT write SetRA_MAT;

            [Campo('RA_NOME', '', 'Nome do Funcionario', ''), FormatAtt(30), NotNull]
            property RA_NOME: String read FRA_NOME write SetRA_NOME;

            [Campo('RA_SITFOLH', '', 'Situacao na Folha', ''), FormatAtt(1), NotNull]
            property RA_SITFOLH: String read FRA_SITFOLH write SetRA_SITFOLH;

            [Campo('RA_VEND', '', 'Codigo Vend. rel ao Func.', ''), FormatAtt(6), NotMostrarGrid]
            property RA_VEND: String read FRA_VEND write SetRA_VEND;

            [Campo('RA_DEMISSA', '', 'Data de Demissao', ''), FormatAtt(8), DataTOTVS, NotNull, NotMostrarGrid]
            property RA_DEMISSA: String read FRA_DEMISSA write SetRA_DEMISSA;

            [Campo('RA_RESCRAI', '', 'Codigo Rescisao RAIS', ''), FormatAtt(2), NotNull, NotMostrarGrid]
            property RA_RESCRAI: String read FRA_RESCRAI write SetRA_RESCRAI;

            [Campo('D_E_L_E_T_', '', 'D_E_L_E_T_', ''), FormatAtt(1), DeleteCampo]
            property D_E_L_E_T_: string read FD_E_L_E_T_ write SetD_E_L_E_T_;

            [Campo('R_E_C_N_O_', '', 'R_E_C_N_O_', ''), PK, AutoInc, NumberOnly]
            property R_E_C_N_O_: Integer read FR_E_C_N_O_ write SetR_E_C_N_O_;

    end;

type
    TFuncionario_TOTVS_SRA_Xml_lista = array of TFuncionario_TOTVS_SRA_Xml;

implementation

uses
    SimpleRTTI;

{ TFuncionario_TOTVS_SRA_Xml }

constructor TFuncionario_TOTVS_SRA_Xml.Create();
begin

    TSimpleRTTI<TFuncionario_TOTVS_SRA_Xml>.New(Self).CarregarValorPadrao(Self);

end;

destructor TFuncionario_TOTVS_SRA_Xml.Destroy;
begin

    inherited;
end;

procedure TFuncionario_TOTVS_SRA_Xml.SetRA_FILIAL(const Value: String);
begin
    FRA_FILIAL := Value;
end;

procedure TFuncionario_TOTVS_SRA_Xml.SetRA_MAT(const Value: String);
begin
    FRA_MAT := Value;
end;

procedure TFuncionario_TOTVS_SRA_Xml.SetRA_NOME(const Value: String);
begin
    FRA_NOME := Value;
end;

procedure TFuncionario_TOTVS_SRA_Xml.SetRA_SITFOLH(const Value: String);
begin
    FRA_SITFOLH := Value;
end;

procedure TFuncionario_TOTVS_SRA_Xml.SetRA_VEND(const Value: String);
begin
    FRA_VEND := Value;
end;

procedure TFuncionario_TOTVS_SRA_Xml.SetD_E_L_E_T_(const Value: string);
begin
    FD_E_L_E_T_ := Value;
end;

procedure TFuncionario_TOTVS_SRA_Xml.SetR_E_C_N_O_(const Value: Integer);
begin
    FR_E_C_N_O_ := Value;
end;

procedure TFuncionario_TOTVS_SRA_Xml.SetRA_DEMISSA(const Value: String);
begin
    FRA_DEMISSA := Value;
end;

procedure TFuncionario_TOTVS_SRA_Xml.SetRA_RESCRAI(const Value: String);
begin
    FRA_RESCRAI := Value;
end;

end.
