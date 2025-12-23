unit Entity.Workflow.Tarefas;

interface

uses
    System.SysUtils,
    SimpleAttributes;

type

    [Tabela('SIATDWF', 'SIATDWF', '1'), OrderByTable('')]
    TWorkflowTarefa = class
        private
            FFILIAL: string;
            FTAREFA: string;
            FDESCTAREFA: string;
            FDTINICIO: string;
            FHORARIO: string;
            FHORARIOFIM: string;
            FPERIODO: string;
            FVERIFICACAO: string;
            FEMPRESA: string;
            FD_E_L_E_T_: string;
            FR_E_C_N_O_: integer;
            procedure SetFILIAL(const Value: string);
            procedure SetTAREFA(const Value: string);
            procedure SetDESCTAREFA(const Value: string);
            procedure SetDTINICIO(const Value: string);
            procedure SetHORARIO(const Value: string);
            procedure SetHORARIOFIM(const Value: string);
            procedure SetPERIODO(const Value: string);
            procedure SetVERIFICACAO(const Value: string);
            procedure SetEMPRESA(const Value: string);
            procedure SetD_E_L_E_T_(const Value: string);
            procedure SetR_E_C_N_O_(const Value: integer);
        public
            constructor Create; // (var pRespPadrao: iSIATDRespostaPadrao);
            destructor Destroy; override;

            [Campo('FILIAL', '', 'FILIAL', ''), FormatAtt(2)]
            property FILIAL: string read FFILIAL write SetFILIAL;

            [Campo('TAREFA', '', 'TAREFA', ''), FormatAtt(30)]
            property TAREFA: string read FTAREFA write SetTAREFA;

            [Campo('DESCTAREFA', '', 'DESCTAREFA', ''), FormatAtt(100)]
            property DESCTAREFA: string read FDESCTAREFA write SetDESCTAREFA;

            [Campo('DTINICIO', '', 'DTINICIO', ''), FormatAtt(8)]
            property DTINICIO: string read FDTINICIO write SetDTINICIO;

            [Campo('HORARIO', '', 'HORARIO', ''), FormatAtt(10)]
            property HORARIO: string read FHORARIO write SetHORARIO;

            [Campo('HORARIOFIM', '', 'HORARIOFIM', ''), FormatAtt(10)]
            property HORARIOFIM: string read FHORARIOFIM write SetHORARIOFIM;

            [Campo('PERIODO', '', 'PERIODO', ''), FormatAtt(1)]
            property PERIODO: string read FPERIODO write SetPERIODO;

            [Campo('VERIFICACAO', '', 'VERIFICACAO', ''), FormatAtt(50)]
            property VERIFICACAO: string read FVERIFICACAO write SetVERIFICACAO;

            [Campo('EMPRESA', '', 'EMPRESA', ''), FormatAtt(2)]
            property EMPRESA: string read FEMPRESA write SetEMPRESA;

            [Campo('D_E_L_E_T_', '', 'D_E_L_E_T_', ''), FormatAtt(1), DeleteCampo]
            property D_E_L_E_T_: string read FD_E_L_E_T_ write SetD_E_L_E_T_;

            [Campo('R_E_C_N_O_', '', 'R_E_C_N_O_', ''), PK, AutoInc, NumberOnly]
            property R_E_C_N_O_: integer read FR_E_C_N_O_ write SetR_E_C_N_O_;
    end;

implementation

 uses
 SimpleRTTI;

{ TWorkflowTarefa }

constructor TWorkflowTarefa.Create; // (var pRespPadrao: iSIATDRespostaPadrao);
begin

    TSimpleRTTI<TWorkflowTarefa>.New(Self).CarregarValorPadrao(Self);

end;

destructor TWorkflowTarefa.Destroy;
begin

    inherited;
end;

procedure TWorkflowTarefa.SetFILIAL(const Value: string);
begin
    FFILIAL := Value;
end;

procedure TWorkflowTarefa.SetTAREFA(const Value: string);
begin
    FTAREFA := Value;
end;

procedure TWorkflowTarefa.SetDESCTAREFA(const Value: string);
begin
    FDESCTAREFA := Value;
end;

procedure TWorkflowTarefa.SetDTINICIO(const Value: string);
begin
    FDTINICIO := Value;
end;

procedure TWorkflowTarefa.SetHORARIO(const Value: string);
begin
    FHORARIO := Value;
end;

procedure TWorkflowTarefa.SetHORARIOFIM(const Value: string);
begin
    FHORARIOFIM := Value;
end;

procedure TWorkflowTarefa.SetPERIODO(const Value: string);
begin
    FPERIODO := Value;
end;

procedure TWorkflowTarefa.SetVERIFICACAO(const Value: string);
begin
    FVERIFICACAO := Value;
end;

procedure TWorkflowTarefa.SetEMPRESA(const Value: string);
begin
    FEMPRESA := Value;
end;

procedure TWorkflowTarefa.SetD_E_L_E_T_(const Value: string);
begin
    FD_E_L_E_T_ := Value;
end;

procedure TWorkflowTarefa.SetR_E_C_N_O_(const Value: integer);
begin
    FR_E_C_N_O_ := Value;
end;

end.
