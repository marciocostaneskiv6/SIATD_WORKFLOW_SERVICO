unit Dao.LinkPagDados_SIATD_ZMF;

interface

uses
    System.SysUtils,
    System.Generics.Collections,
    dmSistema,
    Entity.LinkPagDados_SIATD_ZMF,
    System.JSON,
    clsFuncoes,
    SimpleRTTI;

type
    iDaoLinkPag_DadosZMF = interface
        ['{E64DB404-A0A1-41B6-9685-B06AEE56A19D}']
        function Get(var pLista: TObjectList<TLinkPag_DadosZMF>; pId, pOrcamentoFilial, pOrcamentoNumero, pStatus: String; pValidaDelet: Boolean = True): Boolean;

        function Post(pEntity: TLinkPag_DadosZMF; var pId: Integer): Boolean; overload;

        function Put(pEntity: TLinkPag_DadosZMF; pListaCamposNaoAlterados: TList<string> = nil): Boolean; overload;

        function PutAlterarStatus(pId: Integer; pStatus: String; pUsuarioAlteracao: String): Boolean;
    end;

    TDaoLinkPag_DadosZMF = class(TInterfacedObject, iDaoLinkPag_DadosZMF)
        private

        public
            constructor Create;
            destructor Destroy; override;
            class function New: iDaoLinkPag_DadosZMF;

            function Get(var pLista: TObjectList<TLinkPag_DadosZMF>; pId, pOrcamentoFilial, pOrcamentoNumero, pStatus: String; pValidaDelet: Boolean = True): Boolean;

            function Post(pEntity: TLinkPag_DadosZMF; var pId: Integer): Boolean; overload;

            function Put(pEntity: TLinkPag_DadosZMF; pListaCamposNaoAlterados: TList<string> = nil): Boolean; overload;

            function PutAlterarStatus(pId: Integer; pStatus: String; pUsuarioAlteracao: String): Boolean;
    end;

implementation

{ TDaoLinkPag_DadosZMF }

uses SIATD.Controller, Model.DaoGeneric, uCore;

constructor TDaoLinkPag_DadosZMF.Create;
begin

end;

destructor TDaoLinkPag_DadosZMF.Destroy;
begin

    inherited;
end;

function TDaoLinkPag_DadosZMF.Get(var pLista: TObjectList<TLinkPag_DadosZMF>; pId, pOrcamentoFilial, pOrcamentoNumero, pStatus: String; pValidaDelet: Boolean = True): Boolean;
var
    iDao: iControllerEntity<TLinkPag_DadosZMF>;
    cCampoID: String;
begin
    Result := False;
    iDao := nil;
    try
        try
            iDao := TController.New.LinkPag_DadosZMF;
            cCampoID := iDao.This.Dao.SQL.PrimaryKey(True);

            if (pId.Trim.IsEmpty) or (Pos('|', pId) > 0) then
            begin
                if pId.Trim.IsEmpty = False then
                begin
                    iDao.This.Dao.SQL.WhereIn(cCampoID, pId);
                end
                else
                begin
                    if pOrcamentoFilial.Trim.IsEmpty = False then
                    begin
                        if Pos('|', pOrcamentoFilial) > 0 then
                            iDao.This.Dao.SQL.WhereIn('ZMF_FILIAL', pOrcamentoFilial)
                        else
                            iDao.This.Dao.SQL.Where('ZMF_FILIAL = ' + QuotedStr(pOrcamentoFilial));
                    end
                    else
                        iDao.This.Dao.SQL.Where('ZMF_FILIAL > ' + QuotedStr(''));

                    if pOrcamentoNumero.Trim.IsEmpty = False then
                    begin
                        if Pos('|', pOrcamentoNumero) > 0 then
                            iDao.This.Dao.SQL.WhereIn('ZMF_ORCSIA', pOrcamentoNumero)
                        else
                            iDao.This.Dao.SQL.Where('ZMF_ORCSIA = ' + QuotedStr(pOrcamentoNumero));
                    end;

                    if pStatus.Trim.IsEmpty = False then
                    begin
                        if Pos('|', pStatus) > 0 then
                            iDao.This.Dao.SQL.WhereIn('ZMF_SITUA', pStatus)
                        else
                            iDao.This.Dao.SQL.Where('ZMF_SITUA = ' + QuotedStr(pStatus));
                    end;

                    if pValidaDelet then
                        iDao.This.Dao.SQL.Where(' AND D_E_L_E_T_ = ' + QuotedStr(''));

                    iDao.This.Dao.SQL.OrderBy(iDao.This.Dao.SQL.OrderByTable);
                end;
            end
            else
            begin
                iDao.This.Dao.SQL.Where(cCampoID + ' = ' + pId);
            end;

            iDao.This.Find(pLista);

            Result := True;

        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.ClassName + '.Get - Erro ao consutlar');
                LogWrite(E.Message);
                LogWriteLinhaFinal;
            end;
        end;
    finally
    end;
end;

class function TDaoLinkPag_DadosZMF.New: iDaoLinkPag_DadosZMF;
begin
    Result := Self.Create;
end;

function TDaoLinkPag_DadosZMF.Post(pEntity: TLinkPag_DadosZMF; var pId: Integer): Boolean;
var
    obj: iControllerEntity<TLinkPag_DadosZMF>;
begin
    Result := False;
    try
        try
            obj := TController.New.LinkPag_DadosZMF;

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
                        LogWrite(TSimpleRTTI<TLinkPag_DadosZMF>.New(pEntity).EntityToString(pEntity));
                    except
                    end;
                end;
                LogWriteLinhaFinal;
            end;
        end;
    finally
    end;
end;

function TDaoLinkPag_DadosZMF.Put(pEntity: TLinkPag_DadosZMF; pListaCamposNaoAlterados: TList<string> = nil): Boolean;
var
    obj: iControllerEntity<TLinkPag_DadosZMF>;
    aJarray: TJSONArray;
begin
    Result := False;
    aJarray := nil;
    try
        try
            obj := TController.New.LinkPag_DadosZMF;

            aJarray := obj.This.Update(pEntity, Result, pListaCamposNaoAlterados);
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.ClassName + ' - Erro ao Alterar');
                LogWrite(E.Message);
                try
                    if obj <> nil then
                        LogWrite(TSimpleRTTI<TLinkPag_DadosZMF>.New(pEntity).EntityToString(pEntity));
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

function TDaoLinkPag_DadosZMF.PutAlterarStatus(pId: Integer; pStatus, pUsuarioAlteracao: String): Boolean;
var
    cQuery: String;
begin
    Result := False;
    try
        try
            cQuery := 'update ZMF' + TFuncoes.EmpresaCodigo + '0 SET ZMF_SITUA = ' + QuotedStr(pStatus);
            cQuery := cQuery + ', ZMF_USERID = ' + QuotedStr(pUsuarioAlteracao);
            cQuery := cQuery + ' where R_E_C_N_O_ IN (' + pId.ToString + ')';

            TDAOGenericSimple.New.Update(cQuery);

            Result := True;
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite('Erro: ' + Self.ClassName);
                LogWrite(E.Message);
                LogWriteLinhaFinal;
            end;
        end;
    finally
    end;
end;

end.
