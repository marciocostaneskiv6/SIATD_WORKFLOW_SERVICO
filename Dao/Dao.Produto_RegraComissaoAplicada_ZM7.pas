unit Dao.Produto_RegraComissaoAplicada_ZM7;

interface

uses
    System.SysUtils,
    System.Generics.Collections,
    dmSistema,
    Entity.ProdutoRegraComissaoAplicadaSIATD_ZM7,
    System.JSON,
    clsFuncoes,
    SimpleRTTI;

type
    iDaoProduto_RegraComissaoAplicada_ZM7 = interface
        ['{CE943C69-F378-4156-8B2E-046F6FC67038}']
        function Get(var pLista: TObjectList<TProdutoRegraComissaAplicada_ZM7>; pFilial, pCodigoCA, pCodigoItemCA: String; pValidaDelet: Boolean = True): Boolean;

        function Post(pEntity: TProdutoRegraComissaAplicada_ZM7; var pId: Integer): Boolean; overload;
        function Post(pNumero, pItem: String; pPrazoInicial, pPrazoFinal: Currency; var pId: Integer): Boolean; overload;

        function Put(pEntity: TProdutoRegraComissaAplicada_ZM7; pListaCamposNaoAlterados: TList<string> = nil): Boolean; overload;
    end;

    TDaoProduto_RegraComissaoAplicada_ZM7 = class(TInterfacedObject, iDaoProduto_RegraComissaoAplicada_ZM7)
        private

        public
            constructor Create;
            destructor Destroy; override;
            class function New: iDaoProduto_RegraComissaoAplicada_ZM7;

            function Get(var pLista: TObjectList<TProdutoRegraComissaAplicada_ZM7>; pFilial, pCodigoCA, pCodigoItemCA: String; pValidaDelet: Boolean = True): Boolean;

            function Post(pEntity: TProdutoRegraComissaAplicada_ZM7; var pId: Integer): Boolean; overload;
            function Post(pNumero, pItem: String; pPrazoInicial, pPrazoFinal: Currency; var pId: Integer): Boolean; overload;

            function Put(pEntity: TProdutoRegraComissaAplicada_ZM7; pListaCamposNaoAlterados: TList<string> = nil): Boolean; overload;
    end;

implementation

{ TDaoProduto_RegraComissaoAplicada_ZM7 }

uses SIATD.Controller, uCore;

constructor TDaoProduto_RegraComissaoAplicada_ZM7.Create;
begin

end;

destructor TDaoProduto_RegraComissaoAplicada_ZM7.Destroy;
begin

    inherited;
end;

function TDaoProduto_RegraComissaoAplicada_ZM7.Get(var pLista: TObjectList<TProdutoRegraComissaAplicada_ZM7>; pFilial, pCodigoCA, pCodigoItemCA: String; pValidaDelet: Boolean = True): Boolean;
var
    iDao: iControllerEntity<TProdutoRegraComissaAplicada_ZM7>;
begin
    Result := False;
    iDao := nil;
    try
        try
            iDao := TController.New.ProdutoRegraComissaAplicada_ZM7;

            iDao.This.Dao.SQL.Where('ZM7_FILIAL = ' + QuotedStr(pFilial));
            iDao.This.Dao.SQL.Where(' AND ZM7_NUMERO = ''' + pCodigoCA + '''');
            iDao.This.Dao.SQL.Where(' AND ZM7_ITENS = ''' + pCodigoItemCA + '''');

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

class function TDaoProduto_RegraComissaoAplicada_ZM7.New: iDaoProduto_RegraComissaoAplicada_ZM7;
begin
    Result := Self.Create;
end;

function TDaoProduto_RegraComissaoAplicada_ZM7.Post(pEntity: TProdutoRegraComissaAplicada_ZM7; var pId: Integer): Boolean;
var
    obj: iControllerEntity<TProdutoRegraComissaAplicada_ZM7>;
begin
    Result := False;
    try
        try
            obj := TController.New.ProdutoRegraComissaAplicada_ZM7;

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
                        LogWrite(TSimpleRTTI<TProdutoRegraComissaAplicada_ZM7>.New(pEntity).EntityToString(pEntity));
                    except
                    end;
                end;
                LogWriteLinhaFinal;
            end;
        end;
    finally
    end;
end;

function TDaoProduto_RegraComissaoAplicada_ZM7.Post(pNumero, pItem: String; pPrazoInicial, pPrazoFinal: Currency; var pId: Integer): Boolean;
var
    oObj: TProdutoRegraComissaAplicada_ZM7;
begin
    Result := False;
    oObj := Nil;
    try
        try
            oObj := TProdutoRegraComissaAplicada_ZM7.Create;
            oObj.ZM7_FILIAL := '';
            oObj.ZM7_NUMERO := pNumero;
            oObj.ZM7_ITENS := pItem;
            oObj.ZM7_PZINIC := pPrazoInicial;
            oObj.ZM7_PZFIM := pPrazoFinal;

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
                        LogWrite(TSimpleRTTI<TProdutoRegraComissaAplicada_ZM7>.New(oObj).EntityToString(oObj));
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

function TDaoProduto_RegraComissaoAplicada_ZM7.Put(pEntity: TProdutoRegraComissaAplicada_ZM7; pListaCamposNaoAlterados: TList<string> = nil): Boolean;
var
    obj: iControllerEntity<TProdutoRegraComissaAplicada_ZM7>;
    aJarray: TJSONArray;
begin
    Result := False;
    aJarray := nil;
    try
        try
            obj := TController.New.ProdutoRegraComissaAplicada_ZM7;

            aJarray := obj.This.Update(pEntity, Result, pListaCamposNaoAlterados);
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.ClassName + ' - Erro ao Alterar');
                LogWrite(E.Message);
                try
                    if obj <> nil then
                        LogWrite(TSimpleRTTI<TProdutoRegraComissaAplicada_ZM7>.New(pEntity).EntityToString(pEntity));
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
