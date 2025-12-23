unit Dao.Cliente_ZM1;

interface

uses
    System.SysUtils,
    System.Generics.Collections,
    dmSistema,
    Entity.ClienteSIATD_ZM1,
    System.JSON,
    clsFuncoes,
    SimpleRTTI;

type
    iDaoCliente_ZM1 = interface
        ['{4E205FAB-D03E-4792-9C58-4493DB411C4C}']
        function Get(var pLista: TObjectList<TCliente_ZM1>; pFilial, pCodigo, pLoja, pNome: String; pValidaDelet: Boolean = True): Boolean;

        function Post(pEntity: TCliente_ZM1; var pId: Integer): Boolean; overload;
        function Post(pClienteCodigo, pClienteLoja, pClienteNome, pClienteCGC: String; var pId: Integer): Boolean; overload;

        function Put(pEntity: TCliente_ZM1; pListaCamposNaoAlterados: TList<string> = nil): Boolean; overload;
    end;

    TDaoCliente_ZM1 = class(TInterfacedObject, iDaoCliente_ZM1)
        private

        public
            constructor Create;
            destructor Destroy; override;
            class function New: iDaoCliente_ZM1;

            function Get(var pLista: TObjectList<TCliente_ZM1>; pFilial, pCodigo, pLoja, pNome: String; pValidaDelet: Boolean = True): Boolean;

            function Post(pEntity: TCliente_ZM1; var pId: Integer): Boolean; overload;
            function Post(pClienteCodigo, pClienteLoja, pClienteNome, pClienteCGC: String; var pId: Integer): Boolean; overload;

            function Put(pEntity: TCliente_ZM1; pListaCamposNaoAlterados: TList<string> = nil): Boolean; overload;
    end;

implementation

{ TDaoCliente_ZM1 }

uses SIATD.Controller, uCore;

constructor TDaoCliente_ZM1.Create;
begin

end;

destructor TDaoCliente_ZM1.Destroy;
begin

    inherited;
end;

function TDaoCliente_ZM1.Get(var pLista: TObjectList<TCliente_ZM1>; pFilial, pCodigo, pLoja, pNome: String; pValidaDelet: Boolean = True): Boolean;
var
    iDao: iControllerEntity<TCliente_ZM1>;
begin
    Result := False;
    iDao := nil;
    try
        try
            iDao := TController.New.Cliente_ZM1;

            iDao.This.Dao.SQL.Where('ZM1_FILIAL = ' + QuotedStr(pFilial));

            if pCodigo <> '' then
                iDao.This.Dao.SQL.Where(' AND ZM1_COD = ' + QuotedStr(pCodigo));

            if pLoja <> '' then
                iDao.This.Dao.SQL.Where(' AND ZM1_LOJA = ' + QuotedStr(pLoja));

            if pNome <> '' then
                iDao.This.Dao.SQL.Where(' AND ZM1_NOME LIKE ''' + pNome + '%''');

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

class function TDaoCliente_ZM1.New: iDaoCliente_ZM1;
begin
    Result := Self.Create;
end;

function TDaoCliente_ZM1.Post(pEntity: TCliente_ZM1; var pId: Integer): Boolean;
var
    obj: iControllerEntity<TCliente_ZM1>;
begin
    Result := False;
    try
        try
            obj := TController.New.Cliente_ZM1;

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
                        LogWrite(TSimpleRTTI<TCliente_ZM1>.New(pEntity).EntityToString(pEntity));
                    except
                    end;
                end;
                LogWriteLinhaFinal;
            end;
        end;
    finally
    end;
end;

function TDaoCliente_ZM1.Post(pClienteCodigo, pClienteLoja, pClienteNome, pClienteCGC: String; var pId: Integer): Boolean;
var
    oObj: TCliente_ZM1;
begin
    Result := False;
    oObj := Nil;
    try
        try
            oObj := TCliente_ZM1.Create;
            oObj.ZM1_FILIAL := '';
            oObj.ZM1_COD := pClienteCodigo;
            oObj.ZM1_LOJA := pClienteLoja;
            oObj.ZM1_NOME := pClienteNome;
            oObj.ZM1_CGC := pClienteCGC;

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
                        LogWrite(TSimpleRTTI<TCliente_ZM1>.New(oObj).EntityToString(oObj));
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

function TDaoCliente_ZM1.Put(pEntity: TCliente_ZM1; pListaCamposNaoAlterados: TList<string> = nil): Boolean;
var
    obj: iControllerEntity<TCliente_ZM1>;
    aJarray: TJSONArray;
begin
    Result := False;
    aJarray := nil;
    try
        try
            obj := TController.New.Cliente_ZM1;

            aJarray := obj.This.Update(pEntity, Result, pListaCamposNaoAlterados);
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.ClassName + ' - Erro ao Alterar');
                LogWrite(E.Message);
                try
                    if obj <> nil then
                        LogWrite(TSimpleRTTI<TCliente_ZM1>.New(pEntity).EntityToString(pEntity));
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
