unit Dao.Produto_GrupoTributacao_ZM6;

interface

uses
    System.SysUtils,
    System.Generics.Collections,
    dmSistema,
    Entity.ProdutoGrupoTributacaoSIATD_ZM6,
    System.JSON,
    clsFuncoes,
    SimpleRTTI;

type
    iDaoProduto_GrupoTributacao_ZM6 = interface
        ['{F3171058-456E-407A-AA09-932232CB3709}']
        function Get(var pLista: TObjectList<TProdutoGrupoTributacao_ZM6>; pFilial, pUFOrigem, pUFDestino, pRecnoIn: String; pValidaDelet: Boolean = True): Boolean;

        function Post(pEntity: TProdutoGrupoTributacao_ZM6; var pId: Integer): Boolean; overload;
        function Post(pFilial, pUFOrigem, pUFDestino: String; pPIcms: Currency; var pId: Integer): Boolean; overload;

        function Put(pEntity: TProdutoGrupoTributacao_ZM6; pListaCamposNaoAlterados: TList<string> = nil): Boolean; overload;
    end;

    TDaoProduto_GrupoTributacao_ZM6 = class(TInterfacedObject, iDaoProduto_GrupoTributacao_ZM6)
        private

        public
            constructor Create;
            destructor Destroy; override;
            class function New: iDaoProduto_GrupoTributacao_ZM6;

            function Get(var pLista: TObjectList<TProdutoGrupoTributacao_ZM6>; pFilial, pUFOrigem, pUFDestino, pRecnoIn: String; pValidaDelet: Boolean = True): Boolean;

            function Post(pEntity: TProdutoGrupoTributacao_ZM6; var pId: Integer): Boolean; overload;
            function Post(pFilial, pUFOrigem, pUFDestino: String; pPIcms: Currency; var pId: Integer): Boolean; overload;

            function Put(pEntity: TProdutoGrupoTributacao_ZM6; pListaCamposNaoAlterados: TList<string> = nil): Boolean; overload;
    end;

implementation

{ TDaoProduto_GrupoTributacao_ZM6 }

uses SIATD.Controller, uCore;

constructor TDaoProduto_GrupoTributacao_ZM6.Create;
begin

end;

destructor TDaoProduto_GrupoTributacao_ZM6.Destroy;
begin

    inherited;
end;

function TDaoProduto_GrupoTributacao_ZM6.Get(var pLista: TObjectList<TProdutoGrupoTributacao_ZM6>; pFilial, pUFOrigem, pUFDestino, pRecnoIn: String; pValidaDelet: Boolean = True): Boolean;
var
    iDao: iControllerEntity<TProdutoGrupoTributacao_ZM6>;
begin
    Result := False;
    iDao := nil;
    try
        try
            iDao := TController.New.ProdutoGrupoTributacao_ZM6;

            iDao.This.Dao.SQL.Where('ZM6_FILIAL = ' + QuotedStr(pFilial));

            if pUFOrigem <> '' then
                iDao.This.Dao.SQL.Where(' AND ZM6_UF = ''' + pUFOrigem + '''');

            if pUFDestino <> '' then
                iDao.This.Dao.SQL.Where(' AND ZM6_UFDEST = ''' + pUFDestino + '''');

            if pRecnoIn <> '' then
                iDao.This.Dao.SQL.Where(' AND R_E_C_N_O_ IN (' + pRecnoIn + ')');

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

class function TDaoProduto_GrupoTributacao_ZM6.New: iDaoProduto_GrupoTributacao_ZM6;
begin
    Result := Self.Create;
end;

function TDaoProduto_GrupoTributacao_ZM6.Post(pEntity: TProdutoGrupoTributacao_ZM6; var pId: Integer): Boolean;
var
    obj: iControllerEntity<TProdutoGrupoTributacao_ZM6>;
begin
    Result := False;
    try
        try
            obj := TController.New.ProdutoGrupoTributacao_ZM6;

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
                        LogWrite(TSimpleRTTI<TProdutoGrupoTributacao_ZM6>.New(pEntity).EntityToString(pEntity));
                    except
                    end;
                end;
                LogWriteLinhaFinal;
            end;
        end;
    finally
    end;
end;

function TDaoProduto_GrupoTributacao_ZM6.Post(pFilial, pUFOrigem, pUFDestino: String; pPIcms: Currency; var pId: Integer): Boolean;
var
    oObj: TProdutoGrupoTributacao_ZM6;
begin
    Result := False;
    oObj := Nil;
    try
        try
            oObj := TProdutoGrupoTributacao_ZM6.Create;
            oObj.ZM6_FILIAL := pFilial;
            oObj.ZM6_UF := pUFOrigem;
            oObj.ZM6_UFDEST := pUFDestino;
            oObj.ZM6_PICM := pPIcms;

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
                        LogWrite(TSimpleRTTI<TProdutoGrupoTributacao_ZM6>.New(oObj).EntityToString(oObj));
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

function TDaoProduto_GrupoTributacao_ZM6.Put(pEntity: TProdutoGrupoTributacao_ZM6; pListaCamposNaoAlterados: TList<string> = nil): Boolean;
var
    obj: iControllerEntity<TProdutoGrupoTributacao_ZM6>;
    aJarray: TJSONArray;
begin
    Result := False;
    aJarray := nil;
    try
        try
            obj := TController.New.ProdutoGrupoTributacao_ZM6;

            aJarray := obj.This.Update(pEntity, Result, pListaCamposNaoAlterados);
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.ClassName + ' - Erro ao Alterar');
                LogWrite(E.Message);
                try
                    if obj <> nil then
                        LogWrite(TSimpleRTTI<TProdutoGrupoTributacao_ZM6>.New(pEntity).EntityToString(pEntity));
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
