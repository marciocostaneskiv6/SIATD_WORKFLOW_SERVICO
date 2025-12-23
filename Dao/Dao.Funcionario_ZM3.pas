unit Dao.Funcionario_ZM3;

interface

uses
    System.SysUtils,
    System.Generics.Collections,
    dmSistema,
    Entity.FuncionarioSIATD_ZM3,
    System.JSON,
    clsFuncoes,
    SimpleRTTI;

type
    iDaoFuncionario_ZM3 = interface
        ['{355D8F4C-B3A3-42FC-8D87-4C4DD7741EEB}']
        function Get(var pLista: TObjectList<TFuncionario_ZM3>; pFilial, pMatricula, pNome: String; pValidaDelet: Boolean = True): Boolean;

        function Post(pEntity: TFuncionario_ZM3; var pId: Integer): Boolean; overload;
        function Post(pFilial, pMatricula, pNome, pSituacaoFolha, pVendedorCodigo: String; var pId: Integer): Boolean; overload;

        function Put(pEntity: TFuncionario_ZM3; pListaCamposNaoAlterados: TList<string> = nil): Boolean; overload;
    end;

    TDaoFuncionario_ZM3 = class(TInterfacedObject, iDaoFuncionario_ZM3)
        private

        public
            constructor Create;
            destructor Destroy; override;
            class function New: iDaoFuncionario_ZM3;

            function Get(var pLista: TObjectList<TFuncionario_ZM3>; pFilial, pMatricula, pNome: String; pValidaDelet: Boolean = True): Boolean;

            function Post(pEntity: TFuncionario_ZM3; var pId: Integer): Boolean; overload;
            function Post(pFilial, pMatricula, pNome, pSituacaoFolha, pVendedorCodigo: String; var pId: Integer): Boolean; overload;

            function Put(pEntity: TFuncionario_ZM3; pListaCamposNaoAlterados: TList<string> = nil): Boolean; overload;
    end;

implementation

{ TDaoFuncionario_ZM3 }

uses SIATD.Controller, uCore;

constructor TDaoFuncionario_ZM3.Create;
begin

end;

destructor TDaoFuncionario_ZM3.Destroy;
begin

    inherited;
end;

function TDaoFuncionario_ZM3.Get(var pLista: TObjectList<TFuncionario_ZM3>; pFilial, pMatricula, pNome: String; pValidaDelet: Boolean = True): Boolean;
var
    iDao: iControllerEntity<TFuncionario_ZM3>;
begin
    Result := False;
    iDao := nil;
    try
        try
            iDao := TController.New.Funcionario_ZM3;

            iDao.This.Dao.SQL.Where('ZM3_FILIAL = ' + QuotedStr(pFilial));

            if pMatricula <> '' then
                iDao.This.Dao.SQL.Where(' AND ZM3_MAT = ''' + pMatricula + '''');

            if pNome <> '' then
                iDao.This.Dao.SQL.Where(' AND ZM3_NOME LIKE ''' + pNome + '%''');

            if pValidaDelet then
                iDao.This.Dao.SQL.Where(' AND D_E_L_E_T_ = ' + QuotedStr(''));

            iDao.This.Dao.SQL.OrderBy(iDao.This.Dao.SQL.OrderByTable);

            iDao.This.Find(pLista);

            Result := True;

        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.ClassName + ' - Erro ao consutlar');
                LogWrite(E.Message);
                LogWriteLinhaFinal;
            end;
        end;
    finally
    end;
end;

class function TDaoFuncionario_ZM3.New: iDaoFuncionario_ZM3;
begin
    Result := Self.Create;
end;

function TDaoFuncionario_ZM3.Post(pEntity: TFuncionario_ZM3; var pId: Integer): Boolean;
var
    obj: iControllerEntity<TFuncionario_ZM3>;
begin
    Result := False;
    try
        try
            obj := TController.New.Funcionario_ZM3;

            pId := obj.This.Insert(pEntity, Result);
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.ClassName + ' - Erro ao Incluir');
                LogWrite(E.Message);
                if pEntity <> nil then
                begin
                    try
                        LogWrite(TSimpleRTTI<TFuncionario_ZM3>.New(pEntity).EntityToString(pEntity));
                    except
                    end;
                end;
                LogWriteLinhaFinal;
            end;
        end;
    finally
    end;
end;

function TDaoFuncionario_ZM3.Post(pFilial, pMatricula, pNome, pSituacaoFolha, pVendedorCodigo: String; var pId: Integer): Boolean;
var
    oObj: TFuncionario_ZM3;
begin
    Result := False;
    oObj := Nil;
    try
        try
            oObj := TFuncionario_ZM3.Create;
            oObj.ZM3_FILIAL := pFilial;
            oObj.ZM3_MAT := pMatricula;
            oObj.ZM3_NOME := pNome;
            oObj.ZM3_SITFOL := pSituacaoFolha;
            oObj.ZM3_VEND := pVendedorCodigo;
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
                        LogWrite(TSimpleRTTI<TFuncionario_ZM3>.New(oObj).EntityToString(oObj));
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

function TDaoFuncionario_ZM3.Put(pEntity: TFuncionario_ZM3; pListaCamposNaoAlterados: TList<string> = nil): Boolean;
var
    obj: iControllerEntity<TFuncionario_ZM3>;
    aJarray: TJSONArray;
begin
    Result := False;
    aJarray := nil;
    try
        try
            obj := TController.New.Funcionario_ZM3;

            aJarray := obj.This.Update(pEntity, Result, pListaCamposNaoAlterados);
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.ClassName + ' - Erro ao Alterar');
                LogWrite(E.Message);
                try
                    if obj <> nil then
                        LogWrite(TSimpleRTTI<TFuncionario_ZM3>.New(pEntity).EntityToString(pEntity));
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
