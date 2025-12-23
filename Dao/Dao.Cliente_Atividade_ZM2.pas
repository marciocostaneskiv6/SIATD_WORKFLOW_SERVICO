unit Dao.Cliente_Atividade_ZM2;

interface

uses
    System.SysUtils,
    System.Generics.Collections,
    dmSistema,
    Entity.ClienteAtividadeSIATD_ZM2,
    System.JSON,
    clsFuncoes,
    SimpleRTTI;

type
    iDaoCliente_Atividade_ZM2 = interface
        ['{DC3CC647-6EE2-40EB-8FC4-076FA7E1D219}']
        function Get(var pLista: TObjectList<TClienteAtividade_ZM2>; pFilial, pCodigo, pNome: String; pValidaDelet: Boolean = True): Boolean;

        function Post(pEntity: TClienteAtividade_ZM2; var pId: Integer): Boolean; overload;
        function Post(pFilial, pCodigo, pAtividade: string; var pId: Integer): Boolean; overload;

        function Put(pEntity: TClienteAtividade_ZM2; pListaCamposNaoAlterados: TList<string> = nil): Boolean; overload;
    end;

    TDaoCliente_Atividade_ZM2 = class(TInterfacedObject, iDaoCliente_Atividade_ZM2)
        private

        public
            constructor Create;
            destructor Destroy; override;
            class function New: iDaoCliente_Atividade_ZM2;

            function Get(var pLista: TObjectList<TClienteAtividade_ZM2>; pFilial, pCodigo, pNome: String; pValidaDelet: Boolean = True): Boolean;

            function Post(pEntity: TClienteAtividade_ZM2; var pId: Integer): Boolean; overload;
            function Post(pFilial, pCodigo, pAtividade: string; var pId: Integer): Boolean; overload;

            function Put(pEntity: TClienteAtividade_ZM2; pListaCamposNaoAlterados: TList<string> = nil): Boolean; overload;
    end;

implementation

{ TDaoCliente_Atividade_ZM2 }

uses SIATD.Controller, uCore;

constructor TDaoCliente_Atividade_ZM2.Create;
begin

end;

destructor TDaoCliente_Atividade_ZM2.Destroy;
begin

    inherited;
end;

function TDaoCliente_Atividade_ZM2.Get(var pLista: TObjectList<TClienteAtividade_ZM2>; pFilial, pCodigo, pNome: String; pValidaDelet: Boolean = True): Boolean;
var
    iDao: iControllerEntity<TClienteAtividade_ZM2>;
begin
    Result := False;
    iDao := nil;
    try
        try
            iDao := TController.New.ClienteAtividade_ZM2;

            iDao.This.Dao.SQL.Where('ZM2_FILIAL = ' + QuotedStr(pFilial));

            if pCodigo <> '' then
                iDao.This.Dao.SQL.Where(' AND ZM2_COD = ''' + pCodigo + '''');

            if pNome <> '' then
                iDao.This.Dao.SQL.Where(' AND ZM2_ATIVID LIKE ''' + pNome + '%''');

            if pValidaDelet then
                iDao.This.Dao.SQL.Where(' AND D_E_L_E_T_ = ''''');

            iDao.This.Dao.SQL.OrderBy(iDao.This.Dao.SQL.OrderByTable);

            iDao.This.Find(pLista);

            Result := True;

        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + ' - Erro ao consutlar');
                LogWrite(E.Message);
                LogWriteLinhaFinal;
            end;
        end;
    finally
    end;
end;

class function TDaoCliente_Atividade_ZM2.New: iDaoCliente_Atividade_ZM2;
begin
    Result := Self.Create;
end;

function TDaoCliente_Atividade_ZM2.Post(pEntity: TClienteAtividade_ZM2; var pId: Integer): Boolean;
var
    obj: iControllerEntity<TClienteAtividade_ZM2>;
begin
    Result := False;
    try
        try
            obj := TController.New.ClienteAtividade_ZM2;

            pId := obj.This.Insert(pEntity, Result);
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + ' - Erro ao Incluir');
                LogWrite(E.Message);
                if pEntity <> nil then
                begin
                    try
                        LogWrite(TSimpleRTTI<TClienteAtividade_ZM2>.New(pEntity).EntityToString(pEntity));
                    except
                    end;
                end;
                LogWriteLinhaFinal;
            end;
        end;
    finally
    end;
end;

function TDaoCliente_Atividade_ZM2.Post(pFilial, pCodigo, pAtividade: string; var pId: Integer): Boolean;
var
    oObj: TClienteAtividade_ZM2;
begin
    Result := False;
    oObj := Nil;
    try
        try
            oObj := TClienteAtividade_ZM2.Create;
            oObj.ZM2_FILIAL := pFilial;
            oObj.ZM2_COD := pCodigo;
            oObj.ZM2_ATIVID := pAtividade;
            oObj.D_E_L_E_T_ := '';
            oObj.R_E_C_N_O_ := 0;
            oObj.R_E_C_D_E_L_ := 0;

            Result := Self.Post(oObj, pId);
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.ClassName + ' - Erro ao Incluir');
                LogWrite(E.Message);
                if oObj <> nil then
                begin
                    try
                        LogWrite(TSimpleRTTI<TClienteAtividade_ZM2>.New(oObj).EntityToString(oObj));
                    except
                    end;
                end;
                LogWriteLinhaFinal;
            end;
        end;
    finally
        try
            if oObj <> nil then
                FreeAndNil(oObj);
        except
        end;
    end;
end;

function TDaoCliente_Atividade_ZM2.Put(pEntity: TClienteAtividade_ZM2; pListaCamposNaoAlterados: TList<string> = nil): Boolean;
var
    obj: iControllerEntity<TClienteAtividade_ZM2>;
    aJarray: TJSONArray;
begin
    Result := False;
    aJarray := nil;
    try
        try
            obj := TController.New.ClienteAtividade_ZM2;

            aJarray := obj.This.Update(pEntity, Result, pListaCamposNaoAlterados);
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.ClassName + ' - Erro ao Alterar');
                LogWrite(E.Message);
                try
                    if obj <> nil then
                        LogWrite(TSimpleRTTI<TClienteAtividade_ZM2>.New(pEntity).EntityToString(pEntity));
                except
                end;
                LogWriteLinhaFinal;
            end;
        end;
    finally
        try
            if aJarray <> nil then
                FreeAndNil(aJarray);
        except
        end;
    end;
end;

end.
