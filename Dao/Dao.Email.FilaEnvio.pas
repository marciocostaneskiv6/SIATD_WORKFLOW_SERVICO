unit Dao.Email.FilaEnvio;

interface

uses
    System.SysUtils,
    System.Generics.Collections,
    dmSistema,
    Entity.Email.FilaEnvio,
    System.JSON,
    clsFuncoes,
    SimpleRTTI;

type
    iDaoEmailFilaEnvioZA2 = interface
        ['{355D8F4C-B3A3-42FC-8D87-4C4DD7741EEB}']
        function Get(pFilial, pStatus, pOrcamento: String; var pLista: TObjectList<TEmailFilaEnvioZA2>): Boolean;

        function Post(pEntity: TEmailFilaEnvioZA2): Boolean; overload;
        function Post(pFilial, pOrcamento, pStatus, pEmail, pComCopia, pAssunto, pCorpoEmail, pToken: String): Boolean; overload;

        function Put(pEntity: TEmailFilaEnvioZA2; pListaCamposNaoAlterados: TList<string> = nil): Boolean; overload;
    end;

    TDaoEmailFilaEnvioZA2 = class(TInterfacedObject, iDaoEmailFilaEnvioZA2)
        private

        public
            constructor Create;
            destructor Destroy; override;
            class function New: iDaoEmailFilaEnvioZA2;

            function Get(pFilial, pStatus, pOrcamento: String; var pLista: TObjectList<TEmailFilaEnvioZA2>): Boolean;

            function Post(pEntity: TEmailFilaEnvioZA2): Boolean; overload;
            function Post(pFilial, pOrcamento, pStatus, pEmail, pComCopia, pAssunto, pCorpoEmail, pToken: String): Boolean; overload;

            function Put(pEntity: TEmailFilaEnvioZA2; pListaCamposNaoAlterados: TList<string> = nil): Boolean; overload;
    end;

implementation

{ TDaoEmailFilaEnvioZA2 }

uses SIATD.Controller, uCore;

constructor TDaoEmailFilaEnvioZA2.Create;
begin

end;

destructor TDaoEmailFilaEnvioZA2.Destroy;
begin

    inherited;
end;

function TDaoEmailFilaEnvioZA2.Get(pFilial, pStatus, pOrcamento: String; var pLista: TObjectList<TEmailFilaEnvioZA2>): Boolean;
var
    iDao: iControllerEntity<TEmailFilaEnvioZA2>;
begin
    Result := False;
    iDao := nil;
    try
        try
            iDao := TController.New.EmailFilaEnvioZA2;

            if pStatus.Trim.IsEmpty = False then
                iDao.This.Dao.SQL.Where('ZA2_STATUS = ' + QuotedStr(pStatus));

            if pFilial.Trim.IsEmpty = False then
                iDao.This.Dao.SQL.Where('ZA2_FILIAL = ' + QuotedStr(pFilial));

            if pOrcamento.Trim.IsEmpty = False then
                iDao.This.Dao.SQL.Where('ZA2_ORC = ' + QuotedStr(pOrcamento));

            iDao.This.Find(pLista);

            Result := True;

        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.ClassName + '.Get Erro ao consultar');
                LogWrite(E.Message);
                LogWriteLinhaFinal;
            end;
        end;
    finally
    end;
end;

class function TDaoEmailFilaEnvioZA2.New: iDaoEmailFilaEnvioZA2;
begin
    Result := Self.Create;
end;

function TDaoEmailFilaEnvioZA2.Post(pEntity: TEmailFilaEnvioZA2): Boolean;
var
    obj: iControllerEntity<TEmailFilaEnvioZA2>;
begin
    Result := False;
    try
        try
            obj := TController.New.EmailFilaEnvioZA2;

            obj.This.Insert(pEntity, Result);
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + '.Post - Erro ao incluir');
                LogWrite(E.Message);
                try
                    LogWrite(TSimpleRTTI<TEmailFilaEnvioZA2>.New(pEntity).EntityToString(pEntity));
                except
                end;
                LogWriteLinhaFinal;
            end;
        end;
    finally
    end;
end;

function TDaoEmailFilaEnvioZA2.Post(pFilial, pOrcamento, pStatus, pEmail, pComCopia, pAssunto, pCorpoEmail, pToken: String): Boolean;
var
    oObj: TEmailFilaEnvioZA2;
begin
    Result := False;
    oObj := Nil;
    try
        try
            oObj := TEmailFilaEnvioZA2.Create;
            oObj.ZA2_EMAIL := pEmail;
            oObj.ZA2_CC := pComCopia;
            oObj.ZA2_ASSUNT := pAssunto;
            oObj.ZA2_CORPO := pCorpoEmail;
            oObj.ZA2_STATUS := pStatus;
            oObj.ZA2_TOKEN := pToken;
            oObj.ZA2_ORC := pOrcamento;
            oObj.ZA2_FILIAL := pFilial;

            Result := Self.Post(oObj);
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.ClassName + '.Post - Erro ao Incluir');
                LogWrite(E.Message);
                if oObj <> nil then
                begin
                    try
                        LogWrite(TSimpleRTTI<TEmailFilaEnvioZA2>.New(oObj).EntityToString(oObj));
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

function TDaoEmailFilaEnvioZA2.Put(pEntity: TEmailFilaEnvioZA2; pListaCamposNaoAlterados: TList<string>): Boolean;
var
    obj: iControllerEntity<TEmailFilaEnvioZA2>;
    aJarray: TJSONArray;
begin
    Result := False;
    aJarray := nil;
    try
        try
            obj := TController.New.EmailFilaEnvioZA2;

            aJarray := obj.This.Update(pEntity, Result, pListaCamposNaoAlterados);
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite('Erro ao incluir');
                LogWrite(E.Message);
                try
                    if pEntity <> nil then
                        LogWrite(TSimpleRTTI<TEmailFilaEnvioZA2>.New(pEntity).EntityToString(pEntity));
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
