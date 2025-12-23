unit Dao.Vendedor_ZM4;

interface

uses
    System.SysUtils,
    System.Generics.Collections,
    dmSistema,
    Entity.VendedorSIATD_ZM4,
    System.JSON,
    clsFuncoes,
    SimpleRTTI;

type
    iDaoVendedor_ZM4 = interface
        ['{2A7EDE42-8733-4E3F-AF1D-24A0494555AB}']
        function Get(var pLista: TObjectList<TVendedor_ZM4>; pFilial, pCodigo, pNome, pNomeReduzido: String; pValidaDelet: Boolean = True): Boolean;

        function Post(pEntity: TVendedor_ZM4; var pId: Integer): Boolean; overload;
        function Post(pFilial, pCodigo, pNomeReduzido, pTabelaComissao, pNome: String; var pId: Integer): Boolean; overload;

        function Put(pEntity: TVendedor_ZM4; pListaCamposNaoAlterados: TList<string> = nil): Boolean; overload;
    end;

    TDaoVendedor_ZM4 = class(TInterfacedObject, iDaoVendedor_ZM4)
        private

        public
            constructor Create;
            destructor Destroy; override;
            class function New: iDaoVendedor_ZM4;

            function Get(var pLista: TObjectList<TVendedor_ZM4>; pFilial, pCodigo, pNome, pNomeReduzido: String; pValidaDelet: Boolean = True): Boolean;

            function Post(pEntity: TVendedor_ZM4; var pId: Integer): Boolean; overload;
            function Post(pFilial, pCodigo, pNomeReduzido, pTabelaComissao, pNome: String; var pId: Integer): Boolean; overload;

            function Put(pEntity: TVendedor_ZM4; pListaCamposNaoAlterados: TList<string> = nil): Boolean; overload;
    end;

implementation

{ TDaoVendedor_ZM4 }

uses SIATD.Controller, uCore;

constructor TDaoVendedor_ZM4.Create;
begin

end;

destructor TDaoVendedor_ZM4.Destroy;
begin

    inherited;
end;

function TDaoVendedor_ZM4.Get(var pLista: TObjectList<TVendedor_ZM4>; pFilial, pCodigo, pNome, pNomeReduzido: String; pValidaDelet: Boolean = True): Boolean;
var
    iDao: iControllerEntity<TVendedor_ZM4>;
begin
    Result := False;
    iDao := nil;
    try
        try
            iDao := TController.New.Vendedor_ZM4;

            iDao.This.Dao.SQL.Where('ZM4_FILIAL = ' + QuotedStr(pFilial));

            if pCodigo <> '' then
                iDao.This.Dao.SQL.Where(' AND ZM4_COD = ''' + pCodigo + '''');

            if pNome <> '' then
                iDao.This.Dao.SQL.Where(' AND ZM4_NOME LIKE ''' + pNome + '%''');

            if pNomeReduzido <> '' then
                iDao.This.Dao.SQL.Where(' AND ZM4_NREDUZ LIKE ''' + pNomeReduzido + '%''');

            if pValidaDelet then
                iDao.This.Dao.SQL.Where(' AND D_E_L_E_T_ = ' + QuotedStr(''));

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

class function TDaoVendedor_ZM4.New: iDaoVendedor_ZM4;
begin
    Result := Self.Create;
end;

function TDaoVendedor_ZM4.Post(pEntity: TVendedor_ZM4; var pId: Integer): Boolean;
var
    obj: iControllerEntity<TVendedor_ZM4>;
begin
    Result := False;
    try
        try
            obj := TController.New.Vendedor_ZM4;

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
                        LogWrite(TSimpleRTTI<TVendedor_ZM4>.New(pEntity).EntityToString(pEntity));
                    except
                    end;
                end;
                LogWriteLinhaFinal;
            end;
        end;
    finally
    end;
end;

function TDaoVendedor_ZM4.Post(pFilial, pCodigo, pNomeReduzido, pTabelaComissao, pNome: String; var pId: Integer): Boolean;
var
    oObj: TVendedor_ZM4;
begin
    Result := False;
    oObj := Nil;
    try
        try
            oObj := TVendedor_ZM4.Create;
            oObj.ZM4_FILIAL := pFilial;
            oObj.ZM4_COD := pCodigo;
            oObj.ZM4_NREDUZ := pNomeReduzido;
            oObj.ZM4_TCOMIS := pTabelaComissao;
            oObj.ZM4_NOME := pNome;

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
                        LogWrite(TSimpleRTTI<TVendedor_ZM4>.New(oObj).EntityToString(oObj));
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

function TDaoVendedor_ZM4.Put(pEntity: TVendedor_ZM4; pListaCamposNaoAlterados: TList<string> = nil): Boolean;
var
    obj: iControllerEntity<TVendedor_ZM4>;
    aJarray: TJSONArray;
begin
    Result := False;
    aJarray := nil;
    try
        try
            obj := TController.New.Vendedor_ZM4;

            aJarray := obj.This.Update(pEntity, Result, pListaCamposNaoAlterados);
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.ClassName + ' - Erro ao Alterar');
                LogWrite(E.Message);
                try
                    if obj <> nil then
                        LogWrite(TSimpleRTTI<TVendedor_ZM4>.New(pEntity).EntityToString(pEntity));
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
