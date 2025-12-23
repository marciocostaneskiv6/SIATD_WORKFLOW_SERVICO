unit Dao.Produto_ZM0;

interface

uses
    System.SysUtils,
    System.Generics.Collections,
    dmSistema,
    Entity.ProdutoSIATD_ZM0,
    System.JSON,
    clsFuncoes,
    SimpleRTTI;

type
    iDaoProduto_ZM0 = interface
        ['{25D45595-CE95-4710-BFAC-C4F39843393D}']
        function Get(var pLista: TObjectList<TProduto_ZM0>; pFilial, pCodigo, pNome: String; pValidaDelet: Boolean = True): Boolean;

        function Post(pEntity: TProduto_ZM0; var pId: Integer): Boolean; overload;
        function Post(pFilial, pCodigo, pDescricao, pAtivoVenda, pMSBLQL, pTipo, pFamilia, pGrupo, pSubGrupo, pFabricante, pForaLinha, pProdutoEncomenda, pStatus: string; pPeso: currency;
            var pId: Integer): Boolean; overload;

        function Put(pEntity: TProduto_ZM0; pListaCamposNaoAlterados: TList<string> = nil): Boolean; overload;
    end;

    TDaoProduto_ZM0 = class(TInterfacedObject, iDaoProduto_ZM0)
        private

        public
            constructor Create;
            destructor Destroy; override;
            class function New: iDaoProduto_ZM0;

            function Get(var pLista: TObjectList<TProduto_ZM0>; pFilial, pCodigo, pNome: String; pValidaDelet: Boolean = True): Boolean;

            function Post(pEntity: TProduto_ZM0; var pId: Integer): Boolean; overload;
            function Post(pFilial, pCodigo, pDescricao, pAtivoVenda, pMSBLQL, pTipo, pFamilia, pGrupo, pSubGrupo, pFabricante, pForaLinha, pProdutoEncomenda, pStatus: string; pPeso: currency;
                var pId: Integer): Boolean; overload;

            function Put(pEntity: TProduto_ZM0; pListaCamposNaoAlterados: TList<string> = nil): Boolean; overload;
    end;

implementation

{ TDaoProduto_ZM0 }

uses SIATD.Controller, uCore;

constructor TDaoProduto_ZM0.Create;
begin

end;

destructor TDaoProduto_ZM0.Destroy;
begin

    inherited;
end;

function TDaoProduto_ZM0.Get(var pLista: TObjectList<TProduto_ZM0>; pFilial, pCodigo, pNome: String; pValidaDelet: Boolean = True): Boolean;
var
    iDao: iControllerEntity<TProduto_ZM0>;
begin
    Result := False;
    iDao := nil;
    try
        try
            iDao := TController.New.Produto_ZM0;

            iDao.This.Dao.SQL.Where('ZM0_FILIAL = ' + QuotedStr(pFilial));

            if pCodigo <> '' then
                iDao.This.Dao.SQL.Where(' AND ZM0_COD = ''' + pCodigo.Trim + '''');

            if pNome <> '' then
                iDao.This.Dao.SQL.Where(' AND ZM0_DESC LIKE ''' + pNome.Trim + '%''');

            if pValidaDelet then
                iDao.This.Dao.SQL.Where(' AND D_E_L_E_T_ = ''''');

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

class function TDaoProduto_ZM0.New: iDaoProduto_ZM0;
begin
    Result := Self.Create;
end;

function TDaoProduto_ZM0.Post(pEntity: TProduto_ZM0; var pId: Integer): Boolean;
var
    obj: iControllerEntity<TProduto_ZM0>;
begin
    Result := False;
    try
        try
            obj := TController.New.Produto_ZM0;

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
                        LogWrite(TSimpleRTTI<TProduto_ZM0>.New(pEntity).EntityToString(pEntity));
                    except
                    end;
                end;
                LogWriteLinhaFinal;
            end;
        end;
    finally
    end;
end;

function TDaoProduto_ZM0.Post(pFilial, pCodigo, pDescricao, pAtivoVenda, pMSBLQL, pTipo, pFamilia, pGrupo, pSubGrupo, pFabricante, pForaLinha, pProdutoEncomenda, pStatus: string; pPeso: currency;
    var pId: Integer): Boolean;
var
    oObj: TProduto_ZM0;
begin
    Result := False;
    oObj := Nil;
    try
        try
            oObj := TProduto_ZM0.Create;
            oObj.ZM0_FILIAL := pFilial;
            oObj.ZM0_COD := pCodigo;
            oObj.ZM0_DESC := pDescricao;
            oObj.ZM0_ATVDA := pAtivoVenda;
            oObj.ZM0_MSBLQL := pMSBLQL;
            oObj.ZM0_TDTIPO := pTipo;
            oObj.ZM0_FAMIL := pFamilia;
            oObj.ZM0_GRPO := pGrupo;
            oObj.ZM0_SGRUPO := pSubGrupo;
            oObj.ZM0_FABRIC := pFabricante;
            oObj.ZM0_PESO := pPeso;
            oObj.ZM0_TDLIN := pForaLinha;
            oObj.ZM0_PROETD := pProdutoEncomenda;
            oObj.ZM0_STATUS := pStatus;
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
                        LogWrite(TSimpleRTTI<TProduto_ZM0>.New(oObj).EntityToString(oObj));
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

function TDaoProduto_ZM0.Put(pEntity: TProduto_ZM0; pListaCamposNaoAlterados: TList<string> = nil): Boolean;
var
    obj: iControllerEntity<TProduto_ZM0>;
    aJarray: TJSONArray;
begin
    Result := False;
    aJarray := nil;
    try
        try
            obj := TController.New.Produto_ZM0;

            aJarray := obj.This.Update(pEntity, Result, pListaCamposNaoAlterados);
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.ClassName + ' - Erro ao Alterar');
                LogWrite(E.Message);
                try
                    if obj <> nil then
                        LogWrite(TSimpleRTTI<TProduto_ZM0>.New(pEntity).EntityToString(pEntity));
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
