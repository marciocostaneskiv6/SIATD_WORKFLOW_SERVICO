unit Dao.Workflow;

interface

uses
    System.SysUtils,
    System.Generics.Collections,
    dmSistema,
    Entity.Workflow.Tarefas,
    System.JSON,
    clsFuncoes,
    SimpleRTTI;

type
    iDaoWorkflow = interface
        ['{28608571-CBF5-4AC6-B585-0FFC91D21E02}']
        function GetTarefa(pEmpresa, pFilial, pTarefa: String; var pLista: TObjectList<TWorkflowTarefa>): Boolean;

        function PostTarefa(pEntity: TWorkflowTarefa; var pId: Integer): Boolean; overload;
        function PostTarefa(pEmpresa, pFilial, pTarefa, pDescricao, pDataInicio, pHoraInicio, pHoraFim, pPeriodo, pVerificacao: String): Boolean; overload;

        function PutTarefa(pEntity: TWorkflowTarefa; pListaCamposNaoAlterados: TList<string> = nil): Boolean; overload;
    end;

    TDaoWorkflow = class(TInterfacedObject, iDaoWorkflow)
        private

        public
            constructor Create;
            destructor Destroy; override;
            class function New: iDaoWorkflow;

            function GetTarefa(pEmpresa, pFilial, pTarefa: String; var pLista: TObjectList<TWorkflowTarefa>): Boolean;

            function PostTarefa(pEntity: TWorkflowTarefa; var pId: Integer): Boolean; overload;
            function PostTarefa(pEmpresa, pFilial, pTarefa, pDescricao, pDataInicio, pHoraInicio, pHoraFim, pPeriodo, pVerificacao: String): Boolean; overload;

            function PutTarefa(pEntity: TWorkflowTarefa; pListaCamposNaoAlterados: TList<string> = nil): Boolean; overload;
    end;

implementation

{ TDaoWorkflow }

uses SIATD.Controller, uCore;

constructor TDaoWorkflow.Create;
begin

end;

destructor TDaoWorkflow.Destroy;
begin

    inherited;
end;

function TDaoWorkflow.GetTarefa(pEmpresa, pFilial, pTarefa: String; var pLista: TObjectList<TWorkflowTarefa>): Boolean;
var
    iDao: iControllerEntity<TWorkflowTarefa>;
begin
    Result := False;
    iDao := nil;
    try
        try
            iDao := TController.New.WorkflowTarefa;

            iDao.This.Dao.SQL.Where('FILIAL = ' + QuotedStr(pFilial));
            iDao.This.Dao.SQL.Where('EMPRESA = ' + QuotedStr(pEmpresa));

            if pTarefa.Trim.IsEmpty = False then
                iDao.This.Dao.SQL.Where('TAREFA = ' + QuotedStr(pTarefa));

            iDao.This.Find(pLista);

            Result := True;
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite('Erro ao consultar Tarefa: ' + pTarefa);
                LogWrite(E.Message);
                LogWriteLinhaFinal;
            end;
        end;
    finally
    end;
end;

class function TDaoWorkflow.New: iDaoWorkflow;
begin
    Result := Self.Create;
end;

function TDaoWorkflow.PostTarefa(pEntity: TWorkflowTarefa; var pId: Integer): Boolean;
var
    obj: iControllerEntity<TWorkflowTarefa>;
begin
    Result := False;
    try
        try
            obj := TController.New.WorkflowTarefa;

            pId := obj.This.Insert(pEntity, Result);
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + '.PostTarefa - Erro ao incluir a tarefa');
                LogWrite(E.Message);
                LogWrite(TSimpleRTTI<TWorkflowTarefa>.New(pEntity).EntityToString(pEntity));
                LogWriteLinhaFinal;
            end;
        end;
    finally
    end;
end;

function TDaoWorkflow.PostTarefa(pEmpresa, pFilial, pTarefa, pDescricao, pDataInicio, pHoraInicio, pHoraFim, pPeriodo, pVerificacao: String): Boolean;
var
    oTarefa: TWorkflowTarefa;
    iId: Integer;
begin
    Result := False;
    oTarefa := Nil;
    try
        try
            oTarefa := TWorkflowTarefa.Create;
            oTarefa.FILIAL := pFilial;
            oTarefa.TAREFA := pTarefa;
            oTarefa.DESCTAREFA := pDescricao;

            if pDataInicio.Trim.IsEmpty then
                oTarefa.DTINICIO := TFuncoes.DataAtual(True)
            else
                oTarefa.DTINICIO := pDataInicio;

            if pHoraInicio.Trim.IsEmpty then
                oTarefa.HORARIO := TFuncoes.HoraAtual
            else
                oTarefa.HORARIO := TFuncoes.HoraAtual;

            oTarefa.HORARIOFIM := pHoraFim;
            oTarefa.PERIODO := pPeriodo;
            oTarefa.VERIFICACAO := pVerificacao;

            if pEmpresa.Trim.IsEmpty then
                oTarefa.EMPRESA := dmSistemas.EmpresaCodigo
            else
                oTarefa.EMPRESA := pEmpresa;

            Result := Self.PostTarefa(oTarefa, iId);
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite('Erro ao Incluir a tarefa: ' + pTarefa + ' Filial: ' + pFilial + ' Empresa: ' + pEmpresa);
                LogWrite(E.Message);
                if oTarefa <> nil then
                begin
                    try
                        LogWrite(TSimpleRTTI<TWorkflowTarefa>.New(oTarefa).EntityToString(oTarefa));
                    except
                    end;
                end;
                LogWriteLinhaFinal;
            end;
        end;
    finally
        try
            if oTarefa <> nil then
                FreeAndNil(oTarefa);
        except
        end;
    end;
end;

function TDaoWorkflow.PutTarefa(pEntity: TWorkflowTarefa; pListaCamposNaoAlterados: TList<string>): Boolean;
var
    obj: iControllerEntity<TWorkflowTarefa>;
    aJArray: TJSONArray;
begin
    Result := False;
    aJArray := nil;
    try
        try
            obj := TController.New.WorkflowTarefa;

            aJArray := obj.This.Update(pEntity, Result, pListaCamposNaoAlterados);

            Result := True;
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + '.PutTarefa - Erro ao incluir a tarefa');
                LogWrite(E.Message);
                LogWrite(TSimpleRTTI<TWorkflowTarefa>.New(pEntity).EntityToString(pEntity));
                LogWriteLinhaFinal;
            end;
        end;
    finally
        try
            if aJArray <> nil then
                FreeAndNil(aJArray);
        except
        end;
    end;
end;

end.
